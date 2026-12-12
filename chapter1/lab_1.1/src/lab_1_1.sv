//-------( a )---------
class hello;
  task greet(input string greeting);
    $display("%s", greeting);
    endtask
endclass


module tb;
  hello ihello;
  
  initial begin
  ihello=new();

    ihello.greet("HELLO WORLD");

  $finish;
  end
endmodule
//-------( b )---------
class hello;
  task greet(input string greeting);
    $display("%s", greeting);
    endtask
endclass


module tb;
  hello ihello;
  
  initial begin
  ihello=new();

    ihello.greet("My First SystemVerilog Program");

  $finish;
  end
endmodule
//----------------( c ) ------------------
// class hello;
//   task greet(input string greeting);
//     $display( "%t: %s",  $realtime, greeting);
//     endtask
// endclass


// module tb;
//   hello ihello;
  
//   initial begin
//   ihello=new();

//     ihello.greet("My First SystemVerilog Program");


//   $finish;
//   end
// endmodule