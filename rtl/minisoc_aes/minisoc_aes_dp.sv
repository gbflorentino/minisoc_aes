module minisoc_aes_dp (
  input  logic         clk,
  input  logic         rst,
  input  logic         start,
  input  logic         decrypt,
  input  logic [127:0] plain_text,
  input  logic [127:0] cipher_key,
  input  logic [127:0] inverse_cipher_key,

  output logic         done,
  output logic [127:0] cipher_text
);

  typedef enum logic [1:0] {
    IDLE,
    START,
    REPEAT_ROUND,
    LAST_ROUND
  } state_datapath;

  state_datapath current_state, next_state;

  logic [3:0]   round_cnt, next_round_cnt, rcon_index;
  logic [127:0] current_key, next_key, key_exp_out;
  logic [127:0] current_text, next_text;

  logic [127:0] after_sub_bytes, after_shift_rows, after_mix_columns;
  logic [127:0] after_inv_sub_bytes, after_inv_shift_rows, after_inv_mix_columns;

  logic [127:0] inv_mix_columns_in;

  minisoc_aes_sub_bytes   u_sub_bytes(.state(current_text), .new_state(after_sub_bytes));
  minisoc_aes_shift_rows  u_shift_rows(.state(after_sub_bytes), .new_state(after_shift_rows));
  minisoc_aes_mix_columns u_mix_columns(.state(after_shift_rows), .new_state(after_mix_columns));

  minisoc_aes_inv_sub_bytes   u_inv_sub_bytes(.state(current_text), .new_state(after_inv_sub_bytes));
  minisoc_aes_inv_shift_rows  u_inv_shift_rows(.state(after_inv_sub_bytes), .new_state(after_inv_shift_rows));

  assign inv_mix_columns_in = after_inv_shift_rows ^ current_key;
  minisoc_aes_inv_mix_columns u_inv_mix_columns(.state(inv_mix_columns_in), .new_state(after_inv_mix_columns));

  assign rcon_index = (!decrypt) ? round_cnt : 4'd9 - round_cnt;
  minisoc_aes_key_exp u_key_exp(
    .key(current_key),
    .index(rcon_index),
    .decrypt(decrypt),
    .next_key(key_exp_out)
  );

  always_ff @(posedge clk or posedge rst) begin 
    if (rst) begin
      current_state <= IDLE;
      current_text  <= 128'd0;
      current_key   <= 128'd0;
      round_cnt     <= 4'd0;
      done          <= 1'b0;
    end
    else begin
      current_state <= next_state;
      current_text  <= next_text;
      current_key   <= next_key;
      round_cnt     <= next_round_cnt;
      done          <= next_done;
    end
  end

  always_comb begin
    next_state        = current_state;
    next_text         = current_text;
    next_key          = current_key;
    next_round_cnt    = round_cnt;
    next_done         = done;

    unique case (current_state)
      IDLE: begin
        if (start) begin
          next_state = START;
          next_key   = (!decrypt) ? cipher_key : inverse_cipher_key;
          next_done  = 1'b0;
        end
      end

      START: begin
        next_state     = REPEAT_ROUND;
        next_text      = plain_text ^ current_key;
        next_key       = key_exp_out;
        next_round_cnt = 4'd1;
      end

      REPEAT_ROUND: begin
        if (round_cnt == 4'd9)
            next_state = LAST_ROUND;

        if (!decrypt)
          next_text = after_mix_columns ^ current_key;
        else 
          next_text = after_inv_mix_columns;

        next_key       = key_exp_out;
        next_round_cnt = round_cnt + 4'd1;
      end

      LAST_ROUND: begin
        next_state = IDLE;

        if (!decrypt)
          next_text = after_shift_rows ^ current_key;
        else
          next_text = inv_mix_columns_in;

        next_key       = 128'b0;
        next_round_cnt = 4'd0;
        next_done      = 1'b1;
      end

      default:
        next_state = IDLE;
    endcase
  end

endmodule
