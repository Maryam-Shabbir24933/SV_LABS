
class random_num;
  rand bit [476:0] num;

  function void display();
   for (int i = 0; i < 477; i = i + 32)
     $display("%0d", num[i +: 32]);
  endfunction
endclass

module tb;
  random_num num1;
  initial begin
    num1 = new();
    num1.randomize();
      num1.display();
  end
endmodule
