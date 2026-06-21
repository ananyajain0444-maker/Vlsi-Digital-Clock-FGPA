module min_counter(
    input wire clk,
    input wire rst,
    input wire carry,
    output reg [5:0] min,
    output reg carry_out
);

always @(posedge clk) begin
    if (rst) begin
        min <= 0;
        carry_out <= 0;
    end 
    else if (carry) begin
        if (min == 59) begin
            min <= 0;
            carry_out <= 1;
        end 
        else begin
            min <= min + 1;
            carry_out <= 0;
        end
    end
end

endmodule