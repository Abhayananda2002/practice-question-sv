 class base;
   int a;
   function new();
   endfunction
   virtual function void set();
     this.a=20;
   endfunction
   
 endclass
class child extends base;
    base b=new();

  int a;
  function new();
  endfunction
  function  void set();
    super.set();
    b.a=40;
  endfunction
  
  
endclass

module tb;
  child ch=new();
  
  initial begin
    ch.set();
    $display("a=%0d",ch.b.a);
        $display("a=%0d",ch.a);

    
    
  end
  
  
  
endmodule