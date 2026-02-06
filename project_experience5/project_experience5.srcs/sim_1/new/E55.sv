
module E55();


logic CLK,Reset;
logic [31:0] Read_num,Errors;


logic [1:0] LA,LB,LA_e,LB_e,tmp1,tmp2;
logic TA,TB,Reset1,tmp3,tmp4,tmp5;

logic [14:0] testvectors[10000:0];
FSM_55  tb_55(.TA(TA),.TB(TB),.Reset(Reset1),.CLK(CLK),.LA(LA),.LB(LB));

always begin
    CLK=1;#2;CLK=0;#2;
    end


initial begin
    $readmemb("D:\\Xilinx\\Workspace\\data\\data_55.txt", testvectors);
    Read_num=0;Reset=1;Errors=0;
    #27;Reset=0;
    end

always @(posedge CLK) 
    begin
    #1;{tmp3,tmp4,tmp5,LA_e,LB_e}=testvectors[Read_num];
    end
    
always @(negedge CLK)
    begin
    if(~Reset)  begin
        if(LA_e!==LA | LB_e!==LB)begin
            $display("num =  %b",Read_num);
            $display("Error: TA = %b,TB = %b",TA,TB);
            $display("LA = %b,LB = %b,LA_e = %b,LB_e = %b",LA,LB,LA_e,LB_e);
            Errors <= Errors + 1;
        end
        Read_num <= Read_num + 1;//此处位置不会更新
        if(testvectors[Read_num][0]===1'bx)begin
            $display("test_total = %d ,erroes_total = %d ",Read_num,Errors);
            $finish;
        end
        end
        
    if (Read_num===0)
        {Reset1,TA,TB,tmp1,tmp2}=testvectors[Read_num];     
    else    {Reset1,TA,TB,tmp1,tmp2}=testvectors[Read_num+1];    
     
    end        

endmodule
