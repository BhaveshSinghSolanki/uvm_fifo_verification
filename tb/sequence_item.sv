class fifo_seq_item extends uvm_sequence_item;
  
   rand bit [7:0] data_in;
   rand bit rd;
   rand bit wr;
   
   bit full;
   bit empty;
   bit [7:0] data_out;
 `uvm_object_utils_begin(fifo_seq_item)
`uvm_field_int(data_in, UVM_DEFAULT)
  `uvm_field_int(wr,UVM_DEFAULT)
`uvm_field_int(rd,UVM_DEFAULT)
`uvm_field_int(full,UVM_DEFAULT)
`uvm_field_int(empty,UVM_DEFAULT)
`uvm_field_int(data_out,UVM_DEFAULT)
  `uvm_object_utils_end

  function new(string name="fifo_seq_item");
    super.new(name);
  endfunction
endclass

