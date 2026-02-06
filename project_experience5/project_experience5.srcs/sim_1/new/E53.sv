
module E53();


logic CLK,Reset;
logic [31:0] Read_num,Errors;

logic [1:0] A;
logic [3:0] Y,Y_e;

logic [5:0] testvectors[10000:0];
yimaqi_53 tb_53(.A(A),.Y(Y));

always begin
    CLK=1;#5;CLK=0;#5;
    end


initial begin
    $readmemb("D:\\Xilinx\\Workspace\\data\\data_53.txt", testvectors);
    Read_num=0;Reset=1;Errors=0;
    #27;Reset=0;
    end

always @(posedge CLK) 
    begin
    #1;{A,Y_e}<=testvectors[Read_num];
    end
    
always @(negedge CLK)
    begin
    if(~Reset)  begin
        if(Y_e!==Y)begin
            $display("Error: A = %b",A);
            $display("outputs = %b,Y_e = %b",Y,Y_e);
            Errors <= Errors + 1;
        end
        Read_num <= Read_num + 1;
        if(testvectors[Read_num][0]===1'bx)begin
            $display("test_total = %d ,erroes_total = %d ",Read_num,Errors);
            $finish;
        end
        end        
    end        

endmodule
