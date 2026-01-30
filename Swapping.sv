// To swap ith and jth bits 

module swap # (parameter WIDTH = 8) (input logic [WIDTH-1:0] num.
                                     input logic [2:0] i, j
                                    );

    logic [WIDTH-1:0] a, b;
    logic [WIDTH-1:0] temp;

always_comb begin
    if((i != 0) && (j != 0)) begin
    a = ((num >> (i-1)) & 1);
    b = ((num >> (j-1)) & 1);
    temp = a^b;

    num = num ^ (temp << (i-1));
    num = num ^ (temp << (j-1));
    end
end

endmodule

