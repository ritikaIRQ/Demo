// Calculate XOR from 1 to n 
// Eg: input = 5
//     output = 1^2^3^4^5 = 1

module xor_1ton;

    int num=5;
    int result;

    initial begin
        case (num % 4)
            0: result = num;
            1: result = 1;
            2: result = num+1;
            3: result = 0;
        endcase

        $display("XOR from 1 to %0d = %0d",num,result);

endmodule

