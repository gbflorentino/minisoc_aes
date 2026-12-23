module minisoc_aes_inv_shift_rows (
  input  logic [127:0] state,
  output logic [127:0] new_state
);

  always_comb begin
    new_state[127:96] = {state[127:120], state[87:80],   state[47:40],   state[7:0]};
    new_state[95:64]  = {state[15:8],    state[103:96],  state[95:88],   state[55:48]};
    new_state[63:32]  = {state[63:56],   state[23:16],   state[111:104], state[71:64]};
    new_state[31:0]   = {state[79:72],   state[39:32],   state[31:24],   state[119:112]};
  end

endmodule:
