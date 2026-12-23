module minisoc_aes_mix_columns_tb;
  logic [127:0] plain_text = 128'h6353e08c0960e104cd70b751bacad0e7;
  logic [127:0] output_text;
  logic [127:0] inverse_text;

  minisoc_aes_mix_columns u_mix(.state(plain_text), .new_state(output_text));
  minisoc_aes_inv_mix_columns u_inv_mix(.state(output_text), .new_state(inverse_text));

  initial begin
    #1 $display("mix_columns: %32h", output_text);
    #1 $display("inverse mix_columns: %32h", inverse_text);
  end

endmodule
