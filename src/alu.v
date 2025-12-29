// alu.v
// input srcA, srcB, ALUControl
// output Result, Zero



module alu
(
    input logic [31:0] srcA,
    input logic [31:0] srcB,
    input logic [3:0] ALUControl,

    output logic [31:0] ALUResult,
    output logic Zero,
    
);  
    localparam OP_ADD = 4'b0000;
    localparam OP_SUB = 4'b0001;
    localparam OP_AND = 4'b0010;
    localparam OP_OR  = 4'b0011;
    localparam OP_XOR = 4'b0100;
    localparam OP_SL = 4'b0101;
    localparam OP_SR = 4'b0110;
    

    always @* begin

        case (ALUControl)          
            OP_ADD: ALUResult = srcA + srcB;          
            OP_SUB: ALUResult = srcA - srcB;          
            OP_AND: ALUResult = srcA & srcB;         
            OP_OR:  ALUResult = srcA | srcB;
            OP_XOR: ALUResult = srcA ^ srcB;          
            OP_SL: ALUResult = srcA << srcB;   
            OP_SR: ALUResult = srcA >> srcB;       
            default: ALUResult = 32'b0;                
        endcase
    end

    assign Zero = (ALUResult == 32'b0);

endmodule