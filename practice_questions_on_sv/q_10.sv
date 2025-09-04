module pack_unpack;
  bit [10]da;
  bit da1[10];
  string s="Abhayananda";
  
  
  initial begin
  for(int i=0;i<10;i++)begin
    
    da=$urandom_range(10,100);
    da1[i]=$urandom_range(0,1);
        $display("da=%b",da);

  end
  $display("da1=%p",da1);
    
    {<<bit{da1}}=da1;
      $display("da1=%p",da1);
    {<<byte{s}}=s;
    $display("s=%s",s);
  end
endmodule