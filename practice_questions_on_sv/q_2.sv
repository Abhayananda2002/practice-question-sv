class counter;
  static bit [3:0]count;
  


  covergroup cg;
    coverpoint count{
    
      bins a[]={[0:15]};
    }
  endgroup
    function new();
     count=0;
      cg=new();
  endfunction 
  
  task run();
    cg.sample();
    
  endtask
    
  
  
endclass

module tb;
  counter c=new();
  initial begin
    repeat(16
          )begin
      counter::count++;
      $display("%d",counter::count);
  end
    c.run();
    $display("%f",$get_coverage);
    
    
  end
  
  
endmodule