`timescale 1ns/1ps
// Testbench for digital_controller. Includes all 16 supplied practice rows
// plus two explicitly synthetic diagnostic cases.
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer pass_count = 0;
    integer fail_count = 0;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b),
        .output_y(output_y)
    );

    task check_case;
        input [8*24-1:0] case_name;
        input exp;
        begin
            #1;
            if (output_y === exp) begin
                $display("PASS %-24s expected=%b observed=%b", case_name, exp, output_y);
                pass_count = pass_count + 1;
            end else begin
                $display("FAIL %-24s expected=%b observed=%b", case_name, exp, output_y);
                fail_count = fail_count + 1;
            end
        end
    endtask

    initial begin
        // Supplied practice-data.csv: T01 through T16
        {reset,enable,input_a,input_b}=4'b0000; check_case("T01",1'b0);
        {reset,enable,input_a,input_b}=4'b0001; check_case("T02",1'b0);
        {reset,enable,input_a,input_b}=4'b0010; check_case("T03",1'b0);
        {reset,enable,input_a,input_b}=4'b0011; check_case("T04",1'b0);
        {reset,enable,input_a,input_b}=4'b0100; check_case("T05",1'b0);
        {reset,enable,input_a,input_b}=4'b0101; check_case("T06",1'b0);
        {reset,enable,input_a,input_b}=4'b0110; check_case("T07",1'b0);
        {reset,enable,input_a,input_b}=4'b0111; check_case("T08",1'b1);
        {reset,enable,input_a,input_b}=4'b1000; check_case("T09",1'b0);
        {reset,enable,input_a,input_b}=4'b1001; check_case("T10",1'b0);
        {reset,enable,input_a,input_b}=4'b1010; check_case("T11",1'b0);
        {reset,enable,input_a,input_b}=4'b1011; check_case("T12",1'b0);
        {reset,enable,input_a,input_b}=4'b1100; check_case("T13",1'b0);
        {reset,enable,input_a,input_b}=4'b1101; check_case("T14",1'b0);
        {reset,enable,input_a,input_b}=4'b1110; check_case("T15",1'b0);
        {reset,enable,input_a,input_b}=4'b1111; check_case("T16",1'b0);

        // Synthetic missing/unknown-input diagnostic: X propagates in simulation.
        {reset,enable,input_a,input_b}=4'b01x1;
        #1;
        if (output_y === 1'bx) begin
            $display("PASS SYN_MISSING_INPUT       expected=x observed=%b", output_y);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL SYN_MISSING_INPUT       expected=x observed=%b", output_y);
            fail_count = fail_count + 1;
        end

        // Synthetic constraint case: reset asserted must force output low.
        {reset,enable,input_a,input_b}=4'b1111; check_case("SYN_RESET_DOMINATES",1'b0);

        $display("SUMMARY passed=%0d failed=%0d", pass_count, fail_count);
        $finish;
    end
endmodule
