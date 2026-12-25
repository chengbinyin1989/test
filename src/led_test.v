`timescale 1ns / 1ps

// clk        : 100 MHz
// resetn     : active-low. While resetn is 0, led_o is held off (0).
// led_o      : active-high. One full blink (on then off) every 200 ms.
//              High for 100 ms, low for 100 ms.
module led_test (
    input  wire clk,
    input  wire resetn,
    output reg  led_o
);

    localparam integer CLK_FREQ_HZ     = 100_000_000;
    localparam integer BLINK_PERIOD_MS = 200;
    localparam integer TOGGLE_CYCLES   = (CLK_FREQ_HZ / 1000) * (BLINK_PERIOD_MS / 2);

    reg [31:0] cnt;

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            cnt   <= 32'd0;
            led_o <= 1'b0;
        end else if (cnt == TOGGLE_CYCLES - 1) begin
            cnt   <= 32'd0;
            led_o <= ~led_o;
        end else begin
            cnt <= cnt + 32'd1;
        end
    end

endmodule