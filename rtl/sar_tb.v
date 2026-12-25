// Testbench: an ideal analog half (switch, DAC, comparator) wrapped around sar_logic.
// You don't need to change this file.
`timescale 1ns/1ps

module sar_tb;
    localparam real VREF = 1.2;
    localparam real LSB  = VREF / 256.0;

    reg  clk = 0, rst_n = 0, start = 0;
    wire sample, done;
    wire [7:0] dac, dout;

    // ---- Ideal analog half: we replace these with real circuits later ----
    real vin = 0.0, vhold = 0.0;
    real vdac;
    always @(*) if (sample) vhold = vin;        // sampling switch
    always @(*) vdac = dac * LSB;               // capacitor DAC
    wire comp = (vhold >= vdac);                // comparator
    // -----------------------------------------------------------------------

    sar_logic dut (.clk(clk), .rst_n(rst_n), .start(start), .comp(comp),
                   .sample(sample), .dac(dac), .dout(dout), .done(done));

    always #50 clk = ~clk;                      // 10 MHz clock

    integer code, waited, errors = 0;
    reg show = 0, timed_out;

    always @(negedge clk) if (show && !sample)
        $display("   guess %b = %5.3f V   input higher? %s", dac, vdac, comp ? "yes, keep" : "no, clear");

    task convert(input real v);
        begin
            vin = v;
            @(negedge clk); @(negedge clk);     // time to sample
            start = 1; @(posedge clk); #1 start = 0;
            waited = 0;
            while (!done && waited < 20) begin @(posedge clk); #1 waited = waited + 1; end
            timed_out = !done;
        end
    endtask

    initial begin
        $dumpfile("sar.vcd"); $dumpvars(0, sar_tb);
        #120 rst_n = 1;

        $display("\nOne conversion, input = 0.800 V");
        show = 1; convert(0.8); show = 0;
        if (timed_out) begin
            $display("\nSTUCK: the conversion never finished. Check TODO 2.\n");
            $finish;
        end
        $display("   result %b = %0d = %5.3f V", dout, dout, dout * LSB);

        for (code = 0; code < 256; code = code + 1) begin
            convert((code + 0.5) * LSB);        // middle of each step
            if (timed_out || dout !== code[7:0]) begin
                errors = errors + 1;
                if (errors <= 3)
                    $display("   WRONG: input %5.3f V should give %0d, got %0d", vin, code, dout);
            end
        end
        if (errors == 0) $display("\nPASS: all 256 codes are correct.\n");
        else             $display("\nFAIL: %0d of 256 codes are wrong.\n", errors);
        $finish;
    end
endmodule
