`include "uvm_macros.svh"
import uvm_pkg::*;

`include "sequence_item.sv"
`include "sequencer.sv"
`include "sequence.sv"
`include "driver.sv"
`include "interface.sv"
`include "monitor.sv"
`include "agent.sv"
`include "scoreboard.sv"
`include "env.sv"
`include "test.sv"
`include "wr_test.sv"
`include "wr_rd_test.sv"
`include "wr_then_rd_test.sv"
`include "wr_rd_parll_test.sv"

module testbench_top;

 reg clk;
 reg reset;
//clock generation
 initial begin
 clk=0;
 forever #5 clk=~clk;
 end

//Reset Generation 
initial begin
reset =0;
#5 reset=1;
end

//Interface_Instance
  fifo_interface in(clk,reset);

  fifo_sync dut(.data_in(in.data_in),
                .clk(in.clk),
                .rst_n(in.rst),
                .wr_en(in.wr),
                .rd_en(in.rd),
                .empty(in.empty),
                .full(in.full),
                .data_out(in.data_out) );

//Config Db
initial begin
    //set interface into config db, virtual intf, to get access in dynamic clss
    uvm_config_db#(virtual fifo_interface)::set(null,"*","vif",in);
end

//triggering test case
initial begin
    run_test("fifo_test");              // 1. random stimulus

   // run_test("fifo_wr_test");         // 2. write Only
    //run_test("fifo_wr_rd_test");      // 3. back to back write & read
    //run_test("fifo_wr_then_rd_test"); // 4. write complete then read
   
end
initial begin
  $dumpfile("dump.vcd");
  $dumpvars;
end

endmodule



