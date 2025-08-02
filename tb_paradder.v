module tb_paradder;
reg [3:0]a;
reg [3:0]b;
reg cin;
wire [3:0]sum;
wire carry;
parallel_adder_4 uut (.a(a),.b(b),.cin(cin),.sum(sum),.carry(carry));
initial begin
    $dumpfile("paradder.vcd");
    $dumpvars(0,tb_paradder);
    #10;
        a = 4'b0010; b = 4'b0100; cin = 0; #10;
        a = 4'b0000; b = 4'b0000; cin = 1; #10;
        a = 4'b1111; b = 4'b0001; cin = 0; #10; 
        a = 4'b1001; b = 4'b1001; cin = 1; #10; 
  $finish;
end
initial begin
  $monitor("Time=%0t | a=%b b=%b cin=%b => sum=%b carry=%b", 
            $time, a, b, cin, sum, carry);
end

endmodule