module buzzer(
    input wire clk,
    input wire rst,
    input wire enable,

    output reg buzzer_out
);

reg [15:0] count;
reg tone;

always @(posedge clk) begin
    if (rst) begin
        count <= 0;
        tone <= 0;
        buzzer_out <= 0;
    end 
    else begin
        if (enable) begin
            // simple frequency divider for beep sound
            if (count == 50000) begin
                count <= 0;
                tone <= ~tone;
            end 
            else begin
                count <= count + 1;
            end

            buzzer_out <= tone;
        end 
        else begin
            count <= 0;
            tone <= 0;
            buzzer_out <= 0;
        end
    end
end

endmodule