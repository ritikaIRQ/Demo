// Toggle a bit at ith position

module toggle_ith_bit # (parameter WIDTH = 8) (input logic [WIDTH-1:0] num,
                                               input logic [2:0] pos, 
                                               output logic [WIDTH-1:0] toggled_num 
                                              );

        logic [WIDTH-1:0] mask;

        always_comb begin
            mask = 1 << (pos-1);
            toggled_num = num ^ mask;
            $display("Original number = %0b",num);
            $display("Toggled number = %0b",toggled_num);
        end

endmodule