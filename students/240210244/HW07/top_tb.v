module top_tb;
 wire clk;
 wire led_fast, led_slow;
 clk_gen u1(clk);
 led_blink u2(clk, led_fast, led_slow);
 initial
 begin
     $dumpfile("wave.vcd");
     $dumpvars(0, top_tb);
     #4000 $finish;
 end
 endmodule