module hour_counter(
    input wire clk,
    input wire rst,
    input wire carry,
    output reg [4:0] hour
);

always @(posedge clk) begin
    if (rst)
        hour <= 0;
    else if (carry) begin
        if (hour == 23)
            hour <= 0;
        else
            hour <= hour + 1;
    end
end

endmodule