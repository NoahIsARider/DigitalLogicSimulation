module testbench;
reg clk;
reg reset;
wire [6:0] seg;
//wire dp;
//wire [3:0] an;

seq_decector_board dut(.clk(clk),.nreset(~reset),.seg(seg),.dp(dp),.an(an));

initial begin
    clk=0;
    forever #5 clk=~clk;
end

initial begin
    reset=1;
    #200 reset=0;
    #400 $finish;  // 延长仿真时间到500ns
end

wire [3:0] addr=dut.addr_counter_inst.counter;
wire data=dut.sram_inst.dout;
wire [2:0] state=dut.fsm_inst.state;
wire [3:0] count=dut.count_counter_inst.counter;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0,testbench);
    // 添加周期级数据监控
    forever @(posedge clk) begin
        $display("CLK[%0t] ADDR:%2d DATA:%b STATE:%1d COUNT:%1d",
                $time, addr, data, state, count);
    end
end
endmodule