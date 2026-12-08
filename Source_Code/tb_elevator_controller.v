
`timescale 1ns / 1ps

module tb_elevator_controller;

    reg clk;
    reg reset;
    reg req1, req2, req3;

    wire [1:0] current_floor;
    wire up, down;

    elevator_controller uut (
        .clk(clk),
        .reset(reset),
        .req1(req1),
        .req2(req2),
        .req3(req3),
        .current_floor(current_floor),
        .up(up),
        .down(down)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        req1 = 0;
        req2 = 0;
        req3 = 0;

        // Reset
        #20;
        reset = 0;

        // Request Floor 3
        #10;
        req3 = 1;
        #10;
        req3 = 0;

        // Wait for elevator movement
        #50;

        // Request Floor 2
        req2 = 1;
        #10;
        req2 = 0;

        #50;

        // Request Floor 1
        req1 = 1;
        #10;
        req1 = 0;

        // Allow the final movement to complete
        #50;

        $finish;
    end

endmodule
