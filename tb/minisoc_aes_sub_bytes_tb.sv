module minisoc_aes_sub_bytes_tb;
  logic [127:0] input_text = 128'h00102030405060708090a0b0c0d0e0f0;
  logic [127:0] output_text;

  minisoc_aes_sub_bytes u_sub_bytes(.state(input_text), .new_state(output_text));

  initial begin
    #1 $display("new_state: %32h", output_text);
  end

endmodule
