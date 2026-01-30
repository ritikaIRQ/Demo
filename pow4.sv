// To check whether a number is power of 4

module pow4 # (parameter WIDTH = 8) (input logic [WIDTH-1:0] num);

    logic pow2;
    always_comb begin
        pow2 = num & (num - 1);
        if ((pow2 == 0) && (num % 3 == 1))
        $display("Power of 4");
        else 
        $display("Not power of 4");
    end

endmodule