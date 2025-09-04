module tb;
  int da[];
  initial begin

    for(int i=0;i<10;i++)begin

      da={$urandom_range(10,20),da};
      $display("da=%p",da);
    end
  
  end
  
  
  
endmodule
  