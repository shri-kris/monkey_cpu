// regfile.v
// input instr[25:21] (rs), [20:16] (rt), Result (WD), Regwrite (EN), RegAddr[4:0] (A3)
// output RD1, RD2



module regfile
(
    input  logic [31:0] instr,            // instruction
    input  logic [31:0] result,           // output of instruction after it goes thru the whole cpu
    input  logic        RegWrite,         // enable signal for regfile
    input  logic [4:0]  RegAddr,          // which register to write to
    input  logic        clk,

    output logic [31:0] RegData1,
    output logic [31:0] RegData2
);

    logic [31:0] rf [31:0]; // this is where the actual registers are declared internally
    logic [4:0] rs, rt;

    assign rs = instr[25:21]; // these correspond to the parts of the instruction that tell you
    assign rt = instr[20:16]; // which registers we are using for our instruction, rs and rt

    always @(posedge clk) begin
        if (RegWrite && (RegAddr != 5'b00000)) begin
            rf[RegAddr] <= result;
        end
    end

    always @(*) begin
        if (rs == 5'b00000) RegData1 = 32'h00000000; // hardcode data to 0 if address is 0
        else RegData1 = rf[rs];                      // otherwise produce the data from rf

        if (rt == 5'b00000) RegData2 = 32'h00000000; // same as above
        else RegData2 = rf[rt];
    end



endmodule