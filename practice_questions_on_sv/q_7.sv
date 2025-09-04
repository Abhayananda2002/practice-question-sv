module tb;
  bit [8] array;
  
  initial begin
    array=$urandom_range(12,40);
    $display("array=%b",array);
    
    array=~array;
    
    $display("array=%b",array);

    
  end
  
endmodule


//invert each bit