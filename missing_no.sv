// Find missing number in an array

module missing # (parameter N = 5) ();

    int arr [N] = '{1,2,4,5,6};

    int xor_all, xor_arr, missing, i;

    initial begin

        xor_all = 0;
        xor_arr = 0;

        // XOR of all the numbers from 1 to N+1
        for(i=1; i<=N+1; i++) begin
            xor_all = xor_all^i;
        end

        //XOR all elements in an array
        for(i=0;i<N;i++) begin
            xor_arr=xor_arr^arr[i];
        end

        missing = xor_all ^ xor_arr;
        $display("Missing number = %0d",missing);

    end

endmodule
