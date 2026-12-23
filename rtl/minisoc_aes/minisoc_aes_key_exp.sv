module minisoc_aes_key_exp(
  input  logic [127:0] key,
  input  logic [31:0]  rcon,
  output logic [127:0] next_key
);
  
  logic [31:0] w0, w1, w2, w3;
  logic [31:0] next_w0, next_w1, next_w2, next_w3;
  logic [31:0] temp, rot_word;

  assign {w0, w1, w2, w3} = key;
  assign rot_word         = {w3[23:0], w3[31:24]};

  minisoc_aes_sub_word u_sub_word(.word(rot_word), .output_word(temp));

  always_comb begin
    next_w0  = temp   ^ rcon ^ w0;
    next_w1  = next_w0 ^ w1;
    next_w2  = next_w1 ^ w2;
    next_w3  = next_w2 ^ w3;
    next_key = {next_w0, next_w1, next_w2, next_w3};
  end

endmodule
