class static_arror;
 int a;
  
  static  function int get(output int x);
    return x;
    
  
  endfunction


endclass
module tb;
  static_arror b=new();
  initial begin
    b.a=20;
    $display("a=%0d",b.get(b.a));
  end 
endmodule