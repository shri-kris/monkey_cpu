SRC := ../src
SIM := ../sim

regfile:
	iverilog -g2012 -o regfile.out $(SRC)/regfile.v $(SIM)/regfile.tb.v
	vvp regfile.out

clean:
	rm -f *.out *.vcd