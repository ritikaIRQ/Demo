// Swap all even and odd bits

module swap_odd_even # (parameter WIDTH = 8) (input logic [WIDTH-1:0] num,
                                              output logic [WIDTH-1:0] num_out
                                             );

    logic [WIDTH-1:0] even_bits, odd_bits;

    always_comb begin

        even_bits = (num & 'h55) << 1;
        odd_bits = (num & 'hAA) >> 1;

        num_out = even_bits | odd_bits;
    end

endmodule
