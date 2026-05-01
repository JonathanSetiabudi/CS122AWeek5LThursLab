// 525 * 285 = 149625 pixels per frame
// 25MHz / 149625 = 167.78 frames per second

module top
(
    input  clk,
    output lcd_clk,        
    output lcd_den,      // Display Enable

    output [4:0] LCD_B, // 5-bit blue color data
    output [5:0] LCD_G, // 6-bit green color data
    output [4:0] LCD_R  // 5-bit red color data
);

assign lcd_clk = clk;

reg [9:0] h_counter = 0;
reg [8:0] v_counter = 0;

wire h_active = (h_counter < 480);
wire v_active = (v_counter < 272);
wire active = h_active & v_active;

assign lcd_den = active;

assign LCD_R = active ? (h_counter < 160 ? 5'b11111 : 5'b00000) : 5'b00000;
assign LCD_G = active ? ((h_counter >= 160 && h_counter < 320) ? 6'b111111 : 6'b000000) : 6'b000000;
assign LCD_B = active ? (h_counter >= 320 ? 5'b11111 : 5'b00000) : 5'b00000;

always @(posedge lcd_clk) begin
    // if (h_counter == 524) begin
    //     h_counter <= 0;
    //     if (v_counter == 284)
    //         v_counter <= 0;
    //     else
    //         v_counter <= v_counter + 1;
    // end else begin
    //     h_counter <= h_counter + 1;
    // end
    h_counter <= (h_counter + 1) % 525;
    v_counter <= (v_counter + 1) % 285;
end

endmodule