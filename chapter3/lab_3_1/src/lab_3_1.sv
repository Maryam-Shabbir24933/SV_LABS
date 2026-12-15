module barrel_shifter_8bit(
 input logic [7:0] data,
 input logic [2:0] amt,
 output logic [7:0] out );
 always_comb begin
 case (amt)
 3'o0: out = data;
 3'o1: out = {data[0], data[7:1]};
 3'o2: out = {data[1:0], data[7:2]};
 3'o3: out = {data[2:0], data[7:3]};
 3'o4: out = {data[3:0], data[7:4]};
 3'o5: out = {data[4:0], data[7:5]};
 3'o6: out = {data[5:0], data[7:6]};
 default: out = {data[6:0], data[7]};
 endcase
 end
endmodule



`timescale 1ns / 10ps

module testbench;

    logic [7:0] data;
    logic [2:0] amt;
    logic [7:0] out;
    logic [7:0] expected;
    integer i, j;
    barrel_shifter_8bit dut (.*);

    // Reference model
    function automatic logic [7:0] reference_model(
        input logic [7:0] d,
        input logic [2:0] a
    );
    reference_model = (d >> a) | (d << (8-a));
    endfunction

    initial begin

        // Exhaustive testing
  for (i = 0; i < 256; i = i + 1) begin
 for (j = 0; j < 8; j = j + 1) begin

data = i;
amt  = j;
expected = reference_model(data, amt);
  #1;
 if (out !== expected) begin
 $display("FAIL: data=%b amt=%0d out=%b expected=%b",data, amt, out, expected);
  $fatal(1, "8-bit barrel shifter verification failed");
  end
end
  end
 $display("PASS: All 2048 combinations verified successfully!");
$finish;

    end

endmodule