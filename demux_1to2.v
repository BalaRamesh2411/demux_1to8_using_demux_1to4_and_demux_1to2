module demux_1to2 (
    input  i,
    input  sel,
    output y0,
    output y1
);

assign y0 = i & ~sel;
assign y1 = i & sel;

endmodule
