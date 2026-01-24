// alu.tb.v
`timescale 1ns/1ps

module alu_tb;

  logic [31:0] srcA, srcB;
  logic [3:0]  ALUControl;
  logic [31:0] ALUResult;
  logic        Zero;

  // Opcodes (match alu.v)
  localparam logic [3:0] OP_ADD = 4'b0000;
  localparam logic [3:0] OP_SUB = 4'b0001;
  localparam logic [3:0] OP_AND = 4'b0010;
  localparam logic [3:0] OP_OR  = 4'b0011;
  localparam logic [3:0] OP_XOR = 4'b0100;
  localparam logic [3:0] OP_SL  = 4'b0101;
  localparam logic [3:0] OP_SR  = 4'b0110;

  alu dut (
    .srcA(srcA),
    .srcB(srcB),
    .ALUControl(ALUControl),
    .ALUResult(ALUResult),
    .Zero(Zero)
  );

  task automatic apply(
    input logic [31:0] a,
    input logic [31:0] b,
    input logic [3:0]  op,
    input string       name
  );
    begin
      srcA       = a;
      srcB       = b;
      ALUControl = op;
      #1; // settle
      $display("%0t | %-14s op=%b A=%h B=%h => R=%h Z=%b",
               $time, name, op, a, b, ALUResult, Zero);
    end
  endtask

  initial begin
    // init
    srcA = '0; srcB = '0; ALUControl = '0;
    #1;

    apply(32'd3,        32'd4,        OP_ADD, "ADD 3+4");
    apply(32'd10,       32'd3,        OP_SUB, "SUB 10-3");
    apply(32'd7,        32'd7,        OP_SUB, "SUB 7-7");        // expect Zero=1
    apply(32'hF0F0F0F0, 32'h0FF000FF, OP_AND, "AND");
    apply(32'hF0F0F0F0, 32'h0FF000FF, OP_OR,  "OR");
    apply(32'hAAAA5555, 32'hFFFF0000, OP_XOR, "XOR");
    apply(32'h00000001, 32'd4,        OP_SL,  "SL 1<<4");
    apply(32'h80000000, 32'd31,       OP_SR,  "SR msb>>31");

    // Note: we use full srcB as shift amount; try a “big shift”
    apply(32'h00000001, 32'd40,       OP_SL,  "SL 1<<40");

    $finish;
  end

endmodule
