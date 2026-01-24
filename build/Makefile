SRC := ../src
SIM := ../sim

regfile:
	iverilog -g2012 -o regfile.out $(SRC)/regfile.v $(SIM)/regfile.tb.v
	vvp regfile.out

alu:
	iverilog -g2012 -o alu.out $(SRC)/alu.v $(SIM)/alu.tb.v
	vvp alu.out


clean:
	rm -f *.out *.vcd