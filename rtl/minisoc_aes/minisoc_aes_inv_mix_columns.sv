module minisoc_aes_inv_mix_columns (
  input logic [127:0] state,
  output logic [127:0] new_state 
);
  
  import minisoc_aes_pkg::*;

  genvar i;
  for (i = 127; i >= 0; i = i - 32) begin : new_col_gen
    logic [7:0] s0c, s1c, s2c, s3c;

    logic [7:0] x2 [4];
    logic [7:0] x4 [4];
    logic [7:0] x8 [4];

    assign s0c = state[i    -: 8];
    assign s1c = state[i-8  -: 8];
    assign s2c = state[i-16 -: 8];
    assign s3c = state[i-24 -: 8];

    assign x2[0] = xtime(s0c);
    assign x2[1] = xtime(s1c);
    assign x2[2] = xtime(s2c);
    assign x2[3] = xtime(s3c);

    assign x4[0] = xtime(x2[0]);
    assign x4[1] = xtime(x2[1]);
    assign x4[2] = xtime(x2[2]);
    assign x4[3] = xtime(x2[3]);

    assign x8[0] = xtime(x4[0]);
    assign x8[1] = xtime(x4[1]);
    assign x8[2] = xtime(x4[2]);
    assign x8[3] = xtime(x4[3]);

    always_comb begin
      new_state[i    -: 8] = (x8[0]^x4[0]^x2[0]) ^ (x8[1]^x2[1]^s1c) ^ (x8[2]^x4[2]^s2c) ^ (x8[3]^s3c);
      new_state[i-8  -: 8] = (x8[0]^s0c) ^ (x8[1]^x4[1]^x2[1]) ^ (x8[2]^x2[2]^s2c) ^ (x8[3]^x4[3]^s3c);
      new_state[i-16 -: 8] = (x8[0]^x4[0]^s0c) ^ (x8[1]^s1c) ^ (x8[2]^x4[2]^x2[2]) ^ (x8[3]^x2[3]^s3c);
      new_state[i-24 -: 8] = (x8[0]^x2[0]^s0c) ^ (x8[1]^x4[1]^s1c) ^ (x8[2]^s2c) ^ (x8[3]^x4[3]^x2[3]);
    end
  end

endmodule
