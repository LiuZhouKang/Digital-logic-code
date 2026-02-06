
module E52();


logic CLK,Reset,Y,Y_e;
logic [31:0] Read_num,Errors;

logic [3:0] D;
logic [1:0] S;

logic [7:0] testvectors[10000:0];
mux_52 tb_52(.D(D),.S(S),.Y(Y));

always begin
    CLK=1;#5;CLK=0;#5;
    end


initial begin
    $readmemb("D:\\Xilinx\\Workspace\\data\\data_52.txt", testvectors);
    Read_num=0;Reset=1;Errors=0;
    #27;Reset=0;
    end

always @(posedge CLK) 
    begin
    #1;{D,S,Y_e}<=testvectors[Read_num];
    end
    
always @(negedge CLK)
    begin
    if(~Reset)  begin
        if(Y_e!==Y)begin
            $display("Error: D = %b , S = %b",D,S);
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
