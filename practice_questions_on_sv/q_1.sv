class prime_no;
  rand int a;
  constraint a_c {
    a inside {[0:100]};
  }
  function automatic bit prime(input int n);
    if (n < 2)
      return 0;
    for (int i = 2; i * i <= n; i++) begin
      if (n % i == 0)
        return 0;
    end
    return 1;
  endfunction
endclass
module tb;
  prime_no p = new();
  initial begin
    repeat(50) begin
      p.randomize();
      $display(" a = %0d", p.a);
      if (p.prime(p.a)) begin
        if (p.a < 50) begin
          p.a = p.a - 9;
          $display("Less than 50 and Prime → Adjusted a = %0d", p.a);
        end
        else begin
          p.a = p.a + 9;
          $display("Greater than 50 and Prime → Adjusted a = %0d", p.a);
        end
      end
    end
  end
endmodule
