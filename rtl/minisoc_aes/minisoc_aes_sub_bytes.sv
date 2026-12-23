module minisoc_aes_sub_bytes (
  input logic [127:0] state,
  output logic [127:0] new_state
);

  minisoc_aes_sbox u_sbox0(.x(state[127:120]), .y(new_state[127:120]));
  minisoc_aes_sbox u_sbox1(.x(state[119:112]), .y(new_state[119:112]));
  minisoc_aes_sbox u_sbox2(.x(state[111:104]), .y(new_state[111:104]));
  minisoc_aes_sbox u_sbox3(.x(state[103:96]),  .y(new_state[103:96]));

  minisoc_aes_sbox u_sbox4(.x(state[95:88]),   .y(new_state[95:88]));
  minisoc_aes_sbox u_sbox5(.x(state[87:80]),   .y(new_state[87:80]));
  minisoc_aes_sbox u_sbox6(.x(state[79:72]),   .y(new_state[79:72]));
  minisoc_aes_sbox u_sbox7(.x(state[71:64]),   .y(new_state[71:64]));
  
  minisoc_aes_sbox u_sbox8 (.x(state[63:56]),   .y(new_state[63:56]));
  minisoc_aes_sbox u_sbox9 (.x(state[55:48]),   .y(new_state[55:48]));
  minisoc_aes_sbox u_sbox10(.x(state[47:40]),   .y(new_state[47:40]));
  minisoc_aes_sbox u_sbox11(.x(state[39:32]),   .y(new_state[39:32]));

  minisoc_aes_sbox u_sbox12(.x(state[31:24]),   .y(new_state[31:24]));
  minisoc_aes_sbox u_sbox13(.x(state[23:16]),   .y(new_state[23:16]));
  minisoc_aes_sbox u_sbox14(.x(state[15:8]),    .y(new_state[15:8]));
  minisoc_aes_sbox u_sbox15(.x(state[7:0]),     .y(new_state[7:0]));

endmodule
