module minisoc_aes_key_exp_tb;
  logic [127:0] cipher_key        = 128'h2b7e151628aed2a6abf7158809cf4f3c;
  logic [127:0] second_cipher_key = 128'ha0fafe1788542cb123a339392a6c7605;
  logic [127:0] reverse_cipher_key = 128'h13111d7fe3944a17f307a78b4d2b30c5;
  logic [127:0] next_key;

  minisoc_aes_key_exp u_key_exp(.key(reverse_cipher_key), .index(4'd10), .decrypt(1'b1), .next_key(next_key));

  initial begin
    #1 $display("next_key: %32h", next_key);
  end

endmodule
