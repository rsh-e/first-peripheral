/*
 * Your first peripheral: a coin counter.
 * SPDX-License-Identifier: Apache-2.0
 *
 * Follow the tutorial: https://bristol-silicon.github.io/briss-docs/your-first-peripheral.html
 */

`default_nettype none

// ---------------------------------------------------------------------------
// THE PLUG. Every peripheral on our chip has exactly these inputs and outputs,
// so the CPU can talk to it. Don't change anything between here and the `);`
// ---------------------------------------------------------------------------
module tqvp_example (
    input         clk,          // Clock: everything happens on its rising edge
    input         rst_n,        // Reset: 0 = reset (the _n means "active low")

    input  [7:0]  ui_in,        // 8 input pins (not used in this exercise)
    output [7:0]  uo_out,       // 8 output pins: wire these to LEDs

    input [5:0]   address,      // Which register the CPU is talking to (0x00, 0x04, 0x08...)
    input [31:0]  data_in,      // The number the CPU is writing

    input [1:0]   data_write_n, // 11 = not writing, anything else = writing
    input [1:0]   data_read_n,  // 11 = not reading, anything else = reading

    output [31:0] data_out,     // The number the CPU reads back
    output        data_ready,   // 1 = "your read is ready"

    output        user_interrupt  // Not used in this exercise
);

// ---------------------------------------------------------------------------
// YOUR DESIGN GOES HERE. Build it up one step at a time with the tutorial.
//
//   Address | Name  | What it does
//   0x00    | COINS | READ:  how many coins (0-255)
//   0x04    | ADD   | WRITE: add the number written to the coins
//   0x08    | CLEAR | WRITE: set coins back to 0
//
// Also: after reset coins = 0; the 8 output pins always show the count;
// past 255 it wraps round (250 + 10 = 4).
//

reg [7:0] coins;
// assign something = (condition) ? value_if_true : value_if_false;
assign data_out = (address == 6'h0) ? {24'h0, coins} : 0;
assign uo_out = coins;
assign data_ready     = 1'b1;   // our answer is always ready straight away
assign user_interrupt = 1'b0;   // we don't use interrupts

// Tells the tools we're not using these inputs on purpose
wire _unused = &{ui_in, data_read_n, data_in[31:8], 1'b0};

wire writing = (data_write_n != 2'b11);
always @(posedge clk) begin
    if (!rst_n) begin
        coins <= 8'd0;
    end else if (writing && address == 6'h4 ) begin
        coins = coins + data_in[7:0];
    end else if (writing && address == 6'h8) begin
        coins = 0;
    end
end

// TODO step E: ...and adds data_in when the CPU writes to 0x04  -> 4 tests pass
// TODO step F: ...and clears coins when the CPU writes to 0x08  -> all 5 pass
// ---------------------------------------------------------------------------


endmodule
