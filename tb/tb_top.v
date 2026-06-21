`timescale 1ns/1ps

module tb_top;

reg clk;
reg rst;
reg alarm_en;

wire [6:0] seg;
wire [3:0] an;
wire buzzer;

// =========================
// DUT (Device Under Test)
// =========================
top dut (
    .clk(clk),
    .rst(rst),
    .alarm_en(alarm_en),
    .seg(seg),
    .an(an),
    .buzzer(buzzer)
);

// =========================
// CLOCK GENERATION
// =========================
initial begin
    clk = 0;
    forever #5 clk = ~clk;   // 100MHz simulation clock
end

// =========================
// TEST STIMULUS
// =========================
initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, tb_top);

    // RESET
    rst = 1;
    alarm_en = 0;

    #50;
    rst = 0;

    // Enable alarm after reset
    #100;
    alarm_en = 1;

    // Run simulation
    #5000;

    // Disable alarm
    alarm_en = 0;

    #2000;

    $finish;
end

endmodule