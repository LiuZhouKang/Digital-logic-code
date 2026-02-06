
module E54();


logic CLK,Reset;
logic [31:0] Read_num,Errors;

logic [6:0] D,tmp2,tmp3;
logic [6:0] Y,Y_e;
logic Reset1,tmp1;

logic [14:0] testvectors[10000:0];
DFF_54 #(.width(7)) tb_54(.D(D),.Reset(Reset1),.CLK(CLK),.Q(Y));

always begin
    CLK=1;#2;CLK=0;#2;
    end


initial begin
    $readmemb("D:\\Xilinx\\Workspace\\data\\data_54.txt", testvectors);
    Read_num=0;Reset=1;Errors=0;
    #27;Reset=0;
    end

always @(posedge CLK) 
    begin
    #1;{tmp1,tmp2,Y_e}=testvectors[Read_num];
    end
    
always @(negedge CLK)
    begin
    if(~Reset)  begin
        if(Y_e!==Y)begin
            $display("Error: A = %b",D);
            $display("outputs = %b,Y_e = %b",Y,Y_e);
            Errors <= Errors + 1;
        end
        Read_num <= Read_num + 1;//此处位置不会更新
        if(testvectors[Read_num][0]===1'bx)begin
            $display("test_total = %d ,erroes_total = %d ",Read_num,Errors);
            $finish;
        end
        end
    if (Read_num===0)
        {Reset1,D,tmp3}=testvectors[Read_num];     
    else    {Reset1,D,tmp3}=testvectors[Read_num+1];     
    end        

endmodule
