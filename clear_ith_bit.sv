// To clear ith bit of a binary number


module clear_ith_bit # (parameter WIDTH = 8) (input logic [WIDTH-1:0] num,
                                              input logic [2:0] pos,
                                              output logic [WIDTH-1:0] cleared_num
                                              );
                                              
          logic [WIDTH-1:0] mask;
          
          always_comb begin
          mask = 1 << (pos-1);
          cleared_num = num & (~mask);
          end
          
endmodule

