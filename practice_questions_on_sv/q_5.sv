class locale;
  protected int b;


endclass

class protect extends locale;


  function int set();
    b=20;

    return super.b;


  endfunction
  function int get();
    return this.set();  
  endfunction
endclass


module tb;
  protect l=new();
  int c;
  initial begin
    c=l.get();
    $display("c=%0d",c);


  end



endmodule