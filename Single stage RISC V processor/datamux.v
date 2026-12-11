

module datamux #(parameter WIDTH=32)(input [WIDTH-1:0]regdata,memdata,input Memtoreg,
output [WIDTH-1:0]Dataout

    );
    assign Dataout = Memtoreg ? memdata:regdata;
endmodule
