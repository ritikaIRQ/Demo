// count number of set bits in a number

module count_set # (parameter WIDTH = 8) (input int num,
                                          output logic [WIDTH-1:0] bin_num
                                         );

    int count = 0;
    int temp;
    int i;
    always_comb begin
        temp = num;
    for ( i=0; i<WIDTH; i++) begin
        bin_num[i] = temp % 2;
        temp = temp/2;
        if (bin_num[i] == 1) begin
            count ++;
        end
    end
    $display("Integer number = %0d",num);
    $display("Binary number = %0b",bin_num);
    $display("Number of set bits = %0d",count);
end

endmodule