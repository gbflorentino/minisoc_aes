package minisoc_aes_pkg;

  function automatic [7:0] xtime(input logic [7:0] x);
    if (x[7])
      return {x[6:0], 1'b0} ^ 8'h1b;
    else
      return {x[6:0], 1'b0};
  endfunction

endpackage
