module minisoc_aes_key_exp(
  input  logic [127:0] key,
  input  logic [3:0]   index,
  input  logic         decrypt,
  output logic [127:0] next_key
);

  import minisoc_aes_pkg::*;

  logic [31:0] w0, w1, w2, w3;
  logic [31:0] next_w0, next_w1, next_w2, next_w3;
  logic [31:0] prev_w0, prev_w1, prev_w2, prev_w3;
  logic [31:0] temp, rot_word;

  assign {w0, w1, w2, w3} = key;

  minisoc_aes_sub_word u_sub_word(.word(rot_word), .output_word(temp));

  always_comb begin
    {next_w0, next_w1, next_w2, next_w3} = '0;
    {prev_w0, prev_w1, prev_w2, prev_w3} = '0;

    // Key Expansion
    if (!decrypt) begin
      rot_word = {w3[23:0], w3[31:24]};
      
      next_w0 = temp    ^ rcon(index) ^ w0;
      next_w1 = next_w0 ^ w1;
      next_w2 = next_w1 ^ w2;
      next_w3 = next_w2 ^ w3;

      next_key = {next_w0, next_w1, next_w2, next_w3};
    end
    // Reverse Key Expansion
    else begin
      prev_w3 = w3 ^ w2;
      prev_w2 = w2 ^ w1;
      prev_w1 = w1 ^ w0;

      rot_word = {prev_w3[23:0], prev_w3[31:24]};
      prev_w0  = temp ^ rcon(index) ^ w0;

      next_key = {prev_w0, prev_w1, prev_w2, prev_w3};
    end
  end

endmodule
