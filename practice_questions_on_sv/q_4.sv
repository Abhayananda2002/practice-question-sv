class locale;
  local int a;
  
  function int set();
    a=20;
    return this.a;
    
    
  endfunction
  function int get();
    return this.set();  
endfunction
  
endclass

module tb;
  locale l=new();
  int c;
  initial begin
    c=l.get();
    $display("c=%0d",c);
    
    
  end
  
  
  
endmodule