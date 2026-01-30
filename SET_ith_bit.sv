// Set ith bit of a binary number

module set_bit #(parameter WIDTH = 8) ( input logic [WIDTH-1:0] num,
                                        input logic [2:0] pos,
                                        output logic [WIDTH-1:0] set_num
                                        );

                                        logic [WIDTH-1:0] mask;
                                        
        always_comb begin
            mask = 1 << (pos-1);
            set_num = (num | mask);                 //to set ith bit
            $display("NUM after set bit %0b",set_num);
        end
endmodule

            