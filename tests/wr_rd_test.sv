class fifo_wr_rd_test extends fifo_test;
  `uvm_component_utils(fifo_wr_rd_test)
 fifo_write_read_sequence seq;
  function new(string name="fifo_wr_rd_test",uvm_component parent =null);
    super.new(name,parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    seq=fifo_write_read_sequence::type_id::create("seq");
  endfunction
  virtual task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq.start(env.agt.seqr);
    phase.drop_objection(this);
  endtask
endclass