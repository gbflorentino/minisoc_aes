module minisoc_aes_shift_rows_tb;
  logic [127:0] plain_text = 128'h63cab7040953d051cd60e0e7ba70e18c;
  logic [127:0] output_text;

  minisoc_aes_shift_rows u_shift_rows(.state(plain_text), .new_state(output_text));

  initial begin
    #1 $display("new_state: %32h", output_text);
  end

endmodule
