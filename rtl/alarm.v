module alarm(
    input wire clk,
    input wire rst,
    input wire en,

    input wire [4:0] hour,
    input wire [5:0] min,

    input wire [4:0] alarm_hour,
    input wire [5:0] alarm_min,

    output reg buzz
);

always @(posedge clk) begin
    if (rst)
        buzz <= 0;
    else if (en && (hour == alarm_hour) && (min == alarm_min))
        buzz <= 1;
    else
        buzz <= 0;
end

endmodule