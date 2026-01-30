// Count no. of bits to be flipped to convert A to B

module flip_count;

    int A = 29;
    int B = 15;
    int xor_val, count, i;

    initial begin
        count = 0;

        xor_val = A ^ B;

        while (xor_val != 0) begin
            count = count + (xor_val & 1);
            xor_val = xor_val >> 1;
        end

        $display("A = %0b, B = %0b",A,B);
        $display("Number of bits to flip = %0d",count);
    end

endmodule

