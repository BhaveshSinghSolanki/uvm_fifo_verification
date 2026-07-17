`define DRIV_IF vif.DRIVER.driver_cb
class fifo_driver extends uvm_driver#(fifo_seq_item);
  `uvm_component_utils(fifo_driver)
virtual fifo_interface vif;
fifo_seq_item trans;
  function new(string name="fifo_driver",uvm_component parent =null);
    super.new(name,parent);
  endfunction
  virtual function void  build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual fifo_interface)::get(this,"","vif",vif))
      `uvm_fatal("NO_VIF",{"virtual interface must be set for:",get_full_name(),".vif"});
    trans=fifo_seq_item::type_id::create("trans");
   
  endfunction

  virtual task run_phase(uvm_phase phase);
     forever begin
    
seq_item_port.get_next_item(trans);

@(posedge vif.DRIVER.clk);

`DRIV_IF.wr      <= trans.wr;
`DRIV_IF.rd      <= trans.rd;
`DRIV_IF.data_in <= trans.data_in;

@(posedge vif.DRIVER.clk);

`DRIV_IF.wr <= 0;
`DRIV_IF.rd <= 0;

seq_item_port.item_done();
       
     end
  endtask
 /* virtual task  drive_task();
    @(posedge vif.DRIVER.clk);
    `DRV_IF.wr<=trans.wr;
    `DRV_IF.rd<=trans.rd;
    if(trans.wr)begin
   `DRV_IF.data_in<=trans.data_in;
      end
endtask
*/
  
    endclass