// SWYNEX VLSI Design Internship - Curriculum V2 / Task 02
// Synthesizable 1-bit digital controller
// Function: output is asserted only when reset is inactive and
// enable, input_a, and input_b are all asserted.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
