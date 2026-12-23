module minisoc_aes_sub_word(
  input logic [31:0] word,
  output logic [31:0] output_word
);

  minisoc_aes_sbox u_sbox_0(.x(word[7  -: 8]), .y(output_word[7  -: 8]));
  minisoc_aes_sbox u_sbox_1(.x(word[15 -: 8]), .y(output_word[15 -: 8]));
  minisoc_aes_sbox u_sbox_2(.x(word[23 -: 8]), .y(output_word[23 -: 8]));
  minisoc_aes_sbox u_sbox_3(.x(word[31 -: 8]), .y(output_word[31 -: 8]));

endmodule
