module led_control(
    input wire A,
    input wire B,
    input wire C,
    output wire LED
);

    wire not_A;
    wire and1_out;
    wire nand_out;
    wire and2_out;  // thêm wire cho kết quả AND thứ 2
    
    // NOT gate
    not(not_A, A);
    
    // AND gate đầu tiên
    and(and1_out, not_A, B);
    
    // AND gate thứ hai
    and(and2_out, B, C);
    
    // NAND gate (tương đương với AND rồi NOT)
    not(nand_out, and2_out);
    
    // Final OR gate
    or(LED, and1_out, nand_out);

endmodule

