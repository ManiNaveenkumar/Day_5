 iverilog -o paradder.out tb_paradder.v parallel_adder_4.v
  vvp paradder.out 
  gtkwave paradder.vcd
