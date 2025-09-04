class randomization;
  typedef struct{
    rand logic a;
    rand bit[31:0]addr;
    rand byte data;
  }fields;
  rand bit[1:0]s;
  rand fields value;
  rand fields value1;
  function void post_randomize();
    logic b=1'bx;
    logic c=1'bz;
    if(s==2)begin
    value.a=b;
      value1.a=b;
    end
      
    if(s==3)begin
      value.a=c;
     value1.a=c;
    end
    $display("value=%p",value);
    $display("value1=%p",value1);
    $display("s=%b",s);
  endfunction
  task operation();
    int sum;
    if(value.a==0 && value1.a==0)begin
    sum=value.data+value1.data;
      $display("sum=%0d",sum);
    end
    if(value.a==1 && value1.a==1)begin
      if(value.addr>value1.addr && value.data>value1.data)
        $display("1st instance variables are greater than 2nd instance");
      else if(value.addr<value1.addr && value.data<value1.data)
        $display("1st instance variables are smaller than 2nd instance");
      else if(value.addr==value1.addr && value.data==value1.data)
         $display("1st instance variables are greater than 2nd instance");
     else if(value.addr<value1.addr && value.data>value1.data)
         $display("1st instance addr is lesser than 2nd instance   and 1st data instance is greater than 2nd instance");
     else if(value.addr>value1.addr && value.data<value1.data)
        $display("1st instance addr is greater than 2nd instance   and 1st data instance is smaller than 2nd instance");
      else
        $display("nothing new");
    end
     
   else begin
     $display("value.data=%d value1.data=%d",value.data,value1.data);

      value.data=value.data^value1.data;
      value1.data=value.data^value1.data;
      value.data=value.data^value1.data;
     $display("value.data=%d value1.data=%d",value.data,value1.data);
     
     $display("value.addr=%d value1.addr=%d",value.addr,value1.addr);

        value.addr=value.addr^value1.addr;
      value1.addr=value.addr^value1.addr;
      value.addr=value.addr^value1.addr;
     $display("value.addr=%d value1.addr=%d",value.addr,value1.addr);
    end
    
  endtask

endclass

module tb;
  randomization r=new();
  initial begin
      repeat(10)begin
    r.randomize();
    r.operation();
  end    
  end 
endmodule



