// To check whether a number is power of 2 or not?

module pow2 # (parameter WIDTH = 8) (input logic [WIDTH-1:0] num);

    always_comb begin
        if (((num & (num-1)) == 0) && num != 0) 
        $display ("%0b is divisible by 2", num);
        else
        $display("%0d is not divisible by 2", num);
    end

endmodule
