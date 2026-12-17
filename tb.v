module tb_traffic_light;
  reg clk;
  reg rst;
  wire [2:0] road1;
  wire [2:0] road2;

  

  traffic_light uut( .clk(clk), .rst(rst), .road1(road1), .road2(road2));
  
  always #5 clk=~clk;
  
  initial begin
    clk=0;
    rst=1;
    #10;
    
    rst=0;
    #150;
    
    $finish;
    
  end
  initial begin
    $monitor("rst=%b count=%b state=%b road1=%b road2=%b",rst,uut.count,uut.state,road1,road2);
    
  end
endmodule
