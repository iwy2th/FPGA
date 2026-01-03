`timescale 1ns/1ns
module led_control_tb;
    reg A, B, C;
    wire LED;
    integer i;
				
    // Instantiate the led_control module
    led_control dut(
        .A(A),
        .B(B),
        .C(C),
        .LED(LED)
    );
    
    initial begin
        // Test all possible combinations using a loop
        for (i = 0; i < 8; i = i + 1) begin
            {A, B, C} = i;
            #10;
        end
        
        #10 $finish;
    end
    
    // Monitor changes
    initial begin
        $monitor("Time=%0t A=%b B=%b C=%b LED=%b", $time, A, B, C, LED);
    end
endmodule

