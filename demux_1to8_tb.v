`include "demux_1to8.v"

module tb;

reg i;
reg [2:0]sel;
wire [7:0]y;

demux_1to8 dut(i, sel, y);

initial begin
    $display("Simulation Start");

    $monitor("time=%0t i=%b sel=%b y=%b",
              $time, i, sel, y);

    repeat(10) begin
        {i,sel} = $random;
        #10;
    end

   
end

endmodule


