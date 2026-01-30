// Check ith bit set or not

module check_ithbit # (parameter WIDTH = 8) ( input logic [WIDTH-1 : 0] num,
                                              input logic [2:0] pos,
                                              output logic set_bit
                                            );
                      
    logic [WIDTH-1 : 0] mask;
                      
    always_comb begin
        mask = 1 << (pos-1);
        set_bit = |(mask & num);     // "|" - reduction OR operator - it takes all the bits
                                    // of the vector & ORs them together to give a single bit.
        if(set_bit) 
        $display("BIT SET");
        else 
        $display("BIT NOT SET");
               end

endmodule