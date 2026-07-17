class fifo_sequence extends uvm_sequence#(fifo_seq_item);
  `uvm_object_utils(fifo_sequence)
   fifo_seq_item req;
  function new(string name="fifo_sequence");
    super.new(name);
  endfunction

  virtual task body();
    repeat(15) begin
      req=fifo_seq_item::type_id::create("req");
      wait_for_grant();
      assert(req.randomize());
      send_request(req);
      wait_for_item_done();
    end
  endtask
endclass

//2.write_sequence
class fifo_write_sequence extends uvm_sequence#(fifo_seq_item);
  `uvm_object_utils(fifo_write_sequence)
fifo_seq_item item;
  function new(string name="fifo_write_sequence");
    super.new(name);
  endfunction
  

  virtual task body();
    repeat(8) begin
      item=fifo_seq_item::type_id::create("item");
      start_item(item);
      assert(item.randomize() with {item.wr==1;item.rd==0;});
      finish_item(item);
    end
      endtask
endclass
//3.read_sequence
class fifo_read_sequence extends uvm_sequence#(fifo_seq_item);
  `uvm_object_utils(fifo_read_sequence)
fifo_seq_item req;
  function new(string name="fifo_read_sequence");
    super.new(name);
  endfunction
virtual task body();
    repeat(8) begin
      `uvm_do_with(req,{req.rd==1;req.wr==0;});
      set_response_queue_depth(15);
    end
      endtask
endclass


//--------------------------------------------------------------
// 4. wr_rd_sequence - "write" complete first then "read"
// (sequence's inside sequences)
// Used in wr_then_rd_test.sv
//--------------------------------------------------------------

// Write complete then read complete

class fifo_wr_then_rd_sequence extends uvm_sequence#(fifo_seq_item);

  // Declaring sequences
  fifo_write_sequence wr_seq;
  fifo_read_sequence  rd_seq;

  `uvm_object_utils(fifo_wr_then_rd_sequence)

  // Constructor
  function new(string name = "fifo_wr_then_rd_sequence");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_do(wr_seq)
    `uvm_do(rd_seq)
  endtask

endclass
//------------------------------------------------------------
class fifo_write_read_sequence extends uvm_sequence#(fifo_seq_item);
  `uvm_object_utils(fifo_write_read_sequence)
fifo_seq_item req;
  function new(string name="fifo_write_sequence");
    super.new(name);
  endfunction
virtual task body();
  repeat(5) begin
    `uvm_do_with(req,{req.wr==1;req.rd==0;})
    `uvm_do_with(req,{req.wr==0;req.rd==1;})

    set_response_queue_error_report_disabled(1);
    end
      endtask
endclass

