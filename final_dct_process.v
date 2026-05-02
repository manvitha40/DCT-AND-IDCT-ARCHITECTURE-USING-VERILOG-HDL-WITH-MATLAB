// final_dct_process.v  -- simplified single-stage DCT for FPGA testing
module final_dct_process(
    clk,
    reset,
    data_rdy,
    im0,im1,im2,im3,im4,im5,im6,im7,
    c0,c1,c2,c3,c4,c5,c6,c7,
    crdy
);

    input  wire        clk;
    input  wire        reset;     // note: original code used ~reset as reset active; keep same polarity if top uses that
    input  wire        data_rdy;

    input  wire [16:0] im0;
    input  wire [16:0] im1;
    input  wire [16:0] im2;
    input  wire [16:0] im3;
    input  wire [16:0] im4;
    input  wire [16:0] im5;
    input  wire [16:0] im6;
    input  wire [16:0] im7;

    output wire [16:0] c0;
    output wire [16:0] c1;
    output wire [16:0] c2;
    output wire [16:0] c3;
    output wire [16:0] c4;
    output wire [16:0] c5;
    output wire [16:0] c6;
    output wire [16:0] c7;

    output wire        crdy;

    // capture registers for inputs
    reg [16:0] tim0, tim1, tim2, tim3, tim4, tim5, tim6, tim7;
    reg        data_rdy_q;

    // DCT outputs from the single-stage DCT module
    wire [16:0] dim0, dim1, dim2, dim3, dim4, dim5, dim6, dim7;

    // capture inputs when data_rdy asserted, delay data_rdy by one clock
    always @(posedge clk) begin
        if (~reset) begin
            tim0 <= 17'd0;
            tim1 <= 17'd0;
            tim2 <= 17'd0;
            tim3 <= 17'd0;
            tim4 <= 17'd0;
            tim5 <= 17'd0;
            tim6 <= 17'd0;
            tim7 <= 17'd0;
            data_rdy_q <= 1'b0;
        end else begin
            if (data_rdy) begin
                tim0 <= im0;
                tim1 <= im1;
                tim2 <= im2;
                tim3 <= im3;
                tim4 <= im4;
                tim5 <= im5;
                tim6 <= im6;
                tim7 <= im7;
            end
            data_rdy_q <= data_rdy;
        end
    end

    assign crdy = data_rdy_q;

    // instantiate single-stage DCT (timX -> dimX)
    d1_dct_process_final inst_dct1 (
        .x0(tim0), .x1(tim1), .x2(tim2), .x3(tim3),
        .x4(tim4), .x5(tim5), .x6(tim6), .x7(tim7),
        .y0(dim0), .y1(dim1), .y2(dim2), .y3(dim3),
        .y4(dim4), .y5(dim5), .y6(dim6), .y7(dim7)
    );

    // drive outputs directly from first-stage DCT
    assign c0 = dim0;
    assign c1 = dim1;
    assign c2 = dim2;
    assign c3 = dim3;
    assign c4 = dim4;
    assign c5 = dim5;
    assign c6 = dim6;
    assign c7 = dim7;

endmodule
