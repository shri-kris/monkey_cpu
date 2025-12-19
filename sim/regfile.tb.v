`timescale 1ns/1ps

module regfile_tb;

  logic [31:0] instr;
  logic [31:0] result;
  logic        RegWrite;
  logic [4:0]  RegAddr;
  logic        clk;
  logic [31:0] RegData1;
  logic [31:0] RegData2;

  // DUT
  regfile dut (
    .instr(instr),
    .result(result),
    .RegWrite(RegWrite),
    .RegAddr(RegAddr),
    .clk(clk),
    .RegData1(RegData1),
    .RegData2(RegData2)
  );

  // clock
  initial clk = 0;
  always #5 clk = ~clk;

  // helper: set rs/rt inside instr
  task automatic set_rs_rt(input logic [4:0] rs, input logic [4:0] rt);
    begin
      instr = 32'd0;
      instr[25:21] = rs;
      instr[20:16] = rt;
    end
  endtask

  // helper: write a register (one-cycle pulse)
  task automatic write_reg(input logic [4:0] addr, input logic [31:0] data);
    begin
      RegAddr   = addr;
      result    = data;
      RegWrite  = 1'b1;
      @(posedge clk);
      #1;               // allow NBA update to settle for read checks
      RegWrite  = 1'b0;
    end
  endtask

  initial begin
    // init inputs
    instr    = 32'd0;
    result   = 32'd0;
    RegWrite = 1'b0;
    RegAddr  = 5'd0;

    // wait a bit
    repeat (2) @(posedge clk);

    // 1: write r5 and read it back on port1 (rs)
    write_reg(5'd5, 32'h1234_5678);
    set_rs_rt(5'd5, 5'd0);
    #1;
    if (RegData1 !== 32'h1234_5678) $fatal(1, "FAIL: r5 read on RegData1 got %h", RegData1);
    if (RegData2 !== 32'd0)         $fatal(1, "FAIL: r0 read on RegData2 got %h", RegData2);

    // 2: write r7 and read it back on port2 (rt)
    write_reg(5'd7, 32'hDEAD_BEEF);
    set_rs_rt(5'd0, 5'd7);
    #1;
    if (RegData1 !== 32'd0)         $fatal(1, "FAIL: r0 read on RegData1 got %h", RegData1);
    if (RegData2 !== 32'hDEAD_BEEF) $fatal(1, "FAIL: r7 read on RegData2 got %h", RegData2);

    // 3: confirm reg0 stays zero even if you try to write it
    write_reg(5'd0, 32'hFFFF_FFFF);
    set_rs_rt(5'd0, 5'd0);
    #1;
    if (RegData1 !== 32'd0 || RegData2 !== 32'd0)
      $fatal(1, "FAIL: reg0 not zero. RegData1=%h RegData2=%h", RegData1, RegData2);

    $display("PASS: regfile basic tests passed");
    $finish;
  end

endmodule
