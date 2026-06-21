module top(
    input wire clk,
    input wire rst,
    input wire alarm_en,

    output wire [6:0] seg,
    output wire [3:0] an,
    output wire buzzer
);

wire tick;

// time signals
wire [5:0] sec;
wire [5:0] min;
wire [4:0] hour;

// carry signals
wire min_carry;
wire hour_carry;

// alarm signal
wire buzz;

// =========================
// CLOCK DIVIDER
// =========================
clk_div u_clk (
    .clk(clk),
    .rst(rst),
    .tick(tick)
);

// =========================
// SECONDS COUNTER
// =========================
sec_counter u_sec (
    .clk(clk),
    .rst(rst),
    .tick(tick),
    .sec(sec),
    .carry(min_carry)
);

// =========================
// MINUTES COUNTER
// =========================
min_counter u_min (
    .clk(clk),
    .rst(rst),
    .carry(min_carry),
    .min(min),
    .carry_out(hour_carry)
);

// =========================
// HOURS COUNTER
// =========================
hour_counter u_hour (
    .clk(clk),
    .rst(rst),
    .carry(hour_carry),
    .hour(hour)
);

// =========================
// ALARM MODULE
// (Example fixed alarm time: 07:30)
// =========================
alarm u_alarm (
    .clk(clk),
    .rst(rst),
    .en(alarm_en),
    .hour(hour),
    .min(min),
    .alarm_hour(5'd7),
    .alarm_min(6'd30),
    .buzz(buzz)
);

assign buzzer = buzz;

// =========================
// 7-SEG DISPLAY MUX
// =========================
wire [3:0] digit;
wire [3:0] select;

seg_mux u_mux (
    .clk(clk),
    .rst(rst),
    .hour(hour),
    .min(min),
    .digit(digit),
    .select(select)
);

// =========================
// SEGMENT DECODER
// =========================
seg7_decoder u_seg (
    .digit(digit),
    .seg(seg)
);

assign an = select;

endmodule