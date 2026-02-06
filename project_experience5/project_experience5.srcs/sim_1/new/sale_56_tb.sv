
module E56();


logic CLK,Reset;
logic [31:0] Read_num,Errors;


logic [1:0] A,m,m_e,tmp1,tmp2;
logic [3:0] testvectors[10000:0];
sale_56 sale_56_tb(.A(A),.m(m),.CLK(CLK),.Reset(Reset));

always begin
    CLK=1;#5;CLK=0;#5;
    end

initial begin
    $readmemb("D:\\Xilinx\\Workspace\\data\\data_56.txt", testvectors);
    Read_num=0;Reset=1;Errors=0;
    #27;Reset=0;
    end

always @(posedge CLK) 
    begin
    #1;{tmp1,m_e}<=testvectors[Read_num];
    end
    
always @(negedge CLK)
    begin
   
    if(~Reset)  begin
        if(m_e!==m)begin
            $display("Error: A = %b ",A);
            $display("outputs = %b,m_e = %b",m,m_e);
            Errors <= Errors + 1;
        end
        Read_num <= Read_num + 1;
        if(testvectors[Read_num][0]===1'bx)begin
            $display("test_total = %d ,erroes_total = %d ",Read_num,Errors);
            $finish;
        end
        end        
    #1;{A,tmp2}<=testvectors[Read_num];
    end        

endmodule
