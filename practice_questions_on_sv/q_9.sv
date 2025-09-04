module ass;
  
  int asso[string];
  string s;
  
  initial begin
    for(int i=0;i<10;i++)begin
      s=$sformatf("key-%0d",i);
      asso[s]=$urandom_range(10,100);
      
    end
    
    $display("asso=%p",asso);
  end
  
  
  
  
  
endmodule