`include "demux_1to2.v"
`include "demux_1to4.v"

module demux_1to8 (
    input        i,
    input  [2:0] sel,
    output [7:0] y
);

wire w0, w1;

// First stage: 1-to-2 DEMUX
demux_1to2 d1 (
    .i(i),
    .sel(sel[2]),
    .y0(w0),
    .y1(w1)
);

// Second stage: two 1-to-4 DEMUXes
demux_1to4 d2 (
    .i(w0),
    .sel(sel[1:0]),
    .y(y[3:0])
);

demux_1to4 d3 (
    .i(w1),
    .sel(sel[1:0]),
    .y(y[7:4])
);

endmodule
