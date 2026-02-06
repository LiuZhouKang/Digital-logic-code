// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
// Date        : Wed Dec 11 10:18:16 2024
// Host        : LiuZhouKang running 64-bit major release  (build 9200)
// Command     : write_verilog -mode funcsim -nolib -force -file
//               D:/Xilinx/Workspace/single-cycle-mips/single-cycle-mips.sim/sim_1/synth/func/xsim/testbench_func_synth.v
// Design      : top
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module adder
   (d0,
    Q,
    S);
  output [4:0]d0;
  input [4:0]Q;
  input [0:0]S;

  wire [4:0]Q;
  wire [0:0]S;
  wire [4:0]d0;
  wire y_carry__0_n_3;
  wire y_carry_n_0;
  wire y_carry_n_1;
  wire y_carry_n_2;
  wire y_carry_n_3;
  wire [0:0]NLW_y_carry_O_UNCONNECTED;
  wire [3:1]NLW_y_carry__0_CO_UNCONNECTED;
  wire [3:2]NLW_y_carry__0_O_UNCONNECTED;

  CARRY4 y_carry
       (.CI(1'b0),
        .CO({y_carry_n_0,y_carry_n_1,y_carry_n_2,y_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,Q[0],1'b0}),
        .O({d0[2:0],NLW_y_carry_O_UNCONNECTED[0]}),
        .S({Q[2:1],S,1'b0}));
  CARRY4 y_carry__0
       (.CI(y_carry_n_0),
        .CO({NLW_y_carry__0_CO_UNCONNECTED[3:1],y_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_y_carry__0_O_UNCONNECTED[3:2],d0[4:3]}),
        .S({1'b0,1'b0,Q[4:3]}));
endmodule

(* ORIG_REF_NAME = "adder" *) 
module adder_0
   (y,
    d0,
    S,
    \q_reg[6] );
  output [4:0]y;
  input [3:0]d0;
  input [2:0]S;
  input [1:0]\q_reg[6] ;

  wire [2:0]S;
  wire [3:0]d0;
  wire [1:0]\q_reg[6] ;
  wire [4:0]y;
  wire y_carry__0_n_3;
  wire y_carry_n_0;
  wire y_carry_n_1;
  wire y_carry_n_2;
  wire y_carry_n_3;
  wire [0:0]NLW_y_carry_O_UNCONNECTED;
  wire [3:1]NLW_y_carry__0_CO_UNCONNECTED;
  wire [3:2]NLW_y_carry__0_O_UNCONNECTED;

  CARRY4 y_carry
       (.CI(1'b0),
        .CO({y_carry_n_0,y_carry_n_1,y_carry_n_2,y_carry_n_3}),
        .CYINIT(1'b0),
        .DI({d0[2:0],1'b0}),
        .O({y[2:0],NLW_y_carry_O_UNCONNECTED[0]}),
        .S({S,1'b0}));
  CARRY4 y_carry__0
       (.CI(y_carry_n_0),
        .CO({NLW_y_carry__0_CO_UNCONNECTED[3:1],y_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,d0[3]}),
        .O({NLW_y_carry__0_O_UNCONNECTED[3:2],y[4:3]}),
        .S({1'b0,1'b0,\q_reg[6] }));
endmodule

module alu
   (data1,
    CO,
    srca,
    S,
    RAM_reg_0_63_0_0_i_5,
    rf_reg_r1_0_31_6_11_i_8,
    rf_reg_r1_0_31_12_17_i_8,
    rf_reg_r1_0_31_12_17_i_12,
    rf_reg_r1_0_31_18_23_i_10,
    rf_reg_r1_0_31_24_29_i_8,
    rf_reg_r1_0_31_24_29_i_12,
    DI,
    aluout2_carry__0_0,
    aluout2_carry__1_0,
    aluout2_carry__1_1,
    aluout2_carry__2_0,
    aluout2_carry__2_1,
    rf_reg_r1_0_31_0_5_i_18,
    rf_reg_r1_0_31_0_5_i_18_0);
  output [31:0]data1;
  output [0:0]CO;
  input [30:0]srca;
  input [3:0]S;
  input [3:0]RAM_reg_0_63_0_0_i_5;
  input [3:0]rf_reg_r1_0_31_6_11_i_8;
  input [3:0]rf_reg_r1_0_31_12_17_i_8;
  input [3:0]rf_reg_r1_0_31_12_17_i_12;
  input [3:0]rf_reg_r1_0_31_18_23_i_10;
  input [3:0]rf_reg_r1_0_31_24_29_i_8;
  input [3:0]rf_reg_r1_0_31_24_29_i_12;
  input [3:0]DI;
  input [3:0]aluout2_carry__0_0;
  input [3:0]aluout2_carry__1_0;
  input [3:0]aluout2_carry__1_1;
  input [3:0]aluout2_carry__2_0;
  input [3:0]aluout2_carry__2_1;
  input [3:0]rf_reg_r1_0_31_0_5_i_18;
  input [3:0]rf_reg_r1_0_31_0_5_i_18_0;

  wire [0:0]CO;
  wire [3:0]DI;
  wire [3:0]RAM_reg_0_63_0_0_i_5;
  wire [3:0]S;
  wire \aluout0_inferred__0/i__carry__0_n_0 ;
  wire \aluout0_inferred__0/i__carry__0_n_1 ;
  wire \aluout0_inferred__0/i__carry__0_n_2 ;
  wire \aluout0_inferred__0/i__carry__0_n_3 ;
  wire \aluout0_inferred__0/i__carry__1_n_0 ;
  wire \aluout0_inferred__0/i__carry__1_n_1 ;
  wire \aluout0_inferred__0/i__carry__1_n_2 ;
  wire \aluout0_inferred__0/i__carry__1_n_3 ;
  wire \aluout0_inferred__0/i__carry__2_n_0 ;
  wire \aluout0_inferred__0/i__carry__2_n_1 ;
  wire \aluout0_inferred__0/i__carry__2_n_2 ;
  wire \aluout0_inferred__0/i__carry__2_n_3 ;
  wire \aluout0_inferred__0/i__carry__3_n_0 ;
  wire \aluout0_inferred__0/i__carry__3_n_1 ;
  wire \aluout0_inferred__0/i__carry__3_n_2 ;
  wire \aluout0_inferred__0/i__carry__3_n_3 ;
  wire \aluout0_inferred__0/i__carry__4_n_0 ;
  wire \aluout0_inferred__0/i__carry__4_n_1 ;
  wire \aluout0_inferred__0/i__carry__4_n_2 ;
  wire \aluout0_inferred__0/i__carry__4_n_3 ;
  wire \aluout0_inferred__0/i__carry__5_n_0 ;
  wire \aluout0_inferred__0/i__carry__5_n_1 ;
  wire \aluout0_inferred__0/i__carry__5_n_2 ;
  wire \aluout0_inferred__0/i__carry__5_n_3 ;
  wire \aluout0_inferred__0/i__carry__6_n_1 ;
  wire \aluout0_inferred__0/i__carry__6_n_2 ;
  wire \aluout0_inferred__0/i__carry__6_n_3 ;
  wire \aluout0_inferred__0/i__carry_n_0 ;
  wire \aluout0_inferred__0/i__carry_n_1 ;
  wire \aluout0_inferred__0/i__carry_n_2 ;
  wire \aluout0_inferred__0/i__carry_n_3 ;
  wire [3:0]aluout2_carry__0_0;
  wire aluout2_carry__0_n_0;
  wire aluout2_carry__0_n_1;
  wire aluout2_carry__0_n_2;
  wire aluout2_carry__0_n_3;
  wire [3:0]aluout2_carry__1_0;
  wire [3:0]aluout2_carry__1_1;
  wire aluout2_carry__1_n_0;
  wire aluout2_carry__1_n_1;
  wire aluout2_carry__1_n_2;
  wire aluout2_carry__1_n_3;
  wire [3:0]aluout2_carry__2_0;
  wire [3:0]aluout2_carry__2_1;
  wire aluout2_carry__2_n_1;
  wire aluout2_carry__2_n_2;
  wire aluout2_carry__2_n_3;
  wire aluout2_carry_n_0;
  wire aluout2_carry_n_1;
  wire aluout2_carry_n_2;
  wire aluout2_carry_n_3;
  wire [31:0]data1;
  wire [3:0]rf_reg_r1_0_31_0_5_i_18;
  wire [3:0]rf_reg_r1_0_31_0_5_i_18_0;
  wire [3:0]rf_reg_r1_0_31_12_17_i_12;
  wire [3:0]rf_reg_r1_0_31_12_17_i_8;
  wire [3:0]rf_reg_r1_0_31_18_23_i_10;
  wire [3:0]rf_reg_r1_0_31_24_29_i_12;
  wire [3:0]rf_reg_r1_0_31_24_29_i_8;
  wire [3:0]rf_reg_r1_0_31_6_11_i_8;
  wire [30:0]srca;
  wire [3:3]\NLW_aluout0_inferred__0/i__carry__6_CO_UNCONNECTED ;
  wire [3:0]NLW_aluout2_carry_O_UNCONNECTED;
  wire [3:0]NLW_aluout2_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_aluout2_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_aluout2_carry__2_O_UNCONNECTED;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \aluout0_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\aluout0_inferred__0/i__carry_n_0 ,\aluout0_inferred__0/i__carry_n_1 ,\aluout0_inferred__0/i__carry_n_2 ,\aluout0_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI(srca[3:0]),
        .O(data1[3:0]),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \aluout0_inferred__0/i__carry__0 
       (.CI(\aluout0_inferred__0/i__carry_n_0 ),
        .CO({\aluout0_inferred__0/i__carry__0_n_0 ,\aluout0_inferred__0/i__carry__0_n_1 ,\aluout0_inferred__0/i__carry__0_n_2 ,\aluout0_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(srca[7:4]),
        .O(data1[7:4]),
        .S(RAM_reg_0_63_0_0_i_5));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \aluout0_inferred__0/i__carry__1 
       (.CI(\aluout0_inferred__0/i__carry__0_n_0 ),
        .CO({\aluout0_inferred__0/i__carry__1_n_0 ,\aluout0_inferred__0/i__carry__1_n_1 ,\aluout0_inferred__0/i__carry__1_n_2 ,\aluout0_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(srca[11:8]),
        .O(data1[11:8]),
        .S(rf_reg_r1_0_31_6_11_i_8));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \aluout0_inferred__0/i__carry__2 
       (.CI(\aluout0_inferred__0/i__carry__1_n_0 ),
        .CO({\aluout0_inferred__0/i__carry__2_n_0 ,\aluout0_inferred__0/i__carry__2_n_1 ,\aluout0_inferred__0/i__carry__2_n_2 ,\aluout0_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(srca[15:12]),
        .O(data1[15:12]),
        .S(rf_reg_r1_0_31_12_17_i_8));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \aluout0_inferred__0/i__carry__3 
       (.CI(\aluout0_inferred__0/i__carry__2_n_0 ),
        .CO({\aluout0_inferred__0/i__carry__3_n_0 ,\aluout0_inferred__0/i__carry__3_n_1 ,\aluout0_inferred__0/i__carry__3_n_2 ,\aluout0_inferred__0/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(srca[19:16]),
        .O(data1[19:16]),
        .S(rf_reg_r1_0_31_12_17_i_12));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \aluout0_inferred__0/i__carry__4 
       (.CI(\aluout0_inferred__0/i__carry__3_n_0 ),
        .CO({\aluout0_inferred__0/i__carry__4_n_0 ,\aluout0_inferred__0/i__carry__4_n_1 ,\aluout0_inferred__0/i__carry__4_n_2 ,\aluout0_inferred__0/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI(srca[23:20]),
        .O(data1[23:20]),
        .S(rf_reg_r1_0_31_18_23_i_10));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \aluout0_inferred__0/i__carry__5 
       (.CI(\aluout0_inferred__0/i__carry__4_n_0 ),
        .CO({\aluout0_inferred__0/i__carry__5_n_0 ,\aluout0_inferred__0/i__carry__5_n_1 ,\aluout0_inferred__0/i__carry__5_n_2 ,\aluout0_inferred__0/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI(srca[27:24]),
        .O(data1[27:24]),
        .S(rf_reg_r1_0_31_24_29_i_8));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \aluout0_inferred__0/i__carry__6 
       (.CI(\aluout0_inferred__0/i__carry__5_n_0 ),
        .CO({\NLW_aluout0_inferred__0/i__carry__6_CO_UNCONNECTED [3],\aluout0_inferred__0/i__carry__6_n_1 ,\aluout0_inferred__0/i__carry__6_n_2 ,\aluout0_inferred__0/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,srca[30:28]}),
        .O(data1[31:28]),
        .S(rf_reg_r1_0_31_24_29_i_12));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 aluout2_carry
       (.CI(1'b0),
        .CO({aluout2_carry_n_0,aluout2_carry_n_1,aluout2_carry_n_2,aluout2_carry_n_3}),
        .CYINIT(1'b0),
        .DI(DI),
        .O(NLW_aluout2_carry_O_UNCONNECTED[3:0]),
        .S(aluout2_carry__0_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 aluout2_carry__0
       (.CI(aluout2_carry_n_0),
        .CO({aluout2_carry__0_n_0,aluout2_carry__0_n_1,aluout2_carry__0_n_2,aluout2_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(aluout2_carry__1_0),
        .O(NLW_aluout2_carry__0_O_UNCONNECTED[3:0]),
        .S(aluout2_carry__1_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 aluout2_carry__1
       (.CI(aluout2_carry__0_n_0),
        .CO({aluout2_carry__1_n_0,aluout2_carry__1_n_1,aluout2_carry__1_n_2,aluout2_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(aluout2_carry__2_0),
        .O(NLW_aluout2_carry__1_O_UNCONNECTED[3:0]),
        .S(aluout2_carry__2_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 aluout2_carry__2
       (.CI(aluout2_carry__1_n_0),
        .CO({CO,aluout2_carry__2_n_1,aluout2_carry__2_n_2,aluout2_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(rf_reg_r1_0_31_0_5_i_18),
        .O(NLW_aluout2_carry__2_O_UNCONNECTED[3:0]),
        .S(rf_reg_r1_0_31_0_5_i_18_0));
endmodule

module datapath
   (\q_reg[3] ,
    \q_reg[3]_0 ,
    \q_reg[2] ,
    fail_led0,
    \q_reg[2]_0 ,
    \q_reg[2]_1 ,
    \q_reg[3]_1 ,
    dataadr,
    \q_reg[2]_2 ,
    memwrite,
    wd,
    success_led0,
    clk_IBUF_BUFG,
    rd,
    AR,
    i__carry__0_i_4);
  output \q_reg[3] ;
  output \q_reg[3]_0 ;
  output \q_reg[2] ;
  output fail_led0;
  output \q_reg[2]_0 ;
  output \q_reg[2]_1 ;
  output \q_reg[3]_1 ;
  output [2:0]dataadr;
  output [0:0]\q_reg[2]_2 ;
  output memwrite;
  output [31:0]wd;
  output success_led0;
  input clk_IBUF_BUFG;
  input [30:0]rd;
  input [0:0]AR;
  input [0:0]i__carry__0_i_4;

  wire [0:0]AR;
  wire clk_IBUF_BUFG;
  wire [6:2]d0;
  wire [31:0]data1;
  wire data4;
  wire [2:0]dataadr;
  wire fail_led0;
  wire [0:0]i__carry__0_i_4;
  wire [23:16]instr;
  wire memwrite;
  wire [6:2]pc;
  wire [6:2]\pcbrmux/y ;
  wire pcreg_n_106;
  wire pcreg_n_107;
  wire pcreg_n_108;
  wire pcreg_n_109;
  wire pcreg_n_110;
  wire pcreg_n_111;
  wire pcreg_n_112;
  wire pcreg_n_113;
  wire pcreg_n_114;
  wire pcreg_n_115;
  wire pcreg_n_116;
  wire pcreg_n_117;
  wire pcreg_n_118;
  wire pcreg_n_119;
  wire pcreg_n_120;
  wire pcreg_n_156;
  wire pcreg_n_157;
  wire pcreg_n_158;
  wire pcreg_n_159;
  wire pcreg_n_160;
  wire pcreg_n_161;
  wire pcreg_n_162;
  wire pcreg_n_163;
  wire pcreg_n_164;
  wire pcreg_n_165;
  wire pcreg_n_166;
  wire pcreg_n_167;
  wire pcreg_n_168;
  wire pcreg_n_169;
  wire pcreg_n_170;
  wire pcreg_n_171;
  wire pcreg_n_172;
  wire pcreg_n_173;
  wire pcreg_n_174;
  wire pcreg_n_175;
  wire pcreg_n_176;
  wire pcreg_n_177;
  wire pcreg_n_178;
  wire pcreg_n_179;
  wire pcreg_n_180;
  wire pcreg_n_181;
  wire pcreg_n_182;
  wire pcreg_n_183;
  wire pcreg_n_184;
  wire pcreg_n_185;
  wire pcreg_n_186;
  wire pcreg_n_187;
  wire pcreg_n_188;
  wire pcreg_n_189;
  wire pcreg_n_190;
  wire pcreg_n_191;
  wire pcreg_n_192;
  wire pcreg_n_193;
  wire pcreg_n_194;
  wire pcreg_n_55;
  wire pcreg_n_56;
  wire pcreg_n_57;
  wire pcreg_n_58;
  wire pcreg_n_60;
  wire pcreg_n_61;
  wire pcreg_n_62;
  wire pcreg_n_63;
  wire pcreg_n_64;
  wire pcreg_n_65;
  wire pcreg_n_66;
  wire pcreg_n_67;
  wire pcreg_n_68;
  wire pcreg_n_69;
  wire pcreg_n_70;
  wire pcreg_n_71;
  wire \q_reg[2] ;
  wire \q_reg[2]_0 ;
  wire \q_reg[2]_1 ;
  wire [0:0]\q_reg[2]_2 ;
  wire \q_reg[3] ;
  wire \q_reg[3]_0 ;
  wire \q_reg[3]_1 ;
  wire [30:0]rd;
  wire [31:0]rd10;
  wire rd11;
  wire [31:0]rd20;
  wire rd21;
  wire regwrite;
  wire rf_n_64;
  wire rf_n_65;
  wire rf_n_66;
  wire rf_n_67;
  wire rf_n_68;
  wire [30:0]srca;
  wire [31:30]srcb__0;
  wire success_led0;
  wire [2:0]wa3;
  wire [31:0]wd;
  wire [31:0]wd3;

  alu alu
       (.CO(data4),
        .DI({pcreg_n_60,pcreg_n_61,pcreg_n_62,pcreg_n_63}),
        .RAM_reg_0_63_0_0_i_5({pcreg_n_169,pcreg_n_170,pcreg_n_171,pcreg_n_172}),
        .S({pcreg_n_165,pcreg_n_166,pcreg_n_167,pcreg_n_168}),
        .aluout2_carry__0_0({pcreg_n_55,pcreg_n_56,pcreg_n_57,pcreg_n_58}),
        .aluout2_carry__1_0({pcreg_n_68,pcreg_n_69,pcreg_n_70,pcreg_n_71}),
        .aluout2_carry__1_1({pcreg_n_64,pcreg_n_65,pcreg_n_66,pcreg_n_67}),
        .aluout2_carry__2_0({pcreg_n_106,pcreg_n_107,pcreg_n_108,pcreg_n_109}),
        .aluout2_carry__2_1({pcreg_n_110,pcreg_n_111,pcreg_n_112,pcreg_n_113}),
        .data1(data1),
        .rf_reg_r1_0_31_0_5_i_18({rf_n_64,pcreg_n_114,pcreg_n_115,pcreg_n_116}),
        .rf_reg_r1_0_31_0_5_i_18_0({pcreg_n_117,pcreg_n_118,pcreg_n_119,pcreg_n_120}),
        .rf_reg_r1_0_31_12_17_i_12({pcreg_n_181,pcreg_n_182,pcreg_n_183,pcreg_n_184}),
        .rf_reg_r1_0_31_12_17_i_8({pcreg_n_177,pcreg_n_178,pcreg_n_179,pcreg_n_180}),
        .rf_reg_r1_0_31_18_23_i_10({pcreg_n_185,pcreg_n_186,pcreg_n_187,pcreg_n_188}),
        .rf_reg_r1_0_31_24_29_i_12({pcreg_n_158,pcreg_n_159,pcreg_n_160,pcreg_n_161}),
        .rf_reg_r1_0_31_24_29_i_8({pcreg_n_189,pcreg_n_190,pcreg_n_191,pcreg_n_192}),
        .rf_reg_r1_0_31_6_11_i_8({pcreg_n_173,pcreg_n_174,pcreg_n_175,pcreg_n_176}),
        .srca(srca));
  adder pcadd1
       (.Q(pc),
        .S(pcreg_n_194),
        .d0(d0));
  adder_0 pcadd2
       (.S({pcreg_n_162,pcreg_n_163,pcreg_n_164}),
        .d0(d0[5:2]),
        .\q_reg[6] ({pcreg_n_156,pcreg_n_157}),
        .y(\pcbrmux/y ));
  flopr pcreg
       (.ADDRC(pcreg_n_193),
        .AR(AR),
        .CO(data4),
        .DI({pcreg_n_60,pcreg_n_61,pcreg_n_62,pcreg_n_63}),
        .Q(pc),
        .S({pcreg_n_162,pcreg_n_163,pcreg_n_164}),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .d0(d0),
        .data1(data1),
        .dataadr(dataadr),
        .fail_led0(fail_led0),
        .fail_led_i_3_0(rf_n_68),
        .memwrite(memwrite),
        .\q_reg[2]_0 (\q_reg[2] ),
        .\q_reg[2]_1 (\q_reg[2]_0 ),
        .\q_reg[2]_2 (\q_reg[2]_1 ),
        .\q_reg[2]_3 (\q_reg[2]_2 ),
        .\q_reg[2]_4 (pcreg_n_194),
        .\q_reg[3]_0 (\q_reg[3] ),
        .\q_reg[3]_1 (\q_reg[3]_0 ),
        .\q_reg[3]_2 (\q_reg[3]_1 ),
        .\q_reg[3]_3 (srcb__0),
        .\q_reg[3]_4 ({pcreg_n_55,pcreg_n_56,pcreg_n_57,pcreg_n_58}),
        .\q_reg[3]_5 ({pcreg_n_64,pcreg_n_65,pcreg_n_66,pcreg_n_67}),
        .\q_reg[3]_6 ({pcreg_n_68,pcreg_n_69,pcreg_n_70,pcreg_n_71}),
        .\q_reg[3]_7 ({pcreg_n_106,pcreg_n_107,pcreg_n_108,pcreg_n_109}),
        .\q_reg[3]_8 ({pcreg_n_114,pcreg_n_115,pcreg_n_116}),
        .\q_reg[3]_9 ({pcreg_n_165,pcreg_n_166,pcreg_n_167,pcreg_n_168}),
        .\q_reg[4]_0 ({pcreg_n_156,pcreg_n_157}),
        .\q_reg[5]_0 ({instr[23:21],instr[18],instr[16]}),
        .\q_reg[5]_1 ({pcreg_n_110,pcreg_n_111,pcreg_n_112,pcreg_n_113}),
        .\q_reg[5]_2 ({pcreg_n_117,pcreg_n_118,pcreg_n_119,pcreg_n_120}),
        .\q_reg[6]_0 ({pcreg_n_158,pcreg_n_159,pcreg_n_160,pcreg_n_161}),
        .\q_reg[6]_1 ({pcreg_n_169,pcreg_n_170,pcreg_n_171,pcreg_n_172}),
        .\q_reg[6]_2 ({pcreg_n_173,pcreg_n_174,pcreg_n_175,pcreg_n_176}),
        .\q_reg[6]_3 ({pcreg_n_177,pcreg_n_178,pcreg_n_179,pcreg_n_180}),
        .\q_reg[6]_4 ({pcreg_n_181,pcreg_n_182,pcreg_n_183,pcreg_n_184}),
        .\q_reg[6]_5 ({pcreg_n_185,pcreg_n_186,pcreg_n_187,pcreg_n_188}),
        .\q_reg[6]_6 ({pcreg_n_189,pcreg_n_190,pcreg_n_191,pcreg_n_192}),
        .rd(rd),
        .rd10(rd10),
        .rd11(rd11),
        .rd20(rd20),
        .rd21(rd21),
        .regwrite(regwrite),
        .srca(srca),
        .success_led0(success_led0),
        .success_led_i_13_0(rf_n_66),
        .success_led_i_13_1(rf_n_67),
        .success_led_i_13_2(rf_n_65),
        .wa3(wa3),
        .wd(wd),
        .wd3({wd3[31:2],wd3[0]}),
        .y(\pcbrmux/y ));
  regfile rf
       (.ADDRC(pcreg_n_193),
        .aluout2_carry__2(srcb__0),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .i__carry__0_i_4(i__carry__0_i_4),
        .i__carry__6_i_4({instr[23:21],instr[18],instr[16]}),
        .\q_reg[3] (rf_n_64),
        .\q_reg[6] (rf_n_65),
        .\q_reg[6]_0 (rf_n_66),
        .\q_reg[6]_1 (rf_n_67),
        .rd10(rd10),
        .rd11(rd11),
        .rd20(rd20),
        .rd21(rd21),
        .regwrite(regwrite),
        .success_led_i_20_0(rf_n_68),
        .wa3(wa3),
        .wd3({wd3[31:2],wd3[0]}));
endmodule

module dmem
   (wd3,
    rd,
    rf_reg_r1_0_31_0_5,
    dataadr__0,
    clk_IBUF_BUFG,
    wd,
    memwrite,
    dataadr);
  output [0:0]wd3;
  output [30:0]rd;
  input rf_reg_r1_0_31_0_5;
  input [0:0]dataadr__0;
  input clk_IBUF_BUFG;
  input [31:0]wd;
  input memwrite;
  input [5:0]dataadr;

  wire RAM_reg_0_63_1_1_n_0;
  wire clk_IBUF_BUFG;
  wire [5:0]dataadr;
  wire [0:0]dataadr__0;
  wire memwrite;
  wire [30:0]rd;
  wire rf_reg_r1_0_31_0_5;
  wire [31:0]wd;
  wire [0:0]wd3;

  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_0_0
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[0]),
        .O(rd[0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_10_10
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[10]),
        .O(rd[9]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "11" *) 
  (* ram_slice_end = "11" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_11_11
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[11]),
        .O(rd[10]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "12" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_12_12
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[12]),
        .O(rd[11]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "13" *) 
  (* ram_slice_end = "13" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_13_13
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[13]),
        .O(rd[12]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "14" *) 
  (* ram_slice_end = "14" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_14_14
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[14]),
        .O(rd[13]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "15" *) 
  (* ram_slice_end = "15" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_15_15
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[15]),
        .O(rd[14]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "16" *) 
  (* ram_slice_end = "16" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_16_16
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[16]),
        .O(rd[15]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "17" *) 
  (* ram_slice_end = "17" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_17_17
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[17]),
        .O(rd[16]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "18" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_18_18
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[18]),
        .O(rd[17]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "19" *) 
  (* ram_slice_end = "19" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_19_19
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[19]),
        .O(rd[18]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_1_1
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[1]),
        .O(RAM_reg_0_63_1_1_n_0),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "20" *) 
  (* ram_slice_end = "20" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_20_20
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[20]),
        .O(rd[19]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "21" *) 
  (* ram_slice_end = "21" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_21_21
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[21]),
        .O(rd[20]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "22" *) 
  (* ram_slice_end = "22" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_22_22
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[22]),
        .O(rd[21]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "23" *) 
  (* ram_slice_end = "23" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_23_23
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[23]),
        .O(rd[22]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "24" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_24_24
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[24]),
        .O(rd[23]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "25" *) 
  (* ram_slice_end = "25" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_25_25
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[25]),
        .O(rd[24]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "26" *) 
  (* ram_slice_end = "26" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_26_26
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[26]),
        .O(rd[25]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "27" *) 
  (* ram_slice_end = "27" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_27_27
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[27]),
        .O(rd[26]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "28" *) 
  (* ram_slice_end = "28" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_28_28
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[28]),
        .O(rd[27]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "29" *) 
  (* ram_slice_end = "29" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_29_29
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[29]),
        .O(rd[28]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_2_2
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[2]),
        .O(rd[1]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "30" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_30_30
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[30]),
        .O(rd[29]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "31" *) 
  (* ram_slice_end = "31" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_31_31
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[31]),
        .O(rd[30]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_3_3
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[3]),
        .O(rd[2]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_4_4
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[4]),
        .O(rd[3]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_5_5
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[5]),
        .O(rd[4]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_6_6
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[6]),
        .O(rd[5]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_7_7
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[7]),
        .O(rd[6]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_8_8
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[8]),
        .O(rd[7]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dmem/RAM_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM64X1S #(
    .INIT(64'h0000000000000000)) 
    RAM_reg_0_63_9_9
       (.A0(dataadr[0]),
        .A1(dataadr[1]),
        .A2(dataadr[2]),
        .A3(dataadr[3]),
        .A4(dataadr[4]),
        .A5(dataadr[5]),
        .D(wd[9]),
        .O(rd[8]),
        .WCLK(clk_IBUF_BUFG),
        .WE(memwrite));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_0_5_i_2
       (.I0(RAM_reg_0_63_1_1_n_0),
        .I1(rf_reg_r1_0_31_0_5),
        .I2(dataadr__0),
        .O(wd3));
endmodule

module flopr
   (wd3,
    \q_reg[3]_0 ,
    \q_reg[3]_1 ,
    \q_reg[2]_0 ,
    fail_led0,
    \q_reg[2]_1 ,
    \q_reg[2]_2 ,
    \q_reg[3]_2 ,
    \q_reg[3]_3 ,
    rd21,
    \q_reg[5]_0 ,
    dataadr,
    \q_reg[2]_3 ,
    Q,
    \q_reg[3]_4 ,
    rd11,
    DI,
    \q_reg[3]_5 ,
    \q_reg[3]_6 ,
    wa3,
    srca,
    \q_reg[3]_7 ,
    \q_reg[5]_1 ,
    \q_reg[3]_8 ,
    \q_reg[5]_2 ,
    regwrite,
    memwrite,
    wd,
    success_led0,
    \q_reg[4]_0 ,
    \q_reg[6]_0 ,
    S,
    \q_reg[3]_9 ,
    \q_reg[6]_1 ,
    \q_reg[6]_2 ,
    \q_reg[6]_3 ,
    \q_reg[6]_4 ,
    \q_reg[6]_5 ,
    \q_reg[6]_6 ,
    ADDRC,
    \q_reg[2]_4 ,
    rd,
    data1,
    rd10,
    fail_led_i_3_0,
    CO,
    rd20,
    y,
    success_led_i_13_0,
    success_led_i_13_1,
    success_led_i_13_2,
    d0,
    clk_IBUF_BUFG,
    AR);
  output [30:0]wd3;
  output \q_reg[3]_0 ;
  output \q_reg[3]_1 ;
  output \q_reg[2]_0 ;
  output fail_led0;
  output \q_reg[2]_1 ;
  output \q_reg[2]_2 ;
  output \q_reg[3]_2 ;
  output [1:0]\q_reg[3]_3 ;
  output rd21;
  output [4:0]\q_reg[5]_0 ;
  output [2:0]dataadr;
  output [0:0]\q_reg[2]_3 ;
  output [4:0]Q;
  output [3:0]\q_reg[3]_4 ;
  output rd11;
  output [3:0]DI;
  output [3:0]\q_reg[3]_5 ;
  output [3:0]\q_reg[3]_6 ;
  output [2:0]wa3;
  output [30:0]srca;
  output [3:0]\q_reg[3]_7 ;
  output [3:0]\q_reg[5]_1 ;
  output [2:0]\q_reg[3]_8 ;
  output [3:0]\q_reg[5]_2 ;
  output regwrite;
  output memwrite;
  output [31:0]wd;
  output success_led0;
  output [1:0]\q_reg[4]_0 ;
  output [3:0]\q_reg[6]_0 ;
  output [2:0]S;
  output [3:0]\q_reg[3]_9 ;
  output [3:0]\q_reg[6]_1 ;
  output [3:0]\q_reg[6]_2 ;
  output [3:0]\q_reg[6]_3 ;
  output [3:0]\q_reg[6]_4 ;
  output [3:0]\q_reg[6]_5 ;
  output [3:0]\q_reg[6]_6 ;
  output [0:0]ADDRC;
  output [0:0]\q_reg[2]_4 ;
  input [30:0]rd;
  input [31:0]data1;
  input [31:0]rd10;
  input fail_led_i_3_0;
  input [0:0]CO;
  input [31:0]rd20;
  input [4:0]y;
  input success_led_i_13_0;
  input success_led_i_13_1;
  input success_led_i_13_2;
  input [4:0]d0;
  input clk_IBUF_BUFG;
  input [0:0]AR;

  wire [0:0]ADDRC;
  wire [0:0]AR;
  wire [0:0]CO;
  wire [3:0]DI;
  wire [4:0]Q;
  wire RAM_reg_0_63_0_0_i_10_n_0;
  wire RAM_reg_0_63_0_0_i_11_n_0;
  wire RAM_reg_0_63_0_0_i_11_n_1;
  wire RAM_reg_0_63_0_0_i_11_n_2;
  wire RAM_reg_0_63_0_0_i_11_n_3;
  wire RAM_reg_0_63_0_0_i_12_n_0;
  wire RAM_reg_0_63_0_0_i_13_n_0;
  wire RAM_reg_0_63_0_0_i_14_n_0;
  wire RAM_reg_0_63_0_0_i_15_n_0;
  wire RAM_reg_0_63_0_0_i_15_n_1;
  wire RAM_reg_0_63_0_0_i_15_n_2;
  wire RAM_reg_0_63_0_0_i_15_n_3;
  wire RAM_reg_0_63_0_0_i_16_n_0;
  wire RAM_reg_0_63_0_0_i_17_n_0;
  wire RAM_reg_0_63_0_0_i_18_n_0;
  wire RAM_reg_0_63_0_0_i_19_n_0;
  wire RAM_reg_0_63_0_0_i_20_n_0;
  wire RAM_reg_0_63_0_0_i_21_n_0;
  wire RAM_reg_0_63_0_0_i_22_n_0;
  wire RAM_reg_0_63_0_0_i_23_n_0;
  wire RAM_reg_0_63_0_0_i_24_n_0;
  wire RAM_reg_0_63_0_0_i_25_n_0;
  wire RAM_reg_0_63_0_0_i_26_n_0;
  wire RAM_reg_0_63_0_0_i_27_n_0;
  wire RAM_reg_0_63_0_0_i_28_n_0;
  wire RAM_reg_0_63_0_0_i_9_n_0;
  wire [2:0]S;
  wire aluout2_carry__0_i_14_n_0;
  wire aluout2_carry__0_i_15_n_0;
  wire aluout2_carry__1_i_17_n_0;
  wire aluout2_carry__1_i_18_n_0;
  wire aluout2_carry__1_i_19_n_0;
  wire aluout2_carry__1_i_20_n_0;
  wire aluout2_carry__2_i_17_n_0;
  wire aluout2_carry__2_i_18_n_0;
  wire aluout2_carry__2_i_19_n_0;
  wire aluout2_carry__2_i_20_n_0;
  wire alusrc;
  wire clk_IBUF_BUFG;
  wire [4:0]d0;
  wire [31:0]data0;
  wire [31:0]data1;
  wire [2:0]dataadr;
  wire [31:0]dataadr__0;
  wire fail_led0;
  wire fail_led_i_10_n_0;
  wire fail_led_i_3_0;
  wire fail_led_i_3_n_0;
  wire fail_led_i_4_n_0;
  wire fail_led_i_5_n_0;
  wire fail_led_i_6_n_0;
  wire fail_led_i_7_n_0;
  wire fail_led_i_8_n_0;
  wire fail_led_i_9_n_0;
  wire i__carry__0_i_9_n_0;
  wire i__carry__3_i_9_n_0;
  wire [28:0]instr;
  wire memwrite;
  wire \q[2]_i_1_n_0 ;
  wire \q[3]_i_1_n_0 ;
  wire \q[4]_i_1_n_0 ;
  wire \q[5]_i_1_n_0 ;
  wire \q[6]_i_1_n_0 ;
  wire \q_reg[2]_0 ;
  wire \q_reg[2]_1 ;
  wire \q_reg[2]_2 ;
  wire [0:0]\q_reg[2]_3 ;
  wire [0:0]\q_reg[2]_4 ;
  wire \q_reg[3]_0 ;
  wire \q_reg[3]_1 ;
  wire \q_reg[3]_2 ;
  wire [1:0]\q_reg[3]_3 ;
  wire [3:0]\q_reg[3]_4 ;
  wire [3:0]\q_reg[3]_5 ;
  wire [3:0]\q_reg[3]_6 ;
  wire [3:0]\q_reg[3]_7 ;
  wire [2:0]\q_reg[3]_8 ;
  wire [3:0]\q_reg[3]_9 ;
  wire [1:0]\q_reg[4]_0 ;
  wire [4:0]\q_reg[5]_0 ;
  wire [3:0]\q_reg[5]_1 ;
  wire [3:0]\q_reg[5]_2 ;
  wire [3:0]\q_reg[6]_0 ;
  wire [3:0]\q_reg[6]_1 ;
  wire [3:0]\q_reg[6]_2 ;
  wire [3:0]\q_reg[6]_3 ;
  wire [3:0]\q_reg[6]_4 ;
  wire [3:0]\q_reg[6]_5 ;
  wire [3:0]\q_reg[6]_6 ;
  wire [30:0]rd;
  wire [31:0]rd10;
  wire rd11;
  wire [31:0]rd20;
  wire rd21;
  wire regwrite;
  wire rf_reg_r1_0_31_0_5_i_17_n_0;
  wire rf_reg_r1_0_31_0_5_i_18_n_0;
  wire rf_reg_r1_0_31_0_5_i_19_n_0;
  wire rf_reg_r1_0_31_0_5_i_20_n_0;
  wire rf_reg_r1_0_31_0_5_i_21_n_0;
  wire rf_reg_r1_0_31_12_17_i_13_n_0;
  wire rf_reg_r1_0_31_12_17_i_14_n_0;
  wire rf_reg_r1_0_31_12_17_i_14_n_1;
  wire rf_reg_r1_0_31_12_17_i_14_n_2;
  wire rf_reg_r1_0_31_12_17_i_14_n_3;
  wire rf_reg_r1_0_31_12_17_i_15_n_0;
  wire rf_reg_r1_0_31_12_17_i_16_n_0;
  wire rf_reg_r1_0_31_12_17_i_17_n_0;
  wire rf_reg_r1_0_31_12_17_i_18_n_0;
  wire rf_reg_r1_0_31_12_17_i_19_n_0;
  wire rf_reg_r1_0_31_12_17_i_19_n_1;
  wire rf_reg_r1_0_31_12_17_i_19_n_2;
  wire rf_reg_r1_0_31_12_17_i_19_n_3;
  wire rf_reg_r1_0_31_12_17_i_20_n_0;
  wire rf_reg_r1_0_31_12_17_i_21_n_0;
  wire rf_reg_r1_0_31_12_17_i_22_n_0;
  wire rf_reg_r1_0_31_12_17_i_23_n_0;
  wire rf_reg_r1_0_31_12_17_i_24_n_0;
  wire rf_reg_r1_0_31_12_17_i_25_n_0;
  wire rf_reg_r1_0_31_12_17_i_26_n_0;
  wire rf_reg_r1_0_31_12_17_i_27_n_0;
  wire rf_reg_r1_0_31_12_17_i_28_n_0;
  wire rf_reg_r1_0_31_18_23_i_13_n_0;
  wire rf_reg_r1_0_31_18_23_i_14_n_0;
  wire rf_reg_r1_0_31_18_23_i_15_n_0;
  wire rf_reg_r1_0_31_18_23_i_16_n_0;
  wire rf_reg_r1_0_31_18_23_i_16_n_1;
  wire rf_reg_r1_0_31_18_23_i_16_n_2;
  wire rf_reg_r1_0_31_18_23_i_16_n_3;
  wire rf_reg_r1_0_31_18_23_i_17_n_0;
  wire rf_reg_r1_0_31_18_23_i_18_n_0;
  wire rf_reg_r1_0_31_18_23_i_19_n_0;
  wire rf_reg_r1_0_31_18_23_i_20_n_0;
  wire rf_reg_r1_0_31_18_23_i_21_n_0;
  wire rf_reg_r1_0_31_18_23_i_22_n_0;
  wire rf_reg_r1_0_31_18_23_i_23_n_0;
  wire rf_reg_r1_0_31_24_29_i_13_n_0;
  wire rf_reg_r1_0_31_24_29_i_14_n_0;
  wire rf_reg_r1_0_31_24_29_i_14_n_1;
  wire rf_reg_r1_0_31_24_29_i_14_n_2;
  wire rf_reg_r1_0_31_24_29_i_14_n_3;
  wire rf_reg_r1_0_31_24_29_i_15_n_0;
  wire rf_reg_r1_0_31_24_29_i_16_n_0;
  wire rf_reg_r1_0_31_24_29_i_17_n_0;
  wire rf_reg_r1_0_31_24_29_i_18_n_0;
  wire rf_reg_r1_0_31_24_29_i_19_n_1;
  wire rf_reg_r1_0_31_24_29_i_19_n_2;
  wire rf_reg_r1_0_31_24_29_i_19_n_3;
  wire rf_reg_r1_0_31_24_29_i_20_n_0;
  wire rf_reg_r1_0_31_24_29_i_21_n_0;
  wire rf_reg_r1_0_31_24_29_i_22_n_0;
  wire rf_reg_r1_0_31_24_29_i_23_n_0;
  wire rf_reg_r1_0_31_24_29_i_24_n_0;
  wire rf_reg_r1_0_31_24_29_i_25_n_0;
  wire rf_reg_r1_0_31_24_29_i_26_n_0;
  wire rf_reg_r1_0_31_24_29_i_27_n_0;
  wire rf_reg_r1_0_31_24_29_i_28_n_0;
  wire rf_reg_r1_0_31_30_31__0_i_3_n_0;
  wire rf_reg_r1_0_31_30_31_i_3_n_0;
  wire rf_reg_r1_0_31_6_11_i_11_n_0;
  wire rf_reg_r1_0_31_6_11_i_12_n_0;
  wire rf_reg_r1_0_31_6_11_i_12_n_1;
  wire rf_reg_r1_0_31_6_11_i_12_n_2;
  wire rf_reg_r1_0_31_6_11_i_12_n_3;
  wire rf_reg_r1_0_31_6_11_i_13_n_0;
  wire rf_reg_r1_0_31_6_11_i_14_n_0;
  wire rf_reg_r1_0_31_6_11_i_15_n_0;
  wire rf_reg_r1_0_31_6_11_i_16_n_0;
  wire rf_reg_r1_0_31_6_11_i_17_n_0;
  wire rf_reg_r1_0_31_6_11_i_18_n_0;
  wire rf_reg_r1_0_31_6_11_i_19_n_0;
  wire [30:0]srca;
  wire [6:0]srcb;
  wire [28:8]srcb__0;
  wire [29:7]srcb__1;
  wire success_led0;
  wire success_led_i_10_n_0;
  wire success_led_i_11_n_0;
  wire success_led_i_12_n_0;
  wire success_led_i_13_0;
  wire success_led_i_13_1;
  wire success_led_i_13_2;
  wire success_led_i_13_n_0;
  wire success_led_i_14_n_0;
  wire success_led_i_3_n_0;
  wire success_led_i_4_n_0;
  wire success_led_i_5_n_0;
  wire success_led_i_6_n_0;
  wire success_led_i_7_n_0;
  wire success_led_i_8_n_0;
  wire success_led_i_9_n_0;
  wire [2:0]wa3;
  wire [31:0]wd;
  wire [30:0]wd3;
  wire [4:0]y;
  wire y_carry_i_5_n_0;
  wire [3:3]NLW_rf_reg_r1_0_31_24_29_i_19_CO_UNCONNECTED;

  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_0_0_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[0]),
        .O(wd[0]));
  LUT5 #(
    .INIT(32'h3E0E2E1F)) 
    RAM_reg_0_63_0_0_i_10
       (.I0(Q[0]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(RAM_reg_0_63_0_0_i_10_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 RAM_reg_0_63_0_0_i_11
       (.CI(1'b0),
        .CO({RAM_reg_0_63_0_0_i_11_n_0,RAM_reg_0_63_0_0_i_11_n_1,RAM_reg_0_63_0_0_i_11_n_2,RAM_reg_0_63_0_0_i_11_n_3}),
        .CYINIT(1'b0),
        .DI(srcb[3:0]),
        .O(data0[3:0]),
        .S({RAM_reg_0_63_0_0_i_21_n_0,RAM_reg_0_63_0_0_i_22_n_0,RAM_reg_0_63_0_0_i_23_n_0,RAM_reg_0_63_0_0_i_24_n_0}));
  LUT5 #(
    .INIT(32'hC1D0C1C0)) 
    RAM_reg_0_63_0_0_i_12
       (.I0(Q[0]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(RAM_reg_0_63_0_0_i_12_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    RAM_reg_0_63_0_0_i_13
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb[3]),
        .I4(rd10[3]),
        .O(RAM_reg_0_63_0_0_i_13_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    RAM_reg_0_63_0_0_i_14
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb[4]),
        .I4(rd10[4]),
        .O(RAM_reg_0_63_0_0_i_14_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 RAM_reg_0_63_0_0_i_15
       (.CI(RAM_reg_0_63_0_0_i_11_n_0),
        .CO({RAM_reg_0_63_0_0_i_15_n_0,RAM_reg_0_63_0_0_i_15_n_1,RAM_reg_0_63_0_0_i_15_n_2,RAM_reg_0_63_0_0_i_15_n_3}),
        .CYINIT(1'b0),
        .DI({srca[7],srcb[6:4]}),
        .O(data0[7:4]),
        .S({RAM_reg_0_63_0_0_i_25_n_0,RAM_reg_0_63_0_0_i_26_n_0,RAM_reg_0_63_0_0_i_27_n_0,RAM_reg_0_63_0_0_i_28_n_0}));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    RAM_reg_0_63_0_0_i_16
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb[5]),
        .I4(rd10[5]),
        .O(RAM_reg_0_63_0_0_i_16_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    RAM_reg_0_63_0_0_i_17
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb[6]),
        .I4(rd10[6]),
        .O(RAM_reg_0_63_0_0_i_17_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    RAM_reg_0_63_0_0_i_18
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[7]),
        .I4(rd10[7]),
        .O(RAM_reg_0_63_0_0_i_18_n_0));
  LUT5 #(
    .INIT(32'h00100000)) 
    RAM_reg_0_63_0_0_i_19
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[4]),
        .I4(Q[0]),
        .O(RAM_reg_0_63_0_0_i_19_n_0));
  LUT5 #(
    .INIT(32'h0A080808)) 
    RAM_reg_0_63_0_0_i_2
       (.I0(Q[0]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(memwrite));
  LUT5 #(
    .INIT(32'h00001004)) 
    RAM_reg_0_63_0_0_i_20
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .O(RAM_reg_0_63_0_0_i_20_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    RAM_reg_0_63_0_0_i_21
       (.I0(rd11),
        .I1(rd10[3]),
        .I2(srcb[3]),
        .O(RAM_reg_0_63_0_0_i_21_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    RAM_reg_0_63_0_0_i_22
       (.I0(rd11),
        .I1(rd10[2]),
        .I2(srcb[2]),
        .O(RAM_reg_0_63_0_0_i_22_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    RAM_reg_0_63_0_0_i_23
       (.I0(rd11),
        .I1(rd10[1]),
        .I2(srcb[1]),
        .O(RAM_reg_0_63_0_0_i_23_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    RAM_reg_0_63_0_0_i_24
       (.I0(rd11),
        .I1(rd10[0]),
        .I2(srcb[0]),
        .O(RAM_reg_0_63_0_0_i_24_n_0));
  LUT6 #(
    .INIT(64'h00BFFF40FF40FF40)) 
    RAM_reg_0_63_0_0_i_25
       (.I0(alusrc),
        .I1(rd21),
        .I2(rd20[7]),
        .I3(i__carry__0_i_9_n_0),
        .I4(rd10[7]),
        .I5(rd11),
        .O(RAM_reg_0_63_0_0_i_25_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    RAM_reg_0_63_0_0_i_26
       (.I0(rd11),
        .I1(rd10[6]),
        .I2(srcb[6]),
        .O(RAM_reg_0_63_0_0_i_26_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    RAM_reg_0_63_0_0_i_27
       (.I0(rd11),
        .I1(rd10[5]),
        .I2(srcb[5]),
        .O(RAM_reg_0_63_0_0_i_27_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    RAM_reg_0_63_0_0_i_28
       (.I0(rd11),
        .I1(rd10[4]),
        .I2(srcb[4]),
        .O(RAM_reg_0_63_0_0_i_28_n_0));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    RAM_reg_0_63_0_0_i_3
       (.I0(RAM_reg_0_63_0_0_i_9_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[2]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[2]),
        .O(\q_reg[2]_0 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    RAM_reg_0_63_0_0_i_4
       (.I0(RAM_reg_0_63_0_0_i_13_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[3]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[3]),
        .O(dataadr[0]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    RAM_reg_0_63_0_0_i_5
       (.I0(RAM_reg_0_63_0_0_i_14_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[4]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[4]),
        .O(\q_reg[2]_1 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    RAM_reg_0_63_0_0_i_6
       (.I0(RAM_reg_0_63_0_0_i_16_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[5]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[5]),
        .O(dataadr[1]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    RAM_reg_0_63_0_0_i_7
       (.I0(RAM_reg_0_63_0_0_i_17_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[6]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[6]),
        .O(\q_reg[2]_2 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    RAM_reg_0_63_0_0_i_8
       (.I0(RAM_reg_0_63_0_0_i_18_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[7]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[7]),
        .O(dataadr[2]));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    RAM_reg_0_63_0_0_i_9
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb[2]),
        .I4(rd10[2]),
        .O(RAM_reg_0_63_0_0_i_9_n_0));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_10_10_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[10]),
        .O(wd[10]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_11_11_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[11]),
        .O(wd[11]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_12_12_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[12]),
        .O(wd[12]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_13_13_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[13]),
        .O(wd[13]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_14_14_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[14]),
        .O(wd[14]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_15_15_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[15]),
        .O(wd[15]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_16_16_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[16]),
        .O(wd[16]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_17_17_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[17]),
        .O(wd[17]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_18_18_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[18]),
        .O(wd[18]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_19_19_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[19]),
        .O(wd[19]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_1_1_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[1]),
        .O(wd[1]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_20_20_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[20]),
        .O(wd[20]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_21_21_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[21]),
        .O(wd[21]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_22_22_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[22]),
        .O(wd[22]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_23_23_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[23]),
        .O(wd[23]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_24_24_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[24]),
        .O(wd[24]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_25_25_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[25]),
        .O(wd[25]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_26_26_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[26]),
        .O(wd[26]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_27_27_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[27]),
        .O(wd[27]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_28_28_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[28]),
        .O(wd[28]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_29_29_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[29]),
        .O(wd[29]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_2_2_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[2]),
        .O(wd[2]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_30_30_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[30]),
        .O(wd[30]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_31_31_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[31]),
        .O(wd[31]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_3_3_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[3]),
        .O(wd[3]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_4_4_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[4]),
        .O(wd[4]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_5_5_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[5]),
        .O(wd[5]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_6_6_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[6]),
        .O(wd[6]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_7_7_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[7]),
        .O(wd[7]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_8_8_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[8]),
        .O(wd[8]));
  LUT6 #(
    .INIT(64'h00FF7FFD00000000)) 
    RAM_reg_0_63_9_9_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .I5(rd20[9]),
        .O(wd[9]));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__0_i_1
       (.I0(srcb__0[14]),
        .I1(rd10[14]),
        .I2(srcb__1[15]),
        .I3(rd10[15]),
        .I4(rd11),
        .O(\q_reg[3]_6 [3]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__0_i_10
       (.I0(rd20[15]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__1[15]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__0_i_11
       (.I0(rd20[10]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__0[10]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__0_i_12
       (.I0(rd20[8]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__0[8]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__0_i_13
       (.I0(rd20[9]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__1[9]));
  LUT6 #(
    .INIT(64'h8787878788878787)) 
    aluout2_carry__0_i_14
       (.I0(rd11),
        .I1(rd10[15]),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd20[15]),
        .I4(rd21),
        .I5(alusrc),
        .O(aluout2_carry__0_i_14_n_0));
  LUT6 #(
    .INIT(64'h8787878788878787)) 
    aluout2_carry__0_i_15
       (.I0(rd11),
        .I1(rd10[9]),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd20[9]),
        .I4(rd21),
        .I5(alusrc),
        .O(aluout2_carry__0_i_15_n_0));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__0_i_2
       (.I0(srcb__0[12]),
        .I1(rd10[12]),
        .I2(srcb__1[13]),
        .I3(rd10[13]),
        .I4(rd11),
        .O(\q_reg[3]_6 [2]));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__0_i_3
       (.I0(srcb__0[10]),
        .I1(rd10[10]),
        .I2(srcb__1[11]),
        .I3(rd10[11]),
        .I4(rd11),
        .O(\q_reg[3]_6 [1]));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__0_i_4
       (.I0(srcb__0[8]),
        .I1(rd10[8]),
        .I2(srcb__1[9]),
        .I3(rd10[9]),
        .I4(rd11),
        .O(\q_reg[3]_6 [0]));
  LUT4 #(
    .INIT(16'h8222)) 
    aluout2_carry__0_i_5
       (.I0(aluout2_carry__0_i_14_n_0),
        .I1(srcb__0[14]),
        .I2(rd10[14]),
        .I3(rd11),
        .O(\q_reg[3]_5 [3]));
  LUT5 #(
    .INIT(32'h82050087)) 
    aluout2_carry__0_i_6
       (.I0(rd11),
        .I1(rd10[13]),
        .I2(srcb__1[13]),
        .I3(srcb__0[12]),
        .I4(rd10[12]),
        .O(\q_reg[3]_5 [2]));
  LUT5 #(
    .INIT(32'h82050087)) 
    aluout2_carry__0_i_7
       (.I0(rd11),
        .I1(rd10[11]),
        .I2(srcb__1[11]),
        .I3(srcb__0[10]),
        .I4(rd10[10]),
        .O(\q_reg[3]_5 [1]));
  LUT4 #(
    .INIT(16'h8222)) 
    aluout2_carry__0_i_8
       (.I0(aluout2_carry__0_i_15_n_0),
        .I1(srcb__0[8]),
        .I2(rd11),
        .I3(rd10[8]),
        .O(\q_reg[3]_5 [0]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__0_i_9
       (.I0(rd20[14]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__0[14]));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__1_i_1
       (.I0(srcb__0[22]),
        .I1(rd10[22]),
        .I2(srcb__1[23]),
        .I3(rd10[23]),
        .I4(rd11),
        .O(\q_reg[3]_7 [3]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__1_i_10
       (.I0(rd20[23]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__1[23]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__1_i_11
       (.I0(rd20[20]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__0[20]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__1_i_12
       (.I0(rd20[21]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__1[21]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__1_i_13
       (.I0(rd20[18]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__0[18]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__1_i_14
       (.I0(rd20[19]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__1[19]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__1_i_15
       (.I0(rd20[16]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__0[16]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__1_i_16
       (.I0(rd20[17]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__1[17]));
  LUT5 #(
    .INIT(32'h88878787)) 
    aluout2_carry__1_i_17
       (.I0(rd11),
        .I1(rd10[23]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[23]),
        .O(aluout2_carry__1_i_17_n_0));
  LUT5 #(
    .INIT(32'h88878787)) 
    aluout2_carry__1_i_18
       (.I0(rd11),
        .I1(rd10[21]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[21]),
        .O(aluout2_carry__1_i_18_n_0));
  LUT5 #(
    .INIT(32'h88878787)) 
    aluout2_carry__1_i_19
       (.I0(rd11),
        .I1(rd10[19]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[19]),
        .O(aluout2_carry__1_i_19_n_0));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__1_i_2
       (.I0(srcb__0[20]),
        .I1(rd10[20]),
        .I2(srcb__1[21]),
        .I3(rd10[21]),
        .I4(rd11),
        .O(\q_reg[3]_7 [2]));
  LUT5 #(
    .INIT(32'h88878787)) 
    aluout2_carry__1_i_20
       (.I0(rd11),
        .I1(rd10[17]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[17]),
        .O(aluout2_carry__1_i_20_n_0));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__1_i_3
       (.I0(srcb__0[18]),
        .I1(rd10[18]),
        .I2(srcb__1[19]),
        .I3(rd10[19]),
        .I4(rd11),
        .O(\q_reg[3]_7 [1]));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__1_i_4
       (.I0(srcb__0[16]),
        .I1(rd10[16]),
        .I2(srcb__1[17]),
        .I3(rd10[17]),
        .I4(rd11),
        .O(\q_reg[3]_7 [0]));
  LUT6 #(
    .INIT(64'hA888022202220222)) 
    aluout2_carry__1_i_5
       (.I0(aluout2_carry__1_i_17_n_0),
        .I1(i__carry__0_i_9_n_0),
        .I2(i__carry__3_i_9_n_0),
        .I3(rd20[22]),
        .I4(rd11),
        .I5(rd10[22]),
        .O(\q_reg[5]_1 [3]));
  LUT6 #(
    .INIT(64'hA888022202220222)) 
    aluout2_carry__1_i_6
       (.I0(aluout2_carry__1_i_18_n_0),
        .I1(i__carry__0_i_9_n_0),
        .I2(i__carry__3_i_9_n_0),
        .I3(rd20[20]),
        .I4(rd11),
        .I5(rd10[20]),
        .O(\q_reg[5]_1 [2]));
  LUT6 #(
    .INIT(64'hA888022202220222)) 
    aluout2_carry__1_i_7
       (.I0(aluout2_carry__1_i_19_n_0),
        .I1(i__carry__0_i_9_n_0),
        .I2(i__carry__3_i_9_n_0),
        .I3(rd20[18]),
        .I4(rd11),
        .I5(rd10[18]),
        .O(\q_reg[5]_1 [1]));
  LUT6 #(
    .INIT(64'hA888022202220222)) 
    aluout2_carry__1_i_8
       (.I0(aluout2_carry__1_i_20_n_0),
        .I1(i__carry__0_i_9_n_0),
        .I2(i__carry__3_i_9_n_0),
        .I3(rd20[16]),
        .I4(rd11),
        .I5(rd10[16]),
        .O(\q_reg[5]_1 [0]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__1_i_9
       (.I0(rd20[22]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__0[22]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__2_i_10
       (.I0(rd20[31]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(\q_reg[3]_3 [1]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__2_i_11
       (.I0(rd20[28]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__0[28]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__2_i_12
       (.I0(rd20[29]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__1[29]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__2_i_13
       (.I0(rd20[26]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__0[26]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__2_i_14
       (.I0(rd20[27]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__1[27]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__2_i_15
       (.I0(rd20[24]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__0[24]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__2_i_16
       (.I0(rd20[25]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__1[25]));
  LUT5 #(
    .INIT(32'h88878787)) 
    aluout2_carry__2_i_17
       (.I0(rd11),
        .I1(rd10[31]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[31]),
        .O(aluout2_carry__2_i_17_n_0));
  LUT5 #(
    .INIT(32'h88878787)) 
    aluout2_carry__2_i_18
       (.I0(rd11),
        .I1(rd10[29]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[29]),
        .O(aluout2_carry__2_i_18_n_0));
  LUT5 #(
    .INIT(32'h88878787)) 
    aluout2_carry__2_i_19
       (.I0(rd11),
        .I1(rd10[27]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[27]),
        .O(aluout2_carry__2_i_19_n_0));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__2_i_2
       (.I0(srcb__0[28]),
        .I1(rd10[28]),
        .I2(srcb__1[29]),
        .I3(rd10[29]),
        .I4(rd11),
        .O(\q_reg[3]_8 [2]));
  LUT5 #(
    .INIT(32'h88878787)) 
    aluout2_carry__2_i_20
       (.I0(rd11),
        .I1(rd10[25]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[25]),
        .O(aluout2_carry__2_i_20_n_0));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__2_i_3
       (.I0(srcb__0[26]),
        .I1(rd10[26]),
        .I2(srcb__1[27]),
        .I3(rd10[27]),
        .I4(rd11),
        .O(\q_reg[3]_8 [1]));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__2_i_4
       (.I0(srcb__0[24]),
        .I1(rd10[24]),
        .I2(srcb__1[25]),
        .I3(rd10[25]),
        .I4(rd11),
        .O(\q_reg[3]_8 [0]));
  LUT6 #(
    .INIT(64'hF800070007000700)) 
    aluout2_carry__2_i_5
       (.I0(rd20[30]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(aluout2_carry__2_i_17_n_0),
        .I4(rd11),
        .I5(rd10[30]),
        .O(\q_reg[5]_2 [3]));
  LUT6 #(
    .INIT(64'hA888022202220222)) 
    aluout2_carry__2_i_6
       (.I0(aluout2_carry__2_i_18_n_0),
        .I1(i__carry__0_i_9_n_0),
        .I2(i__carry__3_i_9_n_0),
        .I3(rd20[28]),
        .I4(rd11),
        .I5(rd10[28]),
        .O(\q_reg[5]_2 [2]));
  LUT6 #(
    .INIT(64'hA888022202220222)) 
    aluout2_carry__2_i_7
       (.I0(aluout2_carry__2_i_19_n_0),
        .I1(i__carry__0_i_9_n_0),
        .I2(i__carry__3_i_9_n_0),
        .I3(rd20[26]),
        .I4(rd11),
        .I5(rd10[26]),
        .O(\q_reg[5]_2 [1]));
  LUT6 #(
    .INIT(64'hA888022202220222)) 
    aluout2_carry__2_i_8
       (.I0(aluout2_carry__2_i_20_n_0),
        .I1(i__carry__0_i_9_n_0),
        .I2(i__carry__3_i_9_n_0),
        .I3(rd20[24]),
        .I4(rd11),
        .I5(rd10[24]),
        .O(\q_reg[5]_2 [0]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry__2_i_9
       (.I0(rd20[30]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(\q_reg[3]_3 [0]));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry_i_1
       (.I0(srcb[6]),
        .I1(rd10[6]),
        .I2(srcb__1[7]),
        .I3(rd10[7]),
        .I4(rd11),
        .O(DI[3]));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry_i_2
       (.I0(srcb[4]),
        .I1(rd10[4]),
        .I2(srcb[5]),
        .I3(rd10[5]),
        .I4(rd11),
        .O(DI[2]));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry_i_3
       (.I0(srcb[2]),
        .I1(rd10[2]),
        .I2(srcb[3]),
        .I3(rd10[3]),
        .I4(rd11),
        .O(DI[1]));
  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry_i_4
       (.I0(srcb[0]),
        .I1(rd10[0]),
        .I2(srcb[1]),
        .I3(rd10[1]),
        .I4(rd11),
        .O(DI[0]));
  LUT5 #(
    .INIT(32'h90090505)) 
    aluout2_carry_i_5
       (.I0(srcb__1[7]),
        .I1(rd10[7]),
        .I2(srcb[6]),
        .I3(rd10[6]),
        .I4(rd11),
        .O(\q_reg[3]_4 [3]));
  LUT5 #(
    .INIT(32'h90090505)) 
    aluout2_carry_i_6
       (.I0(srcb[5]),
        .I1(rd10[5]),
        .I2(srcb[4]),
        .I3(rd10[4]),
        .I4(rd11),
        .O(\q_reg[3]_4 [2]));
  LUT5 #(
    .INIT(32'h90090505)) 
    aluout2_carry_i_7
       (.I0(srcb[3]),
        .I1(rd10[3]),
        .I2(srcb[2]),
        .I3(rd10[2]),
        .I4(rd11),
        .O(\q_reg[3]_4 [1]));
  LUT5 #(
    .INIT(32'h90090505)) 
    aluout2_carry_i_8
       (.I0(srcb[1]),
        .I1(rd10[1]),
        .I2(srcb[0]),
        .I3(rd10[0]),
        .I4(rd11),
        .O(\q_reg[3]_4 [0]));
  LUT6 #(
    .INIT(64'h000802080A080A0C)) 
    aluout2_carry_i_9
       (.I0(rd20[7]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb__1[7]));
  LUT6 #(
    .INIT(64'hC4C4C0CCCCCCCCCC)) 
    fail_led_i_1
       (.I0(fail_led_i_3_n_0),
        .I1(success_led_i_3_n_0),
        .I2(success_led_i_5_n_0),
        .I3(fail_led_i_4_n_0),
        .I4(\q_reg[2]_0 ),
        .I5(success_led_i_4_n_0),
        .O(\q_reg[3]_1 ));
  LUT4 #(
    .INIT(16'h0001)) 
    fail_led_i_10
       (.I0(dataadr__0[16]),
        .I1(dataadr__0[17]),
        .I2(dataadr__0[18]),
        .I3(dataadr__0[19]),
        .O(fail_led_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFF7FF)) 
    fail_led_i_2
       (.I0(\q_reg[2]_1 ),
        .I1(\q_reg[2]_2 ),
        .I2(\q_reg[2]_0 ),
        .I3(fail_led_i_4_n_0),
        .I4(success_led_i_5_n_0),
        .O(fail_led0));
  LUT5 #(
    .INIT(32'h80000000)) 
    fail_led_i_3
       (.I0(fail_led_i_5_n_0),
        .I1(success_led_i_12_n_0),
        .I2(success_led_i_11_n_0),
        .I3(success_led_i_13_n_0),
        .I4(fail_led_i_6_n_0),
        .O(fail_led_i_3_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    fail_led_i_4
       (.I0(fail_led_i_7_n_0),
        .I1(fail_led_i_8_n_0),
        .I2(fail_led_i_9_n_0),
        .I3(fail_led_i_10_n_0),
        .O(fail_led_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h01)) 
    fail_led_i_5
       (.I0(dataadr__0[29]),
        .I1(dataadr__0[31]),
        .I2(dataadr__0[30]),
        .O(fail_led_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    fail_led_i_6
       (.I0(dataadr__0[17]),
        .I1(dataadr__0[18]),
        .I2(dataadr__0[19]),
        .I3(dataadr__0[20]),
        .O(fail_led_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    fail_led_i_7
       (.I0(dataadr__0[24]),
        .I1(dataadr__0[25]),
        .I2(dataadr__0[26]),
        .I3(dataadr__0[27]),
        .O(fail_led_i_7_n_0));
  LUT4 #(
    .INIT(16'h0001)) 
    fail_led_i_8
       (.I0(dataadr__0[31]),
        .I1(dataadr__0[30]),
        .I2(dataadr__0[28]),
        .I3(dataadr__0[29]),
        .O(fail_led_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    fail_led_i_9
       (.I0(dataadr__0[20]),
        .I1(dataadr__0[21]),
        .I2(dataadr__0[22]),
        .I3(dataadr__0[23]),
        .O(fail_led_i_9_n_0));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__0_i_1
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[7]),
        .O(srca[7]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h37767777)) 
    i__carry__0_i_10
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .O(rd21));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h55644547)) 
    i__carry__0_i_11
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .O(alusrc));
  LUT6 #(
    .INIT(64'h5632763254204402)) 
    i__carry__0_i_12
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(rd20[6]),
        .O(srcb[6]));
  LUT6 #(
    .INIT(64'h0212323200000002)) 
    i__carry__0_i_13
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(rd20[5]),
        .O(srcb[5]));
  LUT6 #(
    .INIT(64'h4632763244204402)) 
    i__carry__0_i_14
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(rd20[4]),
        .O(srcb[4]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__0_i_2
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[6]),
        .O(srca[6]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__0_i_3
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[5]),
        .O(srca[5]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__0_i_4
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[4]),
        .O(srca[4]));
  LUT6 #(
    .INIT(64'h8787878788878787)) 
    i__carry__0_i_5
       (.I0(rd11),
        .I1(rd10[7]),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd20[7]),
        .I4(rd21),
        .I5(alusrc),
        .O(\q_reg[6]_1 [3]));
  LUT3 #(
    .INIT(8'h95)) 
    i__carry__0_i_6
       (.I0(srcb[6]),
        .I1(rd10[6]),
        .I2(rd11),
        .O(\q_reg[6]_1 [2]));
  LUT3 #(
    .INIT(8'h95)) 
    i__carry__0_i_7
       (.I0(srcb[5]),
        .I1(rd10[5]),
        .I2(rd11),
        .O(\q_reg[6]_1 [1]));
  LUT3 #(
    .INIT(8'h95)) 
    i__carry__0_i_8
       (.I0(srcb[4]),
        .I1(rd10[4]),
        .I2(rd11),
        .O(\q_reg[6]_1 [0]));
  LUT5 #(
    .INIT(32'h00010000)) 
    i__carry__0_i_9
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[4]),
        .I4(Q[1]),
        .O(i__carry__0_i_9_n_0));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__1_i_1
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[11]),
        .O(srca[11]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__1_i_2
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[10]),
        .O(srca[10]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__1_i_3
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[9]),
        .O(srca[9]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__1_i_4
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[8]),
        .O(srca[8]));
  LUT3 #(
    .INIT(8'h87)) 
    i__carry__1_i_5
       (.I0(rd11),
        .I1(rd10[11]),
        .I2(srcb__1[11]),
        .O(\q_reg[6]_2 [3]));
  LUT6 #(
    .INIT(64'hFF4000BF00BF00BF)) 
    i__carry__1_i_6
       (.I0(alusrc),
        .I1(rd21),
        .I2(rd20[10]),
        .I3(i__carry__0_i_9_n_0),
        .I4(rd10[10]),
        .I5(rd11),
        .O(\q_reg[6]_2 [2]));
  LUT6 #(
    .INIT(64'h8787878788878787)) 
    i__carry__1_i_7
       (.I0(rd11),
        .I1(rd10[9]),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd20[9]),
        .I4(rd21),
        .I5(alusrc),
        .O(\q_reg[6]_2 [1]));
  LUT6 #(
    .INIT(64'hFF4000BF00BF00BF)) 
    i__carry__1_i_8
       (.I0(alusrc),
        .I1(rd21),
        .I2(rd20[8]),
        .I3(i__carry__0_i_9_n_0),
        .I4(rd10[8]),
        .I5(rd11),
        .O(\q_reg[6]_2 [0]));
  LUT6 #(
    .INIT(64'h0212323200000002)) 
    i__carry__1_i_9
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(rd20[11]),
        .O(srcb__1[11]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__2_i_1
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[15]),
        .O(srca[15]));
  LUT6 #(
    .INIT(64'h0212323200000002)) 
    i__carry__2_i_10
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(rd20[12]),
        .O(srcb__0[12]));
  LUT6 #(
    .INIT(64'h0202202222222020)) 
    i__carry__2_i_2
       (.I0(rd10[14]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(Q[2]),
        .I5(Q[3]),
        .O(srca[14]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__2_i_3
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[13]),
        .O(srca[13]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__2_i_4
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[12]),
        .O(srca[12]));
  LUT6 #(
    .INIT(64'h8787878788878787)) 
    i__carry__2_i_5
       (.I0(rd11),
        .I1(rd10[15]),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd20[15]),
        .I4(rd21),
        .I5(alusrc),
        .O(\q_reg[6]_3 [3]));
  LUT6 #(
    .INIT(64'hFF4000BF00BF00BF)) 
    i__carry__2_i_6
       (.I0(alusrc),
        .I1(rd21),
        .I2(rd20[14]),
        .I3(i__carry__0_i_9_n_0),
        .I4(rd11),
        .I5(rd10[14]),
        .O(\q_reg[6]_3 [2]));
  LUT3 #(
    .INIT(8'h87)) 
    i__carry__2_i_7
       (.I0(rd11),
        .I1(rd10[13]),
        .I2(srcb__1[13]),
        .O(\q_reg[6]_3 [1]));
  LUT3 #(
    .INIT(8'h95)) 
    i__carry__2_i_8
       (.I0(srcb__0[12]),
        .I1(rd10[12]),
        .I2(rd11),
        .O(\q_reg[6]_3 [0]));
  LUT6 #(
    .INIT(64'h0212323200000002)) 
    i__carry__2_i_9
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(rd20[13]),
        .O(srcb__1[13]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__3_i_1
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[19]),
        .O(srca[19]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__3_i_2
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[18]),
        .O(srca[18]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__3_i_3
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[17]),
        .O(srca[17]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__3_i_4
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[16]),
        .O(srca[16]));
  LUT5 #(
    .INIT(32'h88878787)) 
    i__carry__3_i_5
       (.I0(rd11),
        .I1(rd10[19]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[19]),
        .O(\q_reg[6]_4 [3]));
  LUT5 #(
    .INIT(32'hF8070707)) 
    i__carry__3_i_6
       (.I0(rd20[18]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[18]),
        .I4(rd11),
        .O(\q_reg[6]_4 [2]));
  LUT5 #(
    .INIT(32'h88878787)) 
    i__carry__3_i_7
       (.I0(rd11),
        .I1(rd10[17]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[17]),
        .O(\q_reg[6]_4 [1]));
  LUT5 #(
    .INIT(32'hF8070707)) 
    i__carry__3_i_8
       (.I0(rd20[16]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[16]),
        .I4(rd11),
        .O(\q_reg[6]_4 [0]));
  LUT5 #(
    .INIT(32'h005E0070)) 
    i__carry__3_i_9
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[4]),
        .I4(Q[1]),
        .O(i__carry__3_i_9_n_0));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__4_i_1
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[23]),
        .O(srca[23]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__4_i_2
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[22]),
        .O(srca[22]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__4_i_3
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[21]),
        .O(srca[21]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__4_i_4
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[20]),
        .O(srca[20]));
  LUT5 #(
    .INIT(32'h88878787)) 
    i__carry__4_i_5
       (.I0(rd11),
        .I1(rd10[23]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[23]),
        .O(\q_reg[6]_5 [3]));
  LUT5 #(
    .INIT(32'hF8070707)) 
    i__carry__4_i_6
       (.I0(rd20[22]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[22]),
        .I4(rd11),
        .O(\q_reg[6]_5 [2]));
  LUT5 #(
    .INIT(32'h88878787)) 
    i__carry__4_i_7
       (.I0(rd11),
        .I1(rd10[21]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[21]),
        .O(\q_reg[6]_5 [1]));
  LUT5 #(
    .INIT(32'hF8070707)) 
    i__carry__4_i_8
       (.I0(rd20[20]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[20]),
        .I4(rd11),
        .O(\q_reg[6]_5 [0]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__5_i_1
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[27]),
        .O(srca[27]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__5_i_2
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[26]),
        .O(srca[26]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__5_i_3
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[25]),
        .O(srca[25]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__5_i_4
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[24]),
        .O(srca[24]));
  LUT5 #(
    .INIT(32'h88878787)) 
    i__carry__5_i_5
       (.I0(rd11),
        .I1(rd10[27]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[27]),
        .O(\q_reg[6]_6 [3]));
  LUT5 #(
    .INIT(32'hF8070707)) 
    i__carry__5_i_6
       (.I0(rd20[26]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[26]),
        .I4(rd11),
        .O(\q_reg[6]_6 [2]));
  LUT5 #(
    .INIT(32'h88878787)) 
    i__carry__5_i_7
       (.I0(rd11),
        .I1(rd10[25]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[25]),
        .O(\q_reg[6]_6 [1]));
  LUT5 #(
    .INIT(32'hF8070707)) 
    i__carry__5_i_8
       (.I0(rd20[24]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[24]),
        .I4(rd11),
        .O(\q_reg[6]_6 [0]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__6_i_1
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[30]),
        .O(srca[30]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__6_i_2
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[29]),
        .O(srca[29]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry__6_i_3
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[28]),
        .O(srca[28]));
  LUT5 #(
    .INIT(32'h88878787)) 
    i__carry__6_i_4
       (.I0(rd11),
        .I1(rd10[31]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[31]),
        .O(\q_reg[6]_0 [3]));
  LUT5 #(
    .INIT(32'hF8070707)) 
    i__carry__6_i_5
       (.I0(rd20[30]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[30]),
        .I4(rd11),
        .O(\q_reg[6]_0 [2]));
  LUT5 #(
    .INIT(32'h88878787)) 
    i__carry__6_i_6
       (.I0(rd11),
        .I1(rd10[29]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[29]),
        .O(\q_reg[6]_0 [1]));
  LUT5 #(
    .INIT(32'hF8070707)) 
    i__carry__6_i_7
       (.I0(rd20[28]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[28]),
        .I4(rd11),
        .O(\q_reg[6]_0 [0]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry_i_1
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[3]),
        .O(srca[3]));
  LUT5 #(
    .INIT(32'h11455544)) 
    i__carry_i_10
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .O(rd11));
  LUT6 #(
    .INIT(64'h333802083A3B0A0F)) 
    i__carry_i_11
       (.I0(rd20[2]),
        .I1(Q[1]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(srcb[2]));
  LUT6 #(
    .INIT(64'h0212323200000002)) 
    i__carry_i_12
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(rd20[1]),
        .O(srcb[1]));
  LUT6 #(
    .INIT(64'h0256327700440047)) 
    i__carry_i_13
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(rd20[0]),
        .O(srcb[0]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry_i_2
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[2]),
        .O(srca[2]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry_i_3
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[1]),
        .O(srca[1]));
  LUT6 #(
    .INIT(64'h1145554400000000)) 
    i__carry_i_4
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(rd10[0]),
        .O(srca[0]));
  LUT3 #(
    .INIT(8'h95)) 
    i__carry_i_5
       (.I0(srcb[3]),
        .I1(rd10[3]),
        .I2(rd11),
        .O(\q_reg[3]_9 [3]));
  LUT3 #(
    .INIT(8'h95)) 
    i__carry_i_6
       (.I0(srcb[2]),
        .I1(rd10[2]),
        .I2(rd11),
        .O(\q_reg[3]_9 [2]));
  LUT3 #(
    .INIT(8'h95)) 
    i__carry_i_7
       (.I0(srcb[1]),
        .I1(rd10[1]),
        .I2(rd11),
        .O(\q_reg[3]_9 [1]));
  LUT3 #(
    .INIT(8'h95)) 
    i__carry_i_8
       (.I0(srcb[0]),
        .I1(rd10[0]),
        .I2(rd11),
        .O(\q_reg[3]_9 [0]));
  LUT6 #(
    .INIT(64'h0212333000000100)) 
    i__carry_i_9
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(rd20[3]),
        .O(srcb[3]));
  LUT6 #(
    .INIT(64'hAEAAAAAAAAAAAAAA)) 
    \q[2]_i_1 
       (.I0(y[0]),
        .I1(Q[0]),
        .I2(Q[4]),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(\q[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA2AAAAAAAAAAAAAA)) 
    \q[3]_i_1 
       (.I0(y[1]),
        .I1(Q[0]),
        .I2(Q[4]),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(\q[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA2AAAAAAAAAAAAAA)) 
    \q[4]_i_1 
       (.I0(y[2]),
        .I1(Q[0]),
        .I2(Q[4]),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(\q[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA2AAAAAAAAAAAAAA)) 
    \q[5]_i_1 
       (.I0(y[3]),
        .I1(Q[0]),
        .I2(Q[4]),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(\q[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAAAAAAAAAAAAAA)) 
    \q[6]_i_1 
       (.I0(y[4]),
        .I1(Q[0]),
        .I2(Q[4]),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(\q[6]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .CLR(AR),
        .D(\q[2]_i_1_n_0 ),
        .Q(Q[0]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .CLR(AR),
        .D(\q[3]_i_1_n_0 ),
        .Q(Q[1]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .CLR(AR),
        .D(\q[4]_i_1_n_0 ),
        .Q(Q[2]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .CLR(AR),
        .D(\q[5]_i_1_n_0 ),
        .Q(Q[3]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .CLR(AR),
        .D(\q[6]_i_1_n_0 ),
        .Q(Q[4]));
  LUT5 #(
    .INIT(32'h006F337D)) 
    rf_reg_r1_0_31_0_5_i_1
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[4]),
        .I4(Q[1]),
        .O(regwrite));
  LUT5 #(
    .INIT(32'h000037F0)) 
    rf_reg_r1_0_31_0_5_i_10
       (.I0(Q[0]),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(Q[4]),
        .O(\q_reg[5]_0 [2]));
  LUT5 #(
    .INIT(32'h03333230)) 
    rf_reg_r1_0_31_0_5_i_11
       (.I0(Q[0]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(wa3[2]));
  LUT5 #(
    .INIT(32'h1F1C2C1F)) 
    rf_reg_r1_0_31_0_5_i_12
       (.I0(Q[0]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(wa3[1]));
  LUT5 #(
    .INIT(32'h03132212)) 
    rf_reg_r1_0_31_0_5_i_13
       (.I0(Q[0]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(wa3[0]));
  LUT5 #(
    .INIT(32'h00200000)) 
    rf_reg_r1_0_31_0_5_i_14
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .O(\q_reg[3]_0 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_0_5_i_15
       (.I0(rf_reg_r1_0_31_0_5_i_17_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[1]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[1]),
        .O(\q_reg[2]_3 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    rf_reg_r1_0_31_0_5_i_16
       (.I0(data1[0]),
        .I1(RAM_reg_0_63_0_0_i_12_n_0),
        .I2(srcb[0]),
        .I3(RAM_reg_0_63_0_0_i_19_n_0),
        .I4(rf_reg_r1_0_31_0_5_i_18_n_0),
        .I5(rf_reg_r1_0_31_0_5_i_19_n_0),
        .O(dataadr__0[0]));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_0_5_i_17
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb[1]),
        .I4(rd10[1]),
        .O(rf_reg_r1_0_31_0_5_i_17_n_0));
  LUT5 #(
    .INIT(32'hFF080808)) 
    rf_reg_r1_0_31_0_5_i_18
       (.I0(rf_reg_r1_0_31_0_5_i_20_n_0),
        .I1(CO),
        .I2(rf_reg_r1_0_31_0_5_i_21_n_0),
        .I3(rd10[0]),
        .I4(RAM_reg_0_63_0_0_i_19_n_0),
        .O(rf_reg_r1_0_31_0_5_i_18_n_0));
  LUT5 #(
    .INIT(32'hFF808080)) 
    rf_reg_r1_0_31_0_5_i_19
       (.I0(RAM_reg_0_63_0_0_i_20_n_0),
        .I1(srcb[0]),
        .I2(rd10[0]),
        .I3(data0[0]),
        .I4(RAM_reg_0_63_0_0_i_10_n_0),
        .O(rf_reg_r1_0_31_0_5_i_19_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h0FFF0FD3)) 
    rf_reg_r1_0_31_0_5_i_20
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[4]),
        .I4(Q[0]),
        .O(rf_reg_r1_0_31_0_5_i_20_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h3E0F2E3F)) 
    rf_reg_r1_0_31_0_5_i_21
       (.I0(Q[0]),
        .I1(Q[4]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(rf_reg_r1_0_31_0_5_i_21_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_0_5_i_3
       (.I0(rd[0]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[0]),
        .O(wd3[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_0_5_i_4
       (.I0(rd[2]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr[0]),
        .O(wd3[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_0_5_i_5
       (.I0(rd[1]),
        .I1(\q_reg[3]_0 ),
        .I2(\q_reg[2]_0 ),
        .O(wd3[1]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_0_5_i_6
       (.I0(rd[4]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr[1]),
        .O(wd3[4]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_0_5_i_7
       (.I0(rd[3]),
        .I1(\q_reg[3]_0 ),
        .I2(\q_reg[2]_1 ),
        .O(wd3[3]));
  LUT5 #(
    .INIT(32'h0000364A)) 
    rf_reg_r1_0_31_0_5_i_8
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .O(\q_reg[5]_0 [4]));
  LUT5 #(
    .INIT(32'h000047B0)) 
    rf_reg_r1_0_31_0_5_i_9
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(Q[4]),
        .O(\q_reg[5]_0 [3]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_12_17_i_1
       (.I0(rd[12]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[13]),
        .O(wd3[12]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_12_17_i_10
       (.I0(rf_reg_r1_0_31_12_17_i_17_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[14]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[14]),
        .O(dataadr__0[14]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_12_17_i_11
       (.I0(rf_reg_r1_0_31_12_17_i_18_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[17]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[17]),
        .O(dataadr__0[17]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_12_17_i_12
       (.I0(rf_reg_r1_0_31_12_17_i_20_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[16]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[16]),
        .O(dataadr__0[16]));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_12_17_i_13
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[13]),
        .I4(rd10[13]),
        .O(rf_reg_r1_0_31_12_17_i_13_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rf_reg_r1_0_31_12_17_i_14
       (.CI(rf_reg_r1_0_31_6_11_i_12_n_0),
        .CO({rf_reg_r1_0_31_12_17_i_14_n_0,rf_reg_r1_0_31_12_17_i_14_n_1,rf_reg_r1_0_31_12_17_i_14_n_2,rf_reg_r1_0_31_12_17_i_14_n_3}),
        .CYINIT(1'b0),
        .DI(srca[15:12]),
        .O(data0[15:12]),
        .S({rf_reg_r1_0_31_12_17_i_21_n_0,rf_reg_r1_0_31_12_17_i_22_n_0,rf_reg_r1_0_31_12_17_i_23_n_0,rf_reg_r1_0_31_12_17_i_24_n_0}));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_12_17_i_15
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[12]),
        .I4(rd10[12]),
        .O(rf_reg_r1_0_31_12_17_i_15_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_12_17_i_16
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[15]),
        .I4(rd10[15]),
        .O(rf_reg_r1_0_31_12_17_i_16_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_12_17_i_17
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[14]),
        .I4(rd10[14]),
        .O(rf_reg_r1_0_31_12_17_i_17_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_12_17_i_18
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[17]),
        .I4(rd10[17]),
        .O(rf_reg_r1_0_31_12_17_i_18_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rf_reg_r1_0_31_12_17_i_19
       (.CI(rf_reg_r1_0_31_12_17_i_14_n_0),
        .CO({rf_reg_r1_0_31_12_17_i_19_n_0,rf_reg_r1_0_31_12_17_i_19_n_1,rf_reg_r1_0_31_12_17_i_19_n_2,rf_reg_r1_0_31_12_17_i_19_n_3}),
        .CYINIT(1'b0),
        .DI(srca[19:16]),
        .O(data0[19:16]),
        .S({rf_reg_r1_0_31_12_17_i_25_n_0,rf_reg_r1_0_31_12_17_i_26_n_0,rf_reg_r1_0_31_12_17_i_27_n_0,rf_reg_r1_0_31_12_17_i_28_n_0}));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_12_17_i_2
       (.I0(rd[11]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[12]),
        .O(wd3[11]));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_12_17_i_20
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[16]),
        .I4(rd10[16]),
        .O(rf_reg_r1_0_31_12_17_i_20_n_0));
  LUT6 #(
    .INIT(64'h00BFFF40FF40FF40)) 
    rf_reg_r1_0_31_12_17_i_21
       (.I0(alusrc),
        .I1(rd21),
        .I2(rd20[15]),
        .I3(i__carry__0_i_9_n_0),
        .I4(rd10[15]),
        .I5(rd11),
        .O(rf_reg_r1_0_31_12_17_i_21_n_0));
  LUT6 #(
    .INIT(64'h7878787877787878)) 
    rf_reg_r1_0_31_12_17_i_22
       (.I0(rd10[14]),
        .I1(rd11),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd20[14]),
        .I4(rd21),
        .I5(alusrc),
        .O(rf_reg_r1_0_31_12_17_i_22_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    rf_reg_r1_0_31_12_17_i_23
       (.I0(rd11),
        .I1(rd10[13]),
        .I2(srcb__1[13]),
        .O(rf_reg_r1_0_31_12_17_i_23_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    rf_reg_r1_0_31_12_17_i_24
       (.I0(rd11),
        .I1(rd10[12]),
        .I2(srcb__0[12]),
        .O(rf_reg_r1_0_31_12_17_i_24_n_0));
  LUT5 #(
    .INIT(32'h07F8F8F8)) 
    rf_reg_r1_0_31_12_17_i_25
       (.I0(rd20[19]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[19]),
        .I4(rd11),
        .O(rf_reg_r1_0_31_12_17_i_25_n_0));
  LUT5 #(
    .INIT(32'h77787878)) 
    rf_reg_r1_0_31_12_17_i_26
       (.I0(rd11),
        .I1(rd10[18]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[18]),
        .O(rf_reg_r1_0_31_12_17_i_26_n_0));
  LUT5 #(
    .INIT(32'h07F8F8F8)) 
    rf_reg_r1_0_31_12_17_i_27
       (.I0(rd20[17]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[17]),
        .I4(rd11),
        .O(rf_reg_r1_0_31_12_17_i_27_n_0));
  LUT5 #(
    .INIT(32'h77787878)) 
    rf_reg_r1_0_31_12_17_i_28
       (.I0(rd11),
        .I1(rd10[16]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[16]),
        .O(rf_reg_r1_0_31_12_17_i_28_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_12_17_i_3
       (.I0(rd[14]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[15]),
        .O(wd3[14]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_12_17_i_4
       (.I0(rd[13]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[14]),
        .O(wd3[13]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_12_17_i_5
       (.I0(rd[16]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[17]),
        .O(wd3[16]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_12_17_i_6
       (.I0(rd[15]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[16]),
        .O(wd3[15]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_12_17_i_7
       (.I0(rf_reg_r1_0_31_12_17_i_13_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[13]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[13]),
        .O(dataadr__0[13]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_12_17_i_8
       (.I0(rf_reg_r1_0_31_12_17_i_15_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[12]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[12]),
        .O(dataadr__0[12]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_12_17_i_9
       (.I0(rf_reg_r1_0_31_12_17_i_16_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[15]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[15]),
        .O(dataadr__0[15]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_18_23_i_1
       (.I0(rd[18]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[19]),
        .O(wd3[18]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_18_23_i_10
       (.I0(rf_reg_r1_0_31_18_23_i_17_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[20]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[20]),
        .O(dataadr__0[20]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_18_23_i_11
       (.I0(rf_reg_r1_0_31_18_23_i_18_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[23]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[23]),
        .O(dataadr__0[23]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_18_23_i_12
       (.I0(rf_reg_r1_0_31_18_23_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[22]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[22]),
        .O(dataadr__0[22]));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_18_23_i_13
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[19]),
        .I4(rd10[19]),
        .O(rf_reg_r1_0_31_18_23_i_13_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_18_23_i_14
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[18]),
        .I4(rd10[18]),
        .O(rf_reg_r1_0_31_18_23_i_14_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_18_23_i_15
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[21]),
        .I4(rd10[21]),
        .O(rf_reg_r1_0_31_18_23_i_15_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rf_reg_r1_0_31_18_23_i_16
       (.CI(rf_reg_r1_0_31_12_17_i_19_n_0),
        .CO({rf_reg_r1_0_31_18_23_i_16_n_0,rf_reg_r1_0_31_18_23_i_16_n_1,rf_reg_r1_0_31_18_23_i_16_n_2,rf_reg_r1_0_31_18_23_i_16_n_3}),
        .CYINIT(1'b0),
        .DI(srca[23:20]),
        .O(data0[23:20]),
        .S({rf_reg_r1_0_31_18_23_i_20_n_0,rf_reg_r1_0_31_18_23_i_21_n_0,rf_reg_r1_0_31_18_23_i_22_n_0,rf_reg_r1_0_31_18_23_i_23_n_0}));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_18_23_i_17
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[20]),
        .I4(rd10[20]),
        .O(rf_reg_r1_0_31_18_23_i_17_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_18_23_i_18
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[23]),
        .I4(rd10[23]),
        .O(rf_reg_r1_0_31_18_23_i_18_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_18_23_i_19
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[22]),
        .I4(rd10[22]),
        .O(rf_reg_r1_0_31_18_23_i_19_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_18_23_i_2
       (.I0(rd[17]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[18]),
        .O(wd3[17]));
  LUT5 #(
    .INIT(32'h07F8F8F8)) 
    rf_reg_r1_0_31_18_23_i_20
       (.I0(rd20[23]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[23]),
        .I4(rd11),
        .O(rf_reg_r1_0_31_18_23_i_20_n_0));
  LUT5 #(
    .INIT(32'h77787878)) 
    rf_reg_r1_0_31_18_23_i_21
       (.I0(rd11),
        .I1(rd10[22]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[22]),
        .O(rf_reg_r1_0_31_18_23_i_21_n_0));
  LUT5 #(
    .INIT(32'h07F8F8F8)) 
    rf_reg_r1_0_31_18_23_i_22
       (.I0(rd20[21]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[21]),
        .I4(rd11),
        .O(rf_reg_r1_0_31_18_23_i_22_n_0));
  LUT5 #(
    .INIT(32'h77787878)) 
    rf_reg_r1_0_31_18_23_i_23
       (.I0(rd11),
        .I1(rd10[20]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[20]),
        .O(rf_reg_r1_0_31_18_23_i_23_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_18_23_i_3
       (.I0(rd[20]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[21]),
        .O(wd3[20]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_18_23_i_4
       (.I0(rd[19]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[20]),
        .O(wd3[19]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_18_23_i_5
       (.I0(rd[22]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[23]),
        .O(wd3[22]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_18_23_i_6
       (.I0(rd[21]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[22]),
        .O(wd3[21]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_18_23_i_7
       (.I0(rf_reg_r1_0_31_18_23_i_13_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[19]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[19]),
        .O(dataadr__0[19]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_18_23_i_8
       (.I0(rf_reg_r1_0_31_18_23_i_14_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[18]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[18]),
        .O(dataadr__0[18]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_18_23_i_9
       (.I0(rf_reg_r1_0_31_18_23_i_15_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[21]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[21]),
        .O(dataadr__0[21]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_24_29_i_1
       (.I0(rd[24]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[25]),
        .O(wd3[24]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_24_29_i_10
       (.I0(rf_reg_r1_0_31_24_29_i_17_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[26]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[26]),
        .O(dataadr__0[26]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_24_29_i_11
       (.I0(rf_reg_r1_0_31_24_29_i_18_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[29]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[29]),
        .O(dataadr__0[29]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_24_29_i_12
       (.I0(rf_reg_r1_0_31_24_29_i_20_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[28]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[28]),
        .O(dataadr__0[28]));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_24_29_i_13
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[25]),
        .I4(rd10[25]),
        .O(rf_reg_r1_0_31_24_29_i_13_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rf_reg_r1_0_31_24_29_i_14
       (.CI(rf_reg_r1_0_31_18_23_i_16_n_0),
        .CO({rf_reg_r1_0_31_24_29_i_14_n_0,rf_reg_r1_0_31_24_29_i_14_n_1,rf_reg_r1_0_31_24_29_i_14_n_2,rf_reg_r1_0_31_24_29_i_14_n_3}),
        .CYINIT(1'b0),
        .DI(srca[27:24]),
        .O(data0[27:24]),
        .S({rf_reg_r1_0_31_24_29_i_21_n_0,rf_reg_r1_0_31_24_29_i_22_n_0,rf_reg_r1_0_31_24_29_i_23_n_0,rf_reg_r1_0_31_24_29_i_24_n_0}));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_24_29_i_15
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[24]),
        .I4(rd10[24]),
        .O(rf_reg_r1_0_31_24_29_i_15_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_24_29_i_16
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[27]),
        .I4(rd10[27]),
        .O(rf_reg_r1_0_31_24_29_i_16_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_24_29_i_17
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[26]),
        .I4(rd10[26]),
        .O(rf_reg_r1_0_31_24_29_i_17_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_24_29_i_18
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[29]),
        .I4(rd10[29]),
        .O(rf_reg_r1_0_31_24_29_i_18_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rf_reg_r1_0_31_24_29_i_19
       (.CI(rf_reg_r1_0_31_24_29_i_14_n_0),
        .CO({NLW_rf_reg_r1_0_31_24_29_i_19_CO_UNCONNECTED[3],rf_reg_r1_0_31_24_29_i_19_n_1,rf_reg_r1_0_31_24_29_i_19_n_2,rf_reg_r1_0_31_24_29_i_19_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,srca[30:28]}),
        .O(data0[31:28]),
        .S({rf_reg_r1_0_31_24_29_i_25_n_0,rf_reg_r1_0_31_24_29_i_26_n_0,rf_reg_r1_0_31_24_29_i_27_n_0,rf_reg_r1_0_31_24_29_i_28_n_0}));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_24_29_i_2
       (.I0(rd[23]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[24]),
        .O(wd3[23]));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_24_29_i_20
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[28]),
        .I4(rd10[28]),
        .O(rf_reg_r1_0_31_24_29_i_20_n_0));
  LUT5 #(
    .INIT(32'h07F8F8F8)) 
    rf_reg_r1_0_31_24_29_i_21
       (.I0(rd20[27]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[27]),
        .I4(rd11),
        .O(rf_reg_r1_0_31_24_29_i_21_n_0));
  LUT5 #(
    .INIT(32'h77787878)) 
    rf_reg_r1_0_31_24_29_i_22
       (.I0(rd11),
        .I1(rd10[26]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[26]),
        .O(rf_reg_r1_0_31_24_29_i_22_n_0));
  LUT5 #(
    .INIT(32'h07F8F8F8)) 
    rf_reg_r1_0_31_24_29_i_23
       (.I0(rd20[25]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[25]),
        .I4(rd11),
        .O(rf_reg_r1_0_31_24_29_i_23_n_0));
  LUT5 #(
    .INIT(32'h77787878)) 
    rf_reg_r1_0_31_24_29_i_24
       (.I0(rd11),
        .I1(rd10[24]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[24]),
        .O(rf_reg_r1_0_31_24_29_i_24_n_0));
  LUT5 #(
    .INIT(32'h07F8F8F8)) 
    rf_reg_r1_0_31_24_29_i_25
       (.I0(rd20[31]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[31]),
        .I4(rd11),
        .O(rf_reg_r1_0_31_24_29_i_25_n_0));
  LUT5 #(
    .INIT(32'h77787878)) 
    rf_reg_r1_0_31_24_29_i_26
       (.I0(rd11),
        .I1(rd10[30]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[30]),
        .O(rf_reg_r1_0_31_24_29_i_26_n_0));
  LUT5 #(
    .INIT(32'h07F8F8F8)) 
    rf_reg_r1_0_31_24_29_i_27
       (.I0(rd20[29]),
        .I1(i__carry__3_i_9_n_0),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd10[29]),
        .I4(rd11),
        .O(rf_reg_r1_0_31_24_29_i_27_n_0));
  LUT5 #(
    .INIT(32'h77787878)) 
    rf_reg_r1_0_31_24_29_i_28
       (.I0(rd11),
        .I1(rd10[28]),
        .I2(i__carry__0_i_9_n_0),
        .I3(i__carry__3_i_9_n_0),
        .I4(rd20[28]),
        .O(rf_reg_r1_0_31_24_29_i_28_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_24_29_i_3
       (.I0(rd[26]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[27]),
        .O(wd3[26]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_24_29_i_4
       (.I0(rd[25]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[26]),
        .O(wd3[25]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_24_29_i_5
       (.I0(rd[28]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[29]),
        .O(wd3[28]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_24_29_i_6
       (.I0(rd[27]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[28]),
        .O(wd3[27]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_24_29_i_7
       (.I0(rf_reg_r1_0_31_24_29_i_13_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[25]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[25]),
        .O(dataadr__0[25]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_24_29_i_8
       (.I0(rf_reg_r1_0_31_24_29_i_15_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[24]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[24]),
        .O(dataadr__0[24]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_24_29_i_9
       (.I0(rf_reg_r1_0_31_24_29_i_16_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[27]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[27]),
        .O(dataadr__0[27]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_30_31__0_i_1
       (.I0(rd[30]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[31]),
        .O(wd3[30]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_30_31__0_i_2
       (.I0(rf_reg_r1_0_31_30_31__0_i_3_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[31]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[31]),
        .O(dataadr__0[31]));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_30_31__0_i_3
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(\q_reg[3]_3 [1]),
        .I4(rd10[31]),
        .O(rf_reg_r1_0_31_30_31__0_i_3_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_30_31_i_1
       (.I0(rd[29]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[30]),
        .O(wd3[29]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_30_31_i_2
       (.I0(rf_reg_r1_0_31_30_31_i_3_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[30]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[30]),
        .O(dataadr__0[30]));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_30_31_i_3
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(\q_reg[3]_3 [0]),
        .I4(rd10[30]),
        .O(rf_reg_r1_0_31_30_31_i_3_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_6_11_i_1
       (.I0(rd[6]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr[2]),
        .O(wd3[6]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_6_11_i_10
       (.I0(rf_reg_r1_0_31_6_11_i_15_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[10]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[10]),
        .O(dataadr__0[10]));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_6_11_i_11
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[9]),
        .I4(rd10[9]),
        .O(rf_reg_r1_0_31_6_11_i_11_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rf_reg_r1_0_31_6_11_i_12
       (.CI(RAM_reg_0_63_0_0_i_15_n_0),
        .CO({rf_reg_r1_0_31_6_11_i_12_n_0,rf_reg_r1_0_31_6_11_i_12_n_1,rf_reg_r1_0_31_6_11_i_12_n_2,rf_reg_r1_0_31_6_11_i_12_n_3}),
        .CYINIT(1'b0),
        .DI(srca[11:8]),
        .O(data0[11:8]),
        .S({rf_reg_r1_0_31_6_11_i_16_n_0,rf_reg_r1_0_31_6_11_i_17_n_0,rf_reg_r1_0_31_6_11_i_18_n_0,rf_reg_r1_0_31_6_11_i_19_n_0}));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_6_11_i_13
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[8]),
        .I4(rd10[8]),
        .O(rf_reg_r1_0_31_6_11_i_13_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_6_11_i_14
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__1[11]),
        .I4(rd10[11]),
        .O(rf_reg_r1_0_31_6_11_i_14_n_0));
  LUT5 #(
    .INIT(32'hFEAACC00)) 
    rf_reg_r1_0_31_6_11_i_15
       (.I0(RAM_reg_0_63_0_0_i_19_n_0),
        .I1(RAM_reg_0_63_0_0_i_19_n_0),
        .I2(RAM_reg_0_63_0_0_i_20_n_0),
        .I3(srcb__0[10]),
        .I4(rd10[10]),
        .O(rf_reg_r1_0_31_6_11_i_15_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    rf_reg_r1_0_31_6_11_i_16
       (.I0(rd11),
        .I1(rd10[11]),
        .I2(srcb__1[11]),
        .O(rf_reg_r1_0_31_6_11_i_16_n_0));
  LUT6 #(
    .INIT(64'h7878787877787878)) 
    rf_reg_r1_0_31_6_11_i_17
       (.I0(rd11),
        .I1(rd10[10]),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd20[10]),
        .I4(rd21),
        .I5(alusrc),
        .O(rf_reg_r1_0_31_6_11_i_17_n_0));
  LUT6 #(
    .INIT(64'h00BFFF40FF40FF40)) 
    rf_reg_r1_0_31_6_11_i_18
       (.I0(alusrc),
        .I1(rd21),
        .I2(rd20[9]),
        .I3(i__carry__0_i_9_n_0),
        .I4(rd10[9]),
        .I5(rd11),
        .O(rf_reg_r1_0_31_6_11_i_18_n_0));
  LUT6 #(
    .INIT(64'h7878787877787878)) 
    rf_reg_r1_0_31_6_11_i_19
       (.I0(rd11),
        .I1(rd10[8]),
        .I2(i__carry__0_i_9_n_0),
        .I3(rd20[8]),
        .I4(rd21),
        .I5(alusrc),
        .O(rf_reg_r1_0_31_6_11_i_19_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_6_11_i_2
       (.I0(rd[5]),
        .I1(\q_reg[3]_0 ),
        .I2(\q_reg[2]_2 ),
        .O(wd3[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_6_11_i_3
       (.I0(rd[8]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[9]),
        .O(wd3[8]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_6_11_i_4
       (.I0(rd[7]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[8]),
        .O(wd3[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_6_11_i_5
       (.I0(rd[10]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[11]),
        .O(wd3[10]));
  LUT3 #(
    .INIT(8'hB8)) 
    rf_reg_r1_0_31_6_11_i_6
       (.I0(rd[9]),
        .I1(\q_reg[3]_0 ),
        .I2(dataadr__0[10]),
        .O(wd3[9]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_6_11_i_7
       (.I0(rf_reg_r1_0_31_6_11_i_11_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[9]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[9]),
        .O(dataadr__0[9]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_6_11_i_8
       (.I0(rf_reg_r1_0_31_6_11_i_13_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[8]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[8]),
        .O(dataadr__0[8]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    rf_reg_r1_0_31_6_11_i_9
       (.I0(rf_reg_r1_0_31_6_11_i_14_n_0),
        .I1(RAM_reg_0_63_0_0_i_10_n_0),
        .I2(data0[11]),
        .I3(RAM_reg_0_63_0_0_i_12_n_0),
        .I4(data1[11]),
        .O(dataadr__0[11]));
  LUT5 #(
    .INIT(32'h000065E4)) 
    rf_reg_r2_0_31_0_5_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[4]),
        .O(\q_reg[5]_0 [1]));
  LUT5 #(
    .INIT(32'h0037FFA5)) 
    rf_reg_r2_0_31_0_5_i_2
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[4]),
        .I4(Q[1]),
        .O(ADDRC));
  LUT5 #(
    .INIT(32'h00002B50)) 
    rf_reg_r2_0_31_0_5_i_3
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(Q[4]),
        .O(\q_reg[5]_0 [0]));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    success_led_i_1
       (.I0(success_led_i_3_n_0),
        .I1(\q_reg[2]_0 ),
        .I2(success_led_i_4_n_0),
        .I3(success_led_i_5_n_0),
        .I4(success_led_i_6_n_0),
        .I5(success_led_i_7_n_0),
        .O(\q_reg[3]_2 ));
  LUT3 #(
    .INIT(8'hFE)) 
    success_led_i_10
       (.I0(\q_reg[2]_3 ),
        .I1(dataadr[2]),
        .I2(dataadr[1]),
        .O(success_led_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    success_led_i_11
       (.I0(dataadr__0[21]),
        .I1(dataadr__0[22]),
        .I2(dataadr__0[23]),
        .I3(dataadr__0[24]),
        .O(success_led_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    success_led_i_12
       (.I0(dataadr__0[25]),
        .I1(dataadr__0[26]),
        .I2(dataadr__0[27]),
        .I3(dataadr__0[28]),
        .O(success_led_i_12_n_0));
  LUT4 #(
    .INIT(16'h00A2)) 
    success_led_i_13
       (.I0(success_led_i_14_n_0),
        .I1(rd21),
        .I2(fail_led_i_3_0),
        .I3(dataadr__0[16]),
        .O(success_led_i_13_n_0));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    success_led_i_14
       (.I0(wd[3]),
        .I1(wd[1]),
        .I2(wd[0]),
        .I3(success_led_i_13_0),
        .I4(success_led_i_13_1),
        .I5(success_led_i_13_2),
        .O(success_led_i_14_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    success_led_i_2
       (.I0(\q_reg[2]_2 ),
        .I1(\q_reg[2]_1 ),
        .O(success_led0));
  LUT5 #(
    .INIT(32'h54004400)) 
    success_led_i_3
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .O(success_led_i_3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h8)) 
    success_led_i_4
       (.I0(\q_reg[2]_1 ),
        .I1(\q_reg[2]_2 ),
        .O(success_led_i_4_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    success_led_i_5
       (.I0(success_led_i_8_n_0),
        .I1(success_led_i_9_n_0),
        .I2(dataadr__0[0]),
        .I3(dataadr[0]),
        .I4(success_led_i_10_n_0),
        .O(success_led_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    success_led_i_6
       (.I0(success_led_i_11_n_0),
        .I1(success_led_i_12_n_0),
        .I2(dataadr__0[30]),
        .I3(dataadr__0[31]),
        .I4(dataadr__0[29]),
        .O(success_led_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h00010000)) 
    success_led_i_7
       (.I0(dataadr__0[20]),
        .I1(dataadr__0[19]),
        .I2(dataadr__0[18]),
        .I3(dataadr__0[17]),
        .I4(success_led_i_13_n_0),
        .O(success_led_i_7_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    success_led_i_8
       (.I0(dataadr__0[10]),
        .I1(dataadr__0[11]),
        .I2(dataadr__0[8]),
        .I3(dataadr__0[9]),
        .O(success_led_i_8_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    success_led_i_9
       (.I0(dataadr__0[14]),
        .I1(dataadr__0[15]),
        .I2(dataadr__0[12]),
        .I3(dataadr__0[13]),
        .O(success_led_i_9_n_0));
  LUT5 #(
    .INIT(32'hDFFF2000)) 
    y_carry__0_i_1
       (.I0(instr[4]),
        .I1(success_led_i_5_n_0),
        .I2(y_carry_i_5_n_0),
        .I3(fail_led_i_4_n_0),
        .I4(d0[4]),
        .O(\q_reg[4]_0 [1]));
  LUT5 #(
    .INIT(32'hA6AAAAAA)) 
    y_carry__0_i_2
       (.I0(d0[3]),
        .I1(instr[3]),
        .I2(success_led_i_5_n_0),
        .I3(y_carry_i_5_n_0),
        .I4(fail_led_i_4_n_0),
        .O(\q_reg[4]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hFF80F090)) 
    y_carry__0_i_3
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[4]),
        .I4(Q[0]),
        .O(instr[4]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hA0F0B0A4)) 
    y_carry__0_i_4
       (.I0(Q[4]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(instr[3]));
  LUT1 #(
    .INIT(2'h1)) 
    y_carry_i_1
       (.I0(Q[0]),
        .O(\q_reg[2]_4 ));
  LUT5 #(
    .INIT(32'hA6AAAAAA)) 
    y_carry_i_1__0
       (.I0(d0[2]),
        .I1(instr[2]),
        .I2(success_led_i_5_n_0),
        .I3(y_carry_i_5_n_0),
        .I4(fail_led_i_4_n_0),
        .O(S[2]));
  LUT5 #(
    .INIT(32'hA6AAAAAA)) 
    y_carry_i_2
       (.I0(d0[1]),
        .I1(instr[1]),
        .I2(success_led_i_5_n_0),
        .I3(y_carry_i_5_n_0),
        .I4(fail_led_i_4_n_0),
        .O(S[1]));
  LUT5 #(
    .INIT(32'hA6AAAAAA)) 
    y_carry_i_3
       (.I0(d0[0]),
        .I1(instr[0]),
        .I2(success_led_i_5_n_0),
        .I3(y_carry_i_5_n_0),
        .I4(fail_led_i_4_n_0),
        .O(S[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hFF19F013)) 
    y_carry_i_4
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[4]),
        .I4(Q[0]),
        .O(instr[2]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h0100)) 
    y_carry_i_5
       (.I0(\q_reg[2]_1 ),
        .I1(\q_reg[2]_0 ),
        .I2(\q_reg[2]_2 ),
        .I3(instr[28]),
        .O(y_carry_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hA1F0B0B0)) 
    y_carry_i_6
       (.I0(Q[4]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(instr[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hF090FF15)) 
    y_carry_i_7
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[4]),
        .I4(Q[0]),
        .O(instr[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hA0B0A1A0)) 
    y_carry_i_8
       (.I0(Q[4]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(instr[28]));
endmodule

module mips
   (\q_reg[3] ,
    \q_reg[2] ,
    \q_reg[3]_0 ,
    dataadr,
    fail_led0,
    \q_reg[3]_1 ,
    memwrite,
    wd,
    success_led0,
    clk_IBUF_BUFG,
    i__carry__0_i_4,
    rd,
    AR);
  output \q_reg[3] ;
  output [0:0]\q_reg[2] ;
  output \q_reg[3]_0 ;
  output [5:0]dataadr;
  output fail_led0;
  output \q_reg[3]_1 ;
  output memwrite;
  output [31:0]wd;
  output success_led0;
  input clk_IBUF_BUFG;
  input [0:0]i__carry__0_i_4;
  input [30:0]rd;
  input [0:0]AR;

  wire [0:0]AR;
  wire clk_IBUF_BUFG;
  wire [5:0]dataadr;
  wire fail_led0;
  wire [0:0]i__carry__0_i_4;
  wire memwrite;
  wire [0:0]\q_reg[2] ;
  wire \q_reg[3] ;
  wire \q_reg[3]_0 ;
  wire \q_reg[3]_1 ;
  wire [30:0]rd;
  wire success_led0;
  wire [31:0]wd;

  datapath dp
       (.AR(AR),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .dataadr({dataadr[5],dataadr[3],dataadr[1]}),
        .fail_led0(fail_led0),
        .i__carry__0_i_4(i__carry__0_i_4),
        .memwrite(memwrite),
        .\q_reg[2] (dataadr[0]),
        .\q_reg[2]_0 (dataadr[2]),
        .\q_reg[2]_1 (dataadr[4]),
        .\q_reg[2]_2 (\q_reg[2] ),
        .\q_reg[3] (\q_reg[3] ),
        .\q_reg[3]_0 (\q_reg[3]_0 ),
        .\q_reg[3]_1 (\q_reg[3]_1 ),
        .rd(rd),
        .success_led0(success_led0),
        .wd(wd));
endmodule

module regfile
   (rd10,
    rd20,
    \q_reg[3] ,
    \q_reg[6] ,
    \q_reg[6]_0 ,
    \q_reg[6]_1 ,
    success_led_i_20_0,
    clk_IBUF_BUFG,
    wd3,
    regwrite,
    wa3,
    i__carry__6_i_4,
    ADDRC,
    aluout2_carry__2,
    rd11,
    rd21,
    i__carry__0_i_4);
  output [31:0]rd10;
  output [31:0]rd20;
  output [0:0]\q_reg[3] ;
  output \q_reg[6] ;
  output \q_reg[6]_0 ;
  output \q_reg[6]_1 ;
  output success_led_i_20_0;
  input clk_IBUF_BUFG;
  input [30:0]wd3;
  input regwrite;
  input [2:0]wa3;
  input [4:0]i__carry__6_i_4;
  input [0:0]ADDRC;
  input [1:0]aluout2_carry__2;
  input rd11;
  input rd21;
  input [0:0]i__carry__0_i_4;

  wire [0:0]ADDRC;
  wire [1:0]aluout2_carry__2;
  wire clk_IBUF_BUFG;
  wire [0:0]i__carry__0_i_4;
  wire [4:0]i__carry__6_i_4;
  wire [0:0]\q_reg[3] ;
  wire \q_reg[6] ;
  wire \q_reg[6]_0 ;
  wire \q_reg[6]_1 ;
  wire [31:0]rd10;
  wire rd11;
  wire [31:0]rd20;
  wire rd21;
  wire regwrite;
  wire success_led_i_19_n_0;
  wire success_led_i_20_0;
  wire success_led_i_20_n_0;
  wire success_led_i_21_n_0;
  wire [2:0]wa3;
  wire [30:0]wd3;
  wire [1:0]NLW_rf_reg_r1_0_31_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_rf_reg_r1_0_31_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_rf_reg_r1_0_31_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_rf_reg_r1_0_31_24_29_DOD_UNCONNECTED;
  wire NLW_rf_reg_r1_0_31_30_31_SPO_UNCONNECTED;
  wire NLW_rf_reg_r1_0_31_30_31__0_SPO_UNCONNECTED;
  wire [1:0]NLW_rf_reg_r1_0_31_6_11_DOD_UNCONNECTED;
  wire [1:0]NLW_rf_reg_r2_0_31_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_rf_reg_r2_0_31_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_rf_reg_r2_0_31_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_rf_reg_r2_0_31_24_29_DOD_UNCONNECTED;
  wire NLW_rf_reg_r2_0_31_30_31_SPO_UNCONNECTED;
  wire NLW_rf_reg_r2_0_31_30_31__0_SPO_UNCONNECTED;
  wire [1:0]NLW_rf_reg_r2_0_31_6_11_DOD_UNCONNECTED;

  LUT5 #(
    .INIT(32'h20F2FAFA)) 
    aluout2_carry__2_i_1
       (.I0(aluout2_carry__2[0]),
        .I1(rd10[30]),
        .I2(aluout2_carry__2[1]),
        .I3(rd10[31]),
        .I4(rd11),
        .O(\q_reg[3] ));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r1_0_31_0_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    rf_reg_r1_0_31_0_5
       (.ADDRA({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRB({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRC({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRD({1'b0,1'b0,wa3}),
        .DIA({i__carry__0_i_4,wd3[0]}),
        .DIB(wd3[2:1]),
        .DIC(wd3[4:3]),
        .DID({1'b0,1'b0}),
        .DOA(rd10[1:0]),
        .DOB(rd10[3:2]),
        .DOC(rd10[5:4]),
        .DOD(NLW_rf_reg_r1_0_31_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r1_0_31_12_17" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    rf_reg_r1_0_31_12_17
       (.ADDRA({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRB({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRC({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRD({1'b0,1'b0,wa3}),
        .DIA(wd3[12:11]),
        .DIB(wd3[14:13]),
        .DIC(wd3[16:15]),
        .DID({1'b0,1'b0}),
        .DOA(rd10[13:12]),
        .DOB(rd10[15:14]),
        .DOC(rd10[17:16]),
        .DOD(NLW_rf_reg_r1_0_31_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r1_0_31_18_23" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    rf_reg_r1_0_31_18_23
       (.ADDRA({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRB({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRC({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRD({1'b0,1'b0,wa3}),
        .DIA(wd3[18:17]),
        .DIB(wd3[20:19]),
        .DIC(wd3[22:21]),
        .DID({1'b0,1'b0}),
        .DOA(rd10[19:18]),
        .DOB(rd10[21:20]),
        .DOC(rd10[23:22]),
        .DOD(NLW_rf_reg_r1_0_31_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r1_0_31_24_29" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    rf_reg_r1_0_31_24_29
       (.ADDRA({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRB({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRC({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRD({1'b0,1'b0,wa3}),
        .DIA(wd3[24:23]),
        .DIB(wd3[26:25]),
        .DIC(wd3[28:27]),
        .DID({1'b0,1'b0}),
        .DOA(rd10[25:24]),
        .DOB(rd10[27:26]),
        .DOC(rd10[29:28]),
        .DOD(NLW_rf_reg_r1_0_31_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r1_0_31_30_31" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "31" *) 
  RAM32X1D #(
    .INIT(32'h00000000)) 
    rf_reg_r1_0_31_30_31
       (.A0(wa3[0]),
        .A1(wa3[1]),
        .A2(wa3[2]),
        .A3(1'b0),
        .A4(1'b0),
        .D(wd3[29]),
        .DPO(rd10[30]),
        .DPRA0(i__carry__6_i_4[2]),
        .DPRA1(i__carry__6_i_4[3]),
        .DPRA2(i__carry__6_i_4[4]),
        .DPRA3(1'b0),
        .DPRA4(1'b0),
        .SPO(NLW_rf_reg_r1_0_31_30_31_SPO_UNCONNECTED),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r1_0_31_30_31" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "31" *) 
  RAM32X1D #(
    .INIT(32'h00000000)) 
    rf_reg_r1_0_31_30_31__0
       (.A0(wa3[0]),
        .A1(wa3[1]),
        .A2(wa3[2]),
        .A3(1'b0),
        .A4(1'b0),
        .D(wd3[30]),
        .DPO(rd10[31]),
        .DPRA0(i__carry__6_i_4[2]),
        .DPRA1(i__carry__6_i_4[3]),
        .DPRA2(i__carry__6_i_4[4]),
        .DPRA3(1'b0),
        .DPRA4(1'b0),
        .SPO(NLW_rf_reg_r1_0_31_30_31__0_SPO_UNCONNECTED),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r1_0_31_6_11" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    rf_reg_r1_0_31_6_11
       (.ADDRA({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRB({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRC({1'b0,1'b0,i__carry__6_i_4[4:2]}),
        .ADDRD({1'b0,1'b0,wa3}),
        .DIA(wd3[6:5]),
        .DIB(wd3[8:7]),
        .DIC(wd3[10:9]),
        .DID({1'b0,1'b0}),
        .DOA(rd10[7:6]),
        .DOB(rd10[9:8]),
        .DOC(rd10[11:10]),
        .DOD(NLW_rf_reg_r1_0_31_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r2_0_31_0_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    rf_reg_r2_0_31_0_5
       (.ADDRA({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRB({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRC({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRD({1'b0,1'b0,wa3}),
        .DIA({i__carry__0_i_4,wd3[0]}),
        .DIB(wd3[2:1]),
        .DIC(wd3[4:3]),
        .DID({1'b0,1'b0}),
        .DOA(rd20[1:0]),
        .DOB(rd20[3:2]),
        .DOC(rd20[5:4]),
        .DOD(NLW_rf_reg_r2_0_31_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r2_0_31_12_17" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    rf_reg_r2_0_31_12_17
       (.ADDRA({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRB({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRC({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRD({1'b0,1'b0,wa3}),
        .DIA(wd3[12:11]),
        .DIB(wd3[14:13]),
        .DIC(wd3[16:15]),
        .DID({1'b0,1'b0}),
        .DOA(rd20[13:12]),
        .DOB(rd20[15:14]),
        .DOC(rd20[17:16]),
        .DOD(NLW_rf_reg_r2_0_31_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r2_0_31_18_23" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    rf_reg_r2_0_31_18_23
       (.ADDRA({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRB({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRC({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRD({1'b0,1'b0,wa3}),
        .DIA(wd3[18:17]),
        .DIB(wd3[20:19]),
        .DIC(wd3[22:21]),
        .DID({1'b0,1'b0}),
        .DOA(rd20[19:18]),
        .DOB(rd20[21:20]),
        .DOC(rd20[23:22]),
        .DOD(NLW_rf_reg_r2_0_31_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r2_0_31_24_29" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    rf_reg_r2_0_31_24_29
       (.ADDRA({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRB({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRC({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRD({1'b0,1'b0,wa3}),
        .DIA(wd3[24:23]),
        .DIB(wd3[26:25]),
        .DIC(wd3[28:27]),
        .DID({1'b0,1'b0}),
        .DOA(rd20[25:24]),
        .DOB(rd20[27:26]),
        .DOC(rd20[29:28]),
        .DOD(NLW_rf_reg_r2_0_31_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r2_0_31_30_31" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "31" *) 
  RAM32X1D #(
    .INIT(32'h00000000)) 
    rf_reg_r2_0_31_30_31
       (.A0(wa3[0]),
        .A1(wa3[1]),
        .A2(wa3[2]),
        .A3(1'b0),
        .A4(1'b0),
        .D(wd3[29]),
        .DPO(rd20[30]),
        .DPRA0(i__carry__6_i_4[0]),
        .DPRA1(ADDRC),
        .DPRA2(i__carry__6_i_4[1]),
        .DPRA3(1'b0),
        .DPRA4(1'b0),
        .SPO(NLW_rf_reg_r2_0_31_30_31_SPO_UNCONNECTED),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r2_0_31_30_31" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "31" *) 
  RAM32X1D #(
    .INIT(32'h00000000)) 
    rf_reg_r2_0_31_30_31__0
       (.A0(wa3[0]),
        .A1(wa3[1]),
        .A2(wa3[2]),
        .A3(1'b0),
        .A4(1'b0),
        .D(wd3[30]),
        .DPO(rd20[31]),
        .DPRA0(i__carry__6_i_4[0]),
        .DPRA1(ADDRC),
        .DPRA2(i__carry__6_i_4[1]),
        .DPRA3(1'b0),
        .DPRA4(1'b0),
        .SPO(NLW_rf_reg_r2_0_31_30_31__0_SPO_UNCONNECTED),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "1024" *) 
  (* RTL_RAM_NAME = "mips/dp/rf/rf_reg_r2_0_31_6_11" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    rf_reg_r2_0_31_6_11
       (.ADDRA({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRB({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRC({1'b0,1'b0,i__carry__6_i_4[1],ADDRC,i__carry__6_i_4[0]}),
        .ADDRD({1'b0,1'b0,wa3}),
        .DIA(wd3[6:5]),
        .DIB(wd3[8:7]),
        .DIC(wd3[10:9]),
        .DID({1'b0,1'b0}),
        .DOA(rd20[7:6]),
        .DOB(rd20[9:8]),
        .DOC(rd20[11:10]),
        .DOD(NLW_rf_reg_r2_0_31_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(clk_IBUF_BUFG),
        .WE(regwrite));
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    success_led_i_15
       (.I0(success_led_i_19_n_0),
        .I1(rd20[17]),
        .I2(rd20[16]),
        .I3(rd20[19]),
        .I4(rd20[18]),
        .I5(success_led_i_20_n_0),
        .O(success_led_i_20_0));
  LUT5 #(
    .INIT(32'h0F0F0F1F)) 
    success_led_i_16
       (.I0(rd20[7]),
        .I1(rd20[6]),
        .I2(rd21),
        .I3(rd20[5]),
        .I4(rd20[4]),
        .O(\q_reg[6]_0 ));
  LUT5 #(
    .INIT(32'h0F0F0F1F)) 
    success_led_i_17
       (.I0(rd20[15]),
        .I1(rd20[13]),
        .I2(rd21),
        .I3(rd20[11]),
        .I4(rd20[9]),
        .O(\q_reg[6]_1 ));
  LUT6 #(
    .INIT(64'h0001000000000000)) 
    success_led_i_18
       (.I0(rd20[8]),
        .I1(rd20[10]),
        .I2(rd20[12]),
        .I3(rd20[14]),
        .I4(rd20[2]),
        .I5(rd21),
        .O(\q_reg[6] ));
  LUT4 #(
    .INIT(16'h0001)) 
    success_led_i_19
       (.I0(rd20[23]),
        .I1(rd20[22]),
        .I2(rd20[21]),
        .I3(rd20[20]),
        .O(success_led_i_19_n_0));
  LUT5 #(
    .INIT(32'h00010000)) 
    success_led_i_20
       (.I0(rd20[28]),
        .I1(rd20[29]),
        .I2(rd20[30]),
        .I3(rd20[31]),
        .I4(success_led_i_21_n_0),
        .O(success_led_i_20_n_0));
  LUT4 #(
    .INIT(16'h0001)) 
    success_led_i_21
       (.I0(rd20[27]),
        .I1(rd20[26]),
        .I2(rd20[25]),
        .I3(rd20[24]),
        .O(success_led_i_21_n_0));
endmodule

(* NotValidForBitStream *)
module top
   (clk,
    reset,
    success_led,
    fail_led);
  input clk;
  input reset;
  output success_led;
  output fail_led;

  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire [7:2]dataadr;
  wire [1:1]dataadr__0;
  wire dmem_n_1;
  wire dmem_n_10;
  wire dmem_n_11;
  wire dmem_n_12;
  wire dmem_n_13;
  wire dmem_n_14;
  wire dmem_n_15;
  wire dmem_n_16;
  wire dmem_n_17;
  wire dmem_n_18;
  wire dmem_n_19;
  wire dmem_n_2;
  wire dmem_n_20;
  wire dmem_n_21;
  wire dmem_n_22;
  wire dmem_n_23;
  wire dmem_n_24;
  wire dmem_n_25;
  wire dmem_n_26;
  wire dmem_n_27;
  wire dmem_n_28;
  wire dmem_n_29;
  wire dmem_n_3;
  wire dmem_n_30;
  wire dmem_n_31;
  wire dmem_n_4;
  wire dmem_n_5;
  wire dmem_n_6;
  wire dmem_n_7;
  wire dmem_n_8;
  wire dmem_n_9;
  wire fail_led;
  wire fail_led0;
  wire fail_led_OBUF;
  wire memwrite;
  wire mips_n_0;
  wire mips_n_10;
  wire mips_n_2;
  wire reset;
  wire reset_IBUF;
  wire success_led;
  wire success_led0;
  wire success_led_OBUF;
  wire [1:1]wd3;
  wire [31:0]writedata;

  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  dmem dmem
       (.clk_IBUF_BUFG(clk_IBUF_BUFG),
        .dataadr(dataadr),
        .dataadr__0(dataadr__0),
        .memwrite(memwrite),
        .rd({dmem_n_1,dmem_n_2,dmem_n_3,dmem_n_4,dmem_n_5,dmem_n_6,dmem_n_7,dmem_n_8,dmem_n_9,dmem_n_10,dmem_n_11,dmem_n_12,dmem_n_13,dmem_n_14,dmem_n_15,dmem_n_16,dmem_n_17,dmem_n_18,dmem_n_19,dmem_n_20,dmem_n_21,dmem_n_22,dmem_n_23,dmem_n_24,dmem_n_25,dmem_n_26,dmem_n_27,dmem_n_28,dmem_n_29,dmem_n_30,dmem_n_31}),
        .rf_reg_r1_0_31_0_5(mips_n_0),
        .wd(writedata),
        .wd3(wd3));
  OBUF fail_led_OBUF_inst
       (.I(fail_led_OBUF),
        .O(fail_led));
  FDCE #(
    .INIT(1'b0)) 
    fail_led_reg
       (.C(clk_IBUF_BUFG),
        .CE(mips_n_2),
        .CLR(reset_IBUF),
        .D(fail_led0),
        .Q(fail_led_OBUF));
  mips mips
       (.AR(reset_IBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .dataadr(dataadr),
        .fail_led0(fail_led0),
        .i__carry__0_i_4(wd3),
        .memwrite(memwrite),
        .\q_reg[2] (dataadr__0),
        .\q_reg[3] (mips_n_0),
        .\q_reg[3]_0 (mips_n_2),
        .\q_reg[3]_1 (mips_n_10),
        .rd({dmem_n_1,dmem_n_2,dmem_n_3,dmem_n_4,dmem_n_5,dmem_n_6,dmem_n_7,dmem_n_8,dmem_n_9,dmem_n_10,dmem_n_11,dmem_n_12,dmem_n_13,dmem_n_14,dmem_n_15,dmem_n_16,dmem_n_17,dmem_n_18,dmem_n_19,dmem_n_20,dmem_n_21,dmem_n_22,dmem_n_23,dmem_n_24,dmem_n_25,dmem_n_26,dmem_n_27,dmem_n_28,dmem_n_29,dmem_n_30,dmem_n_31}),
        .success_led0(success_led0),
        .wd(writedata));
  IBUF reset_IBUF_inst
       (.I(reset),
        .O(reset_IBUF));
  OBUF success_led_OBUF_inst
       (.I(success_led_OBUF),
        .O(success_led));
  FDCE #(
    .INIT(1'b0)) 
    success_led_reg
       (.C(clk_IBUF_BUFG),
        .CE(mips_n_10),
        .CLR(reset_IBUF),
        .D(success_led0),
        .Q(success_led_OBUF));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
