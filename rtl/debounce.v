module debounce(
    input wire clk,
    input wire rst,
    input wire noisy_in,

    output reg clean_out
);

reg [19:0] count;
reg stable_state;

always @(posedge clk) begin
    if (rst) begin
        count <= 0;
        stable_state <= 0;
        clean_out <= 0;
    end 
    else begin
        if (noisy_in == stable_state) begin
            count <= 0;
        end 
        else begin
            count <= count + 1;

            // when signal stays stable long enough, accept it
            if (count == 1000000) begin
                stable_state <= noisy_in;
                clean_out <= noisy_in;
                count <= 0;
            end
        end
    end
end

endmodule