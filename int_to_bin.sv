// Convert integer to binary

module int_to_bin # (parameter WIDTH = 8) (input int num,
                                            output logic [WIDTH-1:0] bin_num
                                          );

    int temp;

    always_comb begin
        temp = num;
        for(int i=0; i<WIDTH; i++) begin
            bin_num[i] = temp % 2;
            temp = temp/2;
        end
        $display("Integer num : %0d",num);
        $display("Binary num : %0b",bin_num);
    end

endmodule
