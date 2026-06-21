module ui_fsm(
    input wire clk,
    input wire rst,

    input wire btn_mode,
    input wire btn_up,
    input wire btn_down,
    input wire btn_alarm,

    output reg [1:0] mode,     // 00 = run, 01 = set time, 10 = set alarm
    output reg inc_hr,
    output reg inc_min,
    output reg alarm_en
);

reg [1:0] state;

// mode states
localparam RUN      = 2'b00;
localparam SET_TIME = 2'b01;
localparam SET_ALM  = 2'b10;

always @(posedge clk) begin
    if (rst) begin
        state <= RUN;
        mode <= RUN;
        inc_hr <= 0;
        inc_min <= 0;
        alarm_en <= 0;
    end 
    else begin

        // =========================
        // MODE CHANGE
        // =========================
        if (btn_mode) begin
            if (state == RUN)
                state <= SET_TIME;
            else if (state == SET_TIME)
                state <= SET_ALM;
            else
                state <= RUN;

            mode <= state;
        end

        // reset pulses
        inc_hr <= 0;
        inc_min <= 0;

        // =========================
        // SET TIME MODE
        // =========================
        if (state == SET_TIME) begin
            if (btn_up)
                inc_min <= 1;

            if (btn_down)
                inc_hr <= 1;
        end

        // =========================
        // SET ALARM MODE
        // =========================
        if (state == SET_ALM) begin
            if (btn_up)
                inc_min <= 1;

            if (btn_down)
                inc_hr <= 1;
        end

        // =========================
        // ALARM ENABLE TOGGLE
        // =========================
        if (btn_alarm)
            alarm_en <= ~alarm_en;

    end
end

endmodule