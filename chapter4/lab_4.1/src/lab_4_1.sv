
module updown_ctr (
  input logic clk,
  input logic reset,
  input logic load,
  input logic up,
  input logic enable,
  input logic [31:0] din,
  output logic [31:0] count
);

  always @(posedge clk) begin
    if (reset)
      count <= 32'd0;

    else if (load)
      count <= din;

    else if (enable && up)
      count <= count + 32'b1;

    else if (enable && !up)
      count <= count - 32'b1;
  end

endmodule


module test;

  logic clk;
  logic reset;
  logic load;
  logic [31:0] din;
  logic up_down;
  logic enable;
  logic [31:0] count;

  // DUT instantiation
  updown_ctr dut (
    .clk    (clk),
    .reset  (reset),
    .load   (load),
    .up     (up_down),
    .enable (enable),
    .din    (din),
    .count  (count)
  );

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // Task 1 Reset counter
  task reset_ctr();
    @(negedge clk);
    reset = 1;

    repeat(3)
      @(posedge clk);

    @(negedge clk);
    reset = 0;
  endtask

  // Task 2:  Load data
  task ld_data(input logic [31:0] data);
    @(negedge clk);
    load = 1;
    din = data;

    @(negedge clk);
    load = 0;
  endtask

  // Task 3   Count UP
  task count_up();
    @(negedge clk);
    up_down = 1;
  endtask

  // Task 4: Count DOWN
  task count_dn();
    @(negedge clk);
    up_down = 0;
  endtask

  // Task 5: Start counter
  task start();
    @(negedge clk);
    enable = 1;
  endtask

  // Task 6: Stop counter
  task stop();
    @(negedge clk);
    enable = 0;
  endtask

  // Main test sequence
  initial begin

    // Initialize inputs
    reset = 0;
    load = 0;
    din = 0;
    up_down = 0;
    enable = 0;

    // Reset counter
    reset_ctr();

    //load 500 
    ld_data(500);
    $display(" Ctr: %0d", count);

    // Count UP
    count_up();
    start();
    repeat(3) @(negedge clk);
    stop();
    $display(" Final Ctr: %0d", count);
    $finish;

  end

endmodule