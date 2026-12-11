
module top (
    input clk,output [7:0] led
);

wire zero;

wire [31:0] PCin, PCout;
wire [31:0] RD1, RD2, WD, instrout;
wire [31:0] immout, PCpfout;
wire [31:0] ALUin2, ALUout, memdata;

wire ALUSrc, MemtoReg, Regwrite;
wire Memread, Memwrite, Branch;

wire [1:0] Aluop;
wire [3:0] Control;

// Program Counter
PCcounter PC1 (
    .clk(clk),
    .PCin(PCin),
    .PCout(PCout)
);

// Instruction Memory
instrmem IM1 (
    .PCin(PCout),
    .instrout(instrout)
);

// Register File
regfile RF1 (
    .clk(clk),
    .Regwrite(Regwrite),
    .R1(instrout[19:15]),
    .R2(instrout[24:20]),
    .W1(instrout[11:7]),
    .WD(WD),
    .RD1(RD1),
    .RD2(RD2)
);

// Main Controller
mainController CU1 (
    .Opcode(instrout[6:0]),
    .ALUSrc(ALUSrc),
    .MemtoReg(MemtoReg),
    .RegWrite(Regwrite),
    .MemRead(Memread),
    .MemWrite(Memwrite),
    .Branch(Branch),
    .Aluop(Aluop)
);

// ALU Control
ALUControl AC1 (
    .Aluop(Aluop),
    .funct7(instrout[31:25]),
    .funct3(instrout[14:12]),
    .Control(Control)
);

// Immediate Generator
immediategeneration IG1 (
    .In(instrout),
    .Out(immout)
);

// PC + 4
PCplusfour PC4 (
    .PCin(PCout),
    .PCout(PCpfout)
);

// Branch target = PC + immediate


// PC Multiplexer
PCmux P1(.PCpf(PCpfout),.PCin(PCout),.immIn(immout),.Branch(Branch),.newpc(PCin),.zeroin(zero));

// ALU input multiplexer
ALUmux AM1 (
    .Reg2(RD2),
    .immIn(immout),
    .ALUSrc(ALUSrc),
    .Alu2(ALUin2)
);

// ALU
ALU ALU1 (
    .controlsignal(Control),
    .A1(RD1),
    .A2(ALUin2),
    .Y(ALUout),
    .zero(zero)
);

// Data Memory
DataMemory DM1 (
    .clk(clk),
    .MemWrite(Memwrite),
    .MemRead(Memread),
    .address(ALUout),
    .WriteData(RD2),
    .ReadData(memdata)
);
assign led = ALUout[7:0];
// Write-back multiplexer
datamux WM1 (
    .regdata(ALUout),
    .memdata(memdata),
    .Memtoreg(MemtoReg),
    .Dataout(WD)
);

endmodule
