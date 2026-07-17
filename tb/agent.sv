class fifo_test extends uvm_test;
  `uvm_component_utils(fifo_test)
  
  fifo_environment env;
  fifo_sequence fifo_seq;

  function new(string name="fifo_test",uvm_component parent =null);
    super.new(name,parent);
  endfunction


  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env= fifo_environment::type_id::create("env",this);
    fifo_seq=fifo_sequence::type_id::create("fifo_seq");

  endfunction
 
 virtual function void end_of_elaboration_phase(uvm_phase phase);
  super.end_of_elaboration_phase(phase);

  uvm_top.print_topology();
endfunction

  virtual task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    fifo_seq.start(env.agt.seqr);
    phase.drop_objection(this);
  endtask

endclass