module sec_counter(
    input wire clk,
    input wire rst,
    input wire tick,
    output reg [5:0] sec,
    output reg carry
);

always @(posedge clk) begin
    if (rst) begin
        sec <= 0;
        carry <= 0;
    end 
    else if (tick) begin
        if (sec == 59) begin
            sec <= 0;
            carry <= 1;
        end 
        else begin
            sec <= sec + 1;
            carry <= 0;
        end
    end
end

endmodule