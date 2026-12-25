// 8-bit SAR logic: the digital half of the ADC.
// Finds one bit per clock, from the biggest (bit 7) to the smallest (bit 0).
`timescale 1ns/1ps

module sar_logic (
    input  wire       clk,
    input  wire       rst_n,   // active-low reset
    input  wire       start,   // 1 = begin a conversion
    input  wire       comp,    // comparator: 1 = input is at or above the DAC voltage
    output reg        sample,  // 1 = sampling switch closed
    output reg  [7:0] dac,     // the current guess, sent to the DAC
    output reg  [7:0] dout,    // the finished result
    output reg        done     // 1 for one clock when dout is ready
);

    reg       busy;
    reg [7:0] mask;            // one bit is 1: the bit being tested now

    // The guess after looking at the comparator.
    // If comp is 1, keep dac as it is.
    // If comp is 0, the guess was too high, so clear the bit marked by mask.
    wire [7:0] kept = comp ? dac : (dac & ~mask);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            busy   <= 1'b0;
            sample <= 1'b1;
            dac    <= 8'd0;
            mask   <= 8'd0;
            dout   <= 8'd0;
            done   <= 1'b0;
        end else begin
            done <= 1'b0;

            if (!busy) begin
                sample <= 1'b1;                 // keep tracking the input
                if (start) begin
                    sample <= 1'b0;             // open the switch: hold the input
                    busy   <= 1'b1;
                    mask   <= 8'b1000_0000;     // test the biggest bit first
                    dac    <= 8'b1000_0000;     // first guess = half of VREF
                end
            end else if (mask[0]) begin         // the last bit was just tested
                dout   <= kept;
                done   <= 1'b1;
                busy   <= 1'b0;
                sample <= 1'b1;
            end else begin
                mask <= mask >> 1;              // point at the next smaller bit
                dac  <= kept | (mask >> 1);     // save the decision and turn on the next bit
            end
        end
    end
endmodule
