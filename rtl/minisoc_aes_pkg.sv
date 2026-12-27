package minisoc_aes_pkg;

  function automatic [7:0] xtime(input logic [7:0] x);
    if (x[7])
      return {x[6:0], 1'b0} ^ 8'h1b;
    else
      return {x[6:0], 1'b0};
  endfunction

  function automatic [31:0] rcon(input logic [3:0] round_cnt);
    logic [3:0] rcon_msb;

    case(round_cnt)
      4'd1:    rcon_msb = 8'h01;
      4'd2:    rcon_msb = 8'h02;
      4'd3:    rcon_msb = 8'h04;
      4'd4:    rcon_msb = 8'h08;
      4'd5:    rcon_msb = 8'h10;
      4'd6:    rcon_msb = 8'h20;
      4'd7:    rcon_msb = 8'h40;
      4'd8:    rcon_msb = 8'h80;
      4'd9:    rcon_msb = 8'h1b;
      4'd10:   rcon_msb = 8'h36;
      default: rcon_msb = 8'h01;
    endcase

    return {rcon_msb, 24'h000000};
  endfunction 

endpackage
