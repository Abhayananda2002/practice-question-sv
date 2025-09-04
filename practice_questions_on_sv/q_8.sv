module tb;
  int da[];
  
  function int prime(int n);
    if(n<2)
      return 0;
    for(int i=2;i*i<=n;i++)begin
      if(n%i==0)
        return 0;
    end
        return 1;
   
      
      

    
    
  endfunction
  int x;
  
  initial begin
    
    da=new[20];
    foreach(da[i])begin
      x=$urandom_range(0,20);
      
      if(prime(x))
        da[i]=x;
      
      
    end
    $display("da=%p",da);
      
      
    
    
    
    
  end
  
  
endmodule