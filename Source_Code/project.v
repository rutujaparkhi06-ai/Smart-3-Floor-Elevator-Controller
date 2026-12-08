
module elevator_controller (
    input wire clk,
    input wire reset,
    input wire req1,
    input wire req2,
    input wire req3,

    output reg [1:0] current_floor,
    output wire up,
    output wire down
);

    reg [1:0] target_floor;

    // Floor encoding:
    // 01 = Floor 1
    // 10 = Floor 2
    // 11 = Floor 3

    // Capture the requested floor and move
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_floor <= 2'b01;
            target_floor  <= 2'b01;
        end
        else begin

            // Request priority: Floor 1, Floor 2, Floor 3
            if (req1)
                target_floor <= 2'b01;
            else if (req2)
                target_floor <= 2'b10;
            else if (req3)
                target_floor <= 2'b11;

            // Move one floor per clock cycle
            if (current_floor < target_floor)
                current_floor <= current_floor + 1'b1;
            else if (current_floor > target_floor)
                current_floor <= current_floor - 1'b1;
        end
    end

    // Direction indicators
    assign up   = (current_floor < target_floor);
    assign down = (current_floor > target_floor);

endmodule
