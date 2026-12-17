module traffic_light(
  input clk,rst,
  output reg [2:0] road1,
  output reg [2:0] road2  
);
  
  reg [1:0]state;
  reg [3:0]count;
  
  parameter s0=2'b00;
  parameter s1=2'b01;
  parameter s2=2'b10;
  parameter s3=2'b11;

  
  always @(posedge clk)
    begin
      if(rst) begin
        
        state<=s0;
      count<=0;
      end
      else if(count==4)
  begin
    count<=0;
    case(state)
      s0:state<=s1;
      s1:state<=s2;
      s2:state<=s3;
       s3:state<=s0;
    default:state<=s0;
      endcase
      end
    else
      begin
        count<=count+1;
      end
    end
        always @(*)
    begin
      
      if(state==s0)
        road1=3'b001;
      else if(state==s1)
        road1=3'b010;
      else
        road1 = 3'b100;
      
      
        if(state==s2)
        road2=3'b100;
        else if(state==s3)
          road2=3'b010;
        else
        road2= 3'b100;

      
    end
      
      
endmodule
  
  
