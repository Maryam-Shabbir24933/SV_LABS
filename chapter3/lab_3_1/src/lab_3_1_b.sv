module barrel_shifter_32bit(
    input  logic [31:0] data,
    input  logic [5:0] amt,
    output logic [31:0] out
);

    logic [63:0] temp;
    integer i;

    always_comb begin

        temp = {data, data};

        if (amt <= 32) begin
            for (i = 0; i < 32; i = i + 1) begin
                out[i] = temp[i + amt];
            end
        end
        else
            out = 'x;
    end
endmodule
module testbench;

    logic [31:0] data;
    logic [5:0] amt;
    logic [31:0] out;
    logic [31:0] expected;

    integer i, j;

    barrel_shifter_32bit dut (.*);

    // Reference model
    function automatic logic [31:0] reference_model(
        input logic [31:0] d,
        input logic [5:0] a
    );

        reference_model = ({d, d} >> a);

    endfunction

    initial begin

        // Random testing

        for (i = 0; i < 100; i = i + 1) begin

            data = $urandom;

            for (j = 0; j <= 32; j = j + 1) begin

                data = data;
                amt  = j;

                expected = reference_model(data, amt);

                #1;

                if (out !== expected) begin

                    $display("FAIL: data=%b amt=%0d out=%b expected=%b",
                             data, amt, out, expected);

                    $fatal(1, "32-bit barrel shifter verification failed");

                end

            end

        end

        $display("PASS: All 3300 combinations verified successfully!");

        $finish;

    end

endmodule
// NO exhuastive testing not possible because it gives total of 2^32 combinations for data and 32 bit for shift amt