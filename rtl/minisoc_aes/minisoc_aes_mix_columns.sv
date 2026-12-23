module minisoc_aes_mix_columns (
  input logic [127:0] state,
  output logic [127:0] new_state 
);
  
  import minisoc_aes_pkg::*;

  genvar i;
  for (i = 127; i >= 0; i = i - 32) begin : new_col_gen
    logic [7:0] s0c, s1c, s2c, s3c;
    logic [7:0] x0c, x1c, x2c, x3c;

    assign s0c = state[i    -: 8];
    assign s1c = state[i-8  -: 8];
    assign s2c = state[i-16 -: 8];
    assign s3c = state[i-24 -: 8];

    assign x0c = xtime(s0c); 
    assign x1c = xtime(s1c); 
    assign x2c = xtime(s2c); 
    assign x3c = xtime(s3c); 

    always_comb begin
      new_state[i    -: 8] = x0c       ^ (x1c^s1c) ^ s2c       ^ s3c;
      new_state[i-8  -: 8] = s0c       ^ x1c       ^ (x2c^s2c) ^ s3c;
      new_state[i-16 -: 8] = s0c       ^ s1c       ^ x2c       ^ (x3c^s3c);
      new_state[i-24 -: 8] = (x0c^s0c) ^ s1c       ^ s2c       ^ x3c;
    end
  end

endmodule
