module seg_mux(
    input wire clk,
    input wire rst,

    input wire [4:0] hour,
    input wire [5:0] min,

    output reg [3:0] digit,
    output reg [3:0] select
);

reg [1:0] count;

always @(posedge clk) begin
    if (rst)
        count <= 0;
    else
        count <= count + 1;
end

always @(*) begin
    case (count)
        2'd0: begin select = 4'b1110; digit = min % 10; end
        2'd1: begin select = 4'b1101; digit = min / 10; end
        2'd2: begin select = 4'b1011; digit = hour % 10; end
        2'd3: begin select = 4'b0111; digit = hour / 10; end
    endcase
end

endmodule