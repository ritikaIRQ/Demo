// Find XOR of all numbers from range L to N


module xor_LtoN;


    function int xor_range(input int n);
        begin
            case (n % 4)
            0: xor_range = n;
            1: xor_range = 1;
            2: xor_range = n+1;
            3: xor_range = 0;
        endcase
        end
    endfunction

    int L = 3;
    int N = 4;
    int result;

    initial begin
        result = xor_range(N) ^ xor_range(L-1);
        $display("XOR from %0d to %0d = %0d",L,N,result);
    end

endmodule