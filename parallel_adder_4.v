module parallel_adder_4 (input [3:0] a,
input [3:0]b,
input cin,
output [3:0]sum ,
output carry);
wire c1;
wire c2;
wire c3;
    adder h1(a[0],b[0],cin,sum[0],c1);
    adder h2(a[1],b[1],c1,sum[1],c2);
    adder h3(a[2],b[2],c2,sum[2],c3);
    adder h4(a[3],b[3],c3,sum[3],carry);
endmodule
module adder (input a,b,c,output sum,carry);
    assign sum=a^b^c;
    assign carry=a&b|a&c|b&c;
endmodule