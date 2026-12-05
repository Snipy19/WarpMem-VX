// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Wed Dec  2 04:31:31 2026
// Host        : SNiPY running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim C:/UVM/GPU_Memory_Vivado/reports/v9/banked_memory_funcsim.v
// Design      : banked_memory
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* ECO_CHECKSUM = "134ed0d4" *) (* MUTATION = "0" *) (* POWER_OPT_BRAM_CDC = "0" *) 
(* POWER_OPT_BRAM_SR_ADDR = "0" *) (* POWER_OPT_LOOPED_NET_PERCENTAGE = "0" *) 
(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module banked_memory
   (clk,
    rst_n,
    valid,
    wr,
    \addr[3] ,
    \addr[2] ,
    \addr[1] ,
    \addr[0] ,
    \wdata[3] ,
    \wdata[2] ,
    \wdata[1] ,
    \wdata[0] ,
    \strb[3] ,
    \strb[2] ,
    \strb[1] ,
    \strb[0] ,
    ready,
    rvalid,
    rready,
    \rdata[3] ,
    \rdata[2] ,
    \rdata[1] ,
    \rdata[0] ,
    error);
  input clk;
  input rst_n;
  input [3:0]valid;
  input [3:0]wr;
  input [31:0]\addr[3] ;
  input [31:0]\addr[2] ;
  input [31:0]\addr[1] ;
  input [31:0]\addr[0] ;
  input [31:0]\wdata[3] ;
  input [31:0]\wdata[2] ;
  input [31:0]\wdata[1] ;
  input [31:0]\wdata[0] ;
  input [3:0]\strb[3] ;
  input [3:0]\strb[2] ;
  input [3:0]\strb[1] ;
  input [3:0]\strb[0] ;
  output [3:0]ready;
  output [3:0]rvalid;
  input [3:0]rready;
  output [31:0]\rdata[3] ;
  output [31:0]\rdata[2] ;
  output [31:0]\rdata[1] ;
  output [31:0]\rdata[0] ;
  output [3:0]error;

  wire [31:0]\addr[0] ;
  wire [31:0]\addr[1] ;
  wire [31:0]\addr[2] ;
  wire [31:0]\addr[3] ;
  wire \banks[0].ram_n_1 ;
  wire \banks[0].ram_n_2 ;
  wire \banks[0].ram_n_3 ;
  wire \banks[0].rr[0][0]_i_1_n_0 ;
  wire \banks[0].rr[0][1]_i_1_n_0 ;
  wire [1:0]\banks[0].rr_reg[0] ;
  wire \banks[1].ram_n_0 ;
  wire \banks[1].ram_n_1 ;
  wire \banks[1].ram_n_2 ;
  wire \banks[1].ram_n_3 ;
  wire \banks[1].rr[1][0]_i_1_n_0 ;
  wire \banks[1].rr[1][1]_i_1_n_0 ;
  wire [1:0]\banks[1].rr_reg[1] ;
  wire \banks[2].ram_n_0 ;
  wire \banks[2].ram_n_1 ;
  wire \banks[2].ram_n_2 ;
  wire \banks[2].ram_n_3 ;
  wire \banks[2].rr[2][0]_i_1_n_0 ;
  wire \banks[2].rr[2][1]_i_1_n_0 ;
  wire [1:0]\banks[2].rr_reg[2] ;
  wire \banks[3].ram_n_0 ;
  wire \banks[3].ram_n_1 ;
  wire \banks[3].ram_n_100 ;
  wire \banks[3].ram_n_101 ;
  wire \banks[3].ram_n_102 ;
  wire \banks[3].ram_n_103 ;
  wire \banks[3].ram_n_104 ;
  wire \banks[3].ram_n_105 ;
  wire \banks[3].ram_n_106 ;
  wire \banks[3].ram_n_107 ;
  wire \banks[3].ram_n_108 ;
  wire \banks[3].ram_n_109 ;
  wire \banks[3].ram_n_110 ;
  wire \banks[3].ram_n_111 ;
  wire \banks[3].ram_n_112 ;
  wire \banks[3].ram_n_113 ;
  wire \banks[3].ram_n_114 ;
  wire \banks[3].ram_n_115 ;
  wire \banks[3].ram_n_116 ;
  wire \banks[3].ram_n_117 ;
  wire \banks[3].ram_n_118 ;
  wire \banks[3].ram_n_119 ;
  wire \banks[3].ram_n_120 ;
  wire \banks[3].ram_n_121 ;
  wire \banks[3].ram_n_122 ;
  wire \banks[3].ram_n_123 ;
  wire \banks[3].ram_n_124 ;
  wire \banks[3].ram_n_125 ;
  wire \banks[3].ram_n_126 ;
  wire \banks[3].ram_n_127 ;
  wire \banks[3].ram_n_128 ;
  wire \banks[3].ram_n_129 ;
  wire \banks[3].ram_n_130 ;
  wire \banks[3].ram_n_131 ;
  wire \banks[3].ram_n_2 ;
  wire \banks[3].ram_n_3 ;
  wire \banks[3].ram_n_36 ;
  wire \banks[3].ram_n_37 ;
  wire \banks[3].ram_n_38 ;
  wire \banks[3].ram_n_39 ;
  wire \banks[3].ram_n_40 ;
  wire \banks[3].ram_n_41 ;
  wire \banks[3].ram_n_42 ;
  wire \banks[3].ram_n_43 ;
  wire \banks[3].ram_n_44 ;
  wire \banks[3].ram_n_45 ;
  wire \banks[3].ram_n_46 ;
  wire \banks[3].ram_n_47 ;
  wire \banks[3].ram_n_48 ;
  wire \banks[3].ram_n_49 ;
  wire \banks[3].ram_n_50 ;
  wire \banks[3].ram_n_51 ;
  wire \banks[3].ram_n_52 ;
  wire \banks[3].ram_n_53 ;
  wire \banks[3].ram_n_54 ;
  wire \banks[3].ram_n_55 ;
  wire \banks[3].ram_n_56 ;
  wire \banks[3].ram_n_57 ;
  wire \banks[3].ram_n_58 ;
  wire \banks[3].ram_n_59 ;
  wire \banks[3].ram_n_60 ;
  wire \banks[3].ram_n_61 ;
  wire \banks[3].ram_n_62 ;
  wire \banks[3].ram_n_63 ;
  wire \banks[3].ram_n_64 ;
  wire \banks[3].ram_n_65 ;
  wire \banks[3].ram_n_66 ;
  wire \banks[3].ram_n_67 ;
  wire \banks[3].ram_n_68 ;
  wire \banks[3].ram_n_69 ;
  wire \banks[3].ram_n_70 ;
  wire \banks[3].ram_n_71 ;
  wire \banks[3].ram_n_72 ;
  wire \banks[3].ram_n_73 ;
  wire \banks[3].ram_n_74 ;
  wire \banks[3].ram_n_75 ;
  wire \banks[3].ram_n_76 ;
  wire \banks[3].ram_n_77 ;
  wire \banks[3].ram_n_78 ;
  wire \banks[3].ram_n_79 ;
  wire \banks[3].ram_n_80 ;
  wire \banks[3].ram_n_81 ;
  wire \banks[3].ram_n_82 ;
  wire \banks[3].ram_n_83 ;
  wire \banks[3].ram_n_84 ;
  wire \banks[3].ram_n_85 ;
  wire \banks[3].ram_n_86 ;
  wire \banks[3].ram_n_87 ;
  wire \banks[3].ram_n_88 ;
  wire \banks[3].ram_n_89 ;
  wire \banks[3].ram_n_90 ;
  wire \banks[3].ram_n_91 ;
  wire \banks[3].ram_n_92 ;
  wire \banks[3].ram_n_93 ;
  wire \banks[3].ram_n_94 ;
  wire \banks[3].ram_n_95 ;
  wire \banks[3].ram_n_96 ;
  wire \banks[3].ram_n_97 ;
  wire \banks[3].ram_n_98 ;
  wire \banks[3].ram_n_99 ;
  wire \banks[3].rr[3][0]_i_1_n_0 ;
  wire \banks[3].rr[3][1]_i_1_n_0 ;
  wire [1:0]\banks[3].rr_reg[3] ;
  wire \banks[4].ram_n_0 ;
  wire \banks[4].ram_n_1 ;
  wire \banks[4].ram_n_2 ;
  wire \banks[4].ram_n_3 ;
  wire \banks[4].rr[4][0]_i_1_n_0 ;
  wire \banks[4].rr[4][1]_i_1_n_0 ;
  wire [1:0]\banks[4].rr_reg[4] ;
  wire \banks[5].ram_n_0 ;
  wire \banks[5].ram_n_1 ;
  wire \banks[5].ram_n_2 ;
  wire \banks[5].ram_n_3 ;
  wire \banks[5].rr[5][0]_i_1_n_0 ;
  wire \banks[5].rr[5][1]_i_1_n_0 ;
  wire [1:0]\banks[5].rr_reg[5] ;
  wire \banks[6].ram_n_0 ;
  wire \banks[6].ram_n_1 ;
  wire \banks[6].ram_n_2 ;
  wire \banks[6].ram_n_3 ;
  wire \banks[6].rr[6][0]_i_1_n_0 ;
  wire \banks[6].rr[6][1]_i_1_n_0 ;
  wire [1:0]\banks[6].rr_reg[6] ;
  wire \banks[7].ram_n_0 ;
  wire \banks[7].ram_n_10 ;
  wire \banks[7].ram_n_100 ;
  wire \banks[7].ram_n_101 ;
  wire \banks[7].ram_n_102 ;
  wire \banks[7].ram_n_103 ;
  wire \banks[7].ram_n_104 ;
  wire \banks[7].ram_n_105 ;
  wire \banks[7].ram_n_106 ;
  wire \banks[7].ram_n_107 ;
  wire \banks[7].ram_n_108 ;
  wire \banks[7].ram_n_109 ;
  wire \banks[7].ram_n_11 ;
  wire \banks[7].ram_n_110 ;
  wire \banks[7].ram_n_111 ;
  wire \banks[7].ram_n_112 ;
  wire \banks[7].ram_n_113 ;
  wire \banks[7].ram_n_114 ;
  wire \banks[7].ram_n_115 ;
  wire \banks[7].ram_n_116 ;
  wire \banks[7].ram_n_117 ;
  wire \banks[7].ram_n_118 ;
  wire \banks[7].ram_n_119 ;
  wire \banks[7].ram_n_12 ;
  wire \banks[7].ram_n_120 ;
  wire \banks[7].ram_n_121 ;
  wire \banks[7].ram_n_122 ;
  wire \banks[7].ram_n_123 ;
  wire \banks[7].ram_n_124 ;
  wire \banks[7].ram_n_125 ;
  wire \banks[7].ram_n_126 ;
  wire \banks[7].ram_n_127 ;
  wire \banks[7].ram_n_128 ;
  wire \banks[7].ram_n_129 ;
  wire \banks[7].ram_n_13 ;
  wire \banks[7].ram_n_130 ;
  wire \banks[7].ram_n_131 ;
  wire \banks[7].ram_n_132 ;
  wire \banks[7].ram_n_14 ;
  wire \banks[7].ram_n_15 ;
  wire \banks[7].ram_n_16 ;
  wire \banks[7].ram_n_17 ;
  wire \banks[7].ram_n_18 ;
  wire \banks[7].ram_n_19 ;
  wire \banks[7].ram_n_20 ;
  wire \banks[7].ram_n_21 ;
  wire \banks[7].ram_n_22 ;
  wire \banks[7].ram_n_23 ;
  wire \banks[7].ram_n_24 ;
  wire \banks[7].ram_n_25 ;
  wire \banks[7].ram_n_26 ;
  wire \banks[7].ram_n_27 ;
  wire \banks[7].ram_n_28 ;
  wire \banks[7].ram_n_29 ;
  wire \banks[7].ram_n_30 ;
  wire \banks[7].ram_n_31 ;
  wire \banks[7].ram_n_32 ;
  wire \banks[7].ram_n_33 ;
  wire \banks[7].ram_n_34 ;
  wire \banks[7].ram_n_35 ;
  wire \banks[7].ram_n_36 ;
  wire \banks[7].ram_n_37 ;
  wire \banks[7].ram_n_38 ;
  wire \banks[7].ram_n_39 ;
  wire \banks[7].ram_n_40 ;
  wire \banks[7].ram_n_41 ;
  wire \banks[7].ram_n_42 ;
  wire \banks[7].ram_n_43 ;
  wire \banks[7].ram_n_44 ;
  wire \banks[7].ram_n_45 ;
  wire \banks[7].ram_n_46 ;
  wire \banks[7].ram_n_47 ;
  wire \banks[7].ram_n_48 ;
  wire \banks[7].ram_n_49 ;
  wire \banks[7].ram_n_5 ;
  wire \banks[7].ram_n_50 ;
  wire \banks[7].ram_n_51 ;
  wire \banks[7].ram_n_52 ;
  wire \banks[7].ram_n_53 ;
  wire \banks[7].ram_n_54 ;
  wire \banks[7].ram_n_55 ;
  wire \banks[7].ram_n_56 ;
  wire \banks[7].ram_n_57 ;
  wire \banks[7].ram_n_58 ;
  wire \banks[7].ram_n_59 ;
  wire \banks[7].ram_n_6 ;
  wire \banks[7].ram_n_60 ;
  wire \banks[7].ram_n_61 ;
  wire \banks[7].ram_n_62 ;
  wire \banks[7].ram_n_63 ;
  wire \banks[7].ram_n_64 ;
  wire \banks[7].ram_n_65 ;
  wire \banks[7].ram_n_66 ;
  wire \banks[7].ram_n_67 ;
  wire \banks[7].ram_n_68 ;
  wire \banks[7].ram_n_69 ;
  wire \banks[7].ram_n_7 ;
  wire \banks[7].ram_n_70 ;
  wire \banks[7].ram_n_71 ;
  wire \banks[7].ram_n_72 ;
  wire \banks[7].ram_n_73 ;
  wire \banks[7].ram_n_74 ;
  wire \banks[7].ram_n_75 ;
  wire \banks[7].ram_n_76 ;
  wire \banks[7].ram_n_77 ;
  wire \banks[7].ram_n_78 ;
  wire \banks[7].ram_n_79 ;
  wire \banks[7].ram_n_8 ;
  wire \banks[7].ram_n_80 ;
  wire \banks[7].ram_n_81 ;
  wire \banks[7].ram_n_82 ;
  wire \banks[7].ram_n_83 ;
  wire \banks[7].ram_n_84 ;
  wire \banks[7].ram_n_85 ;
  wire \banks[7].ram_n_86 ;
  wire \banks[7].ram_n_87 ;
  wire \banks[7].ram_n_88 ;
  wire \banks[7].ram_n_89 ;
  wire \banks[7].ram_n_9 ;
  wire \banks[7].ram_n_90 ;
  wire \banks[7].ram_n_91 ;
  wire \banks[7].ram_n_92 ;
  wire \banks[7].ram_n_93 ;
  wire \banks[7].ram_n_94 ;
  wire \banks[7].ram_n_95 ;
  wire \banks[7].ram_n_96 ;
  wire \banks[7].ram_n_97 ;
  wire \banks[7].ram_n_98 ;
  wire \banks[7].ram_n_99 ;
  wire \banks[7].rr[7][0]_i_1_n_0 ;
  wire \banks[7].rr[7][1]_i_1_n_0 ;
  wire [1:0]\banks[7].rr_reg[7] ;
  wire [31:0]br;
  wire [31:0]\br[0]__0 ;
  wire [31:0]\br[1]__0 ;
  wire [31:0]\br[2]__0 ;
  wire [31:0]\br[4]__0 ;
  wire [31:0]\br[5]__0 ;
  wire [31:0]\br[6]__0 ;
  wire [3:0]busy;
  wire \busy[0]_i_1_n_0 ;
  wire \busy[1]_i_1_n_0 ;
  wire \busy[2]_i_1_n_0 ;
  wire \busy[3]_i_1_n_0 ;
  wire clk;
  wire data2;
  wire data3;
  wire data4;
  wire [3:0]error;
  wire \error[0]_i_1_n_0 ;
  wire \error[1]_i_1_n_0 ;
  wire \error[2]_i_1_n_0 ;
  wire \error[3]_i_1_n_0 ;
  wire p_0_in;
  wire p_0_in112_in;
  wire p_0_in112_in_repN;
  wire p_0_in114_in;
  wire p_0_in114_in_repN;
  wire p_0_in114_in_repN_1;
  wire p_0_in114_in_repN_2;
  wire p_0_in114_in_repN_3;
  wire p_0_in116_in;
  wire p_0_in116_in_repN;
  wire p_0_in116_in_repN_1;
  wire p_0_in116_in_repN_2;
  wire p_0_in116_in_repN_3;
  wire p_0_in116_in_repN_4;
  wire p_0_in116_in_repN_5;
  wire p_0_in116_in_repN_6;
  wire p_0_in12_in;
  wire p_0_in15_in;
  wire [3:0]p_0_out;
  wire p_1_in13_in;
  wire p_1_in16_in;
  wire p_3_in;
  wire [3:0]p_3_out;
  wire [3:0]p_6_out;
  wire [3:0]pending;
  wire \pending[0]_i_1_n_0 ;
  wire \pending[0]_i_2_n_0 ;
  wire \pending[0]_i_3_n_0 ;
  wire \pending[1]_i_1_n_0 ;
  wire \pending[1]_i_2_n_0 ;
  wire \pending[1]_i_3_n_0 ;
  wire \pending[2]_i_1_n_0 ;
  wire \pending[2]_i_2_n_0 ;
  wire \pending[2]_i_3_n_0 ;
  wire \pending[3]_i_1_n_0 ;
  wire \pending[3]_i_2_n_0 ;
  wire [2:0]\pending_bank_reg[0] ;
  wire [2:0]\pending_bank_reg[1] ;
  wire [2:0]\pending_bank_reg[2] ;
  wire [2:0]\pending_bank_reg[3] ;
  wire \pending_error_reg_n_0_[0] ;
  wire \pending_error_reg_n_0_[1] ;
  wire \pending_write_reg_n_0_[0] ;
  wire \pending_write_reg_n_0_[1] ;
  wire \queued[0]_i_1_n_0 ;
  wire \queued[0]_i_2_n_0 ;
  wire \queued[1]_i_1_n_0 ;
  wire \queued[1]_i_2_n_0 ;
  wire \queued[2]_i_1_n_0 ;
  wire \queued[2]_i_2_n_0 ;
  wire \queued[3]_i_1_n_0 ;
  wire \queued[3]_i_2_n_0 ;
  wire \queued_reg_n_0_[0] ;
  wire \queued_reg_n_0_[0]_repN ;
  wire \queued_reg_n_0_[0]_repN_1 ;
  wire [31:0]\rdata[0] ;
  wire \rdata[0][31]_i_1_n_0 ;
  wire [31:0]\rdata[1] ;
  wire \rdata[1][31]_i_1_n_0 ;
  wire [31:0]\rdata[2] ;
  wire \rdata[2][31]_i_1_n_0 ;
  wire [31:0]\rdata[3] ;
  wire \rdata[3][31]_i_1_n_0 ;
  wire [3:0]ready;
  wire [2:0]\req_bank_reg[0] ;
  wire [2:0]\req_bank_reg[1] ;
  wire [2:0]\req_bank_reg[2] ;
  wire [2:0]\req_bank_reg[3] ;
  wire \req_bank_reg[3][0]_repN ;
  wire \req_bank_reg[3][0]_repN_1 ;
  wire \req_bank_reg[3][0]_repN_2 ;
  wire \req_bank_reg[3][0]_repN_3 ;
  wire \req_bank_reg[3][1]_repN ;
  wire \req_bank_reg[3][1]_repN_1 ;
  wire \req_bank_reg[3][1]_repN_2 ;
  wire \req_bank_reg[3][1]_repN_3 ;
  wire [31:0]\req_data_reg[0] ;
  wire [31:0]\req_data_reg[1] ;
  wire [31:0]\req_data_reg[2] ;
  wire [31:0]\req_data_reg[3] ;
  wire \req_error[0]_i_2_n_0 ;
  wire \req_error[0]_i_3_n_0 ;
  wire \req_error[0]_i_4_n_0 ;
  wire \req_error[1]_i_2_n_0 ;
  wire \req_error[1]_i_3_n_0 ;
  wire \req_error[1]_i_4_n_0 ;
  wire \req_error[2]_i_2_n_0 ;
  wire \req_error[2]_i_3_n_0 ;
  wire \req_error[2]_i_4_n_0 ;
  wire \req_error[3]_i_2_n_0 ;
  wire \req_error[3]_i_3_n_0 ;
  wire \req_error[3]_i_4_n_0 ;
  wire \req_error_reg_n_0_[0] ;
  wire \req_error_reg_n_0_[1] ;
  wire \req_error_reg_n_0_[2] ;
  wire \req_error_reg_n_0_[3] ;
  wire [9:0]\req_row_reg[0] ;
  wire [9:0]\req_row_reg[1] ;
  wire [9:0]\req_row_reg[2] ;
  wire [9:0]\req_row_reg[3] ;
  wire [3:0]\req_strb_reg[0] ;
  wire [3:0]\req_strb_reg[1] ;
  wire [3:0]\req_strb_reg[2] ;
  wire [3:0]\req_strb_reg[3] ;
  wire \req_wr_reg_n_0_[0] ;
  wire \request[7]0 ;
  wire \request[7]039_out ;
  wire \request[7]041_out ;
  wire \request[7]044_out ;
  wire [3:0]rready;
  wire rst_n;
  wire [3:0]rvalid;
  wire \rvalid[0]_i_1_n_0 ;
  wire \rvalid[1]_i_1_n_0 ;
  wire \rvalid[2]_i_1_n_0 ;
  wire \rvalid[3]_i_2_n_0 ;
  wire [3:0]\strb[0] ;
  wire [3:0]\strb[1] ;
  wire [3:0]\strb[2] ;
  wire [3:0]\strb[3] ;
  wire [3:0]valid;
  wire [31:0]\wdata[0] ;
  wire [31:0]\wdata[1] ;
  wire [31:0]\wdata[2] ;
  wire [31:0]\wdata[3] ;
  wire [3:0]wr;

  memory_bank \banks[0].ram 
       (.Q(\req_strb_reg[3] ),
        .\banks[0].rr[0][1]_i_3_0 (\queued_reg_n_0_[0] ),
        .\banks[0].rr[0][1]_i_3_1 (\req_bank_reg[0] ),
        .\banks[0].rr[0][1]_i_3_2 (\req_bank_reg[1] ),
        .\banks[0].rr[0][1]_i_3_3 (\req_bank_reg[2] ),
        .\banks[0].rr[0][1]_i_3_4 (\req_bank_reg[3] ),
        .\banks[0].rr_reg[0] (\banks[0].rr_reg[0] ),
        .\banks[0].rr_reg[0][0]_0 (\banks[0].ram_n_2 ),
        .\banks[0].rr_reg[0][0]_1 (\banks[0].ram_n_3 ),
        .\banks[0].rr_reg[0]_0_sp_1 (\banks[0].ram_n_1 ),
        .clk(clk),
        .mem_reg_0(\req_strb_reg[2] ),
        .mem_reg_1(\req_strb_reg[0] ),
        .mem_reg_10(\req_row_reg[1] ),
        .mem_reg_11({data4,data3,data2,\req_wr_reg_n_0_[0] }),
        .mem_reg_12({\req_error_reg_n_0_[3] ,\req_error_reg_n_0_[2] ,\req_error_reg_n_0_[1] ,\req_error_reg_n_0_[0] }),
        .mem_reg_2(\req_strb_reg[1] ),
        .mem_reg_3(\req_data_reg[3] ),
        .mem_reg_4(\req_data_reg[2] ),
        .mem_reg_5(\req_data_reg[0] ),
        .mem_reg_6(\req_data_reg[1] ),
        .mem_reg_7(\req_row_reg[3] ),
        .mem_reg_8(\req_row_reg[2] ),
        .mem_reg_9(\req_row_reg[0] ),
        .p_0_in112_in(p_0_in112_in),
        .p_0_in114_in(p_0_in114_in),
        .p_0_in114_in_repN_alias(p_0_in114_in_repN),
        .p_0_in116_in(p_0_in116_in),
        .p_0_in116_in_repN_3_alias(p_0_in116_in_repN_3),
        .p_0_in116_in_repN_5_alias(p_0_in116_in_repN_5),
        .p_3_in(p_3_in),
        .rdata(\br[0]__0 ),
        .\req_bank_reg[3][0]_repN_1_alias (\req_bank_reg[3][0]_repN_1 ),
        .\req_bank_reg[3][1]_repN_2_alias (\req_bank_reg[3][1]_repN_2 ),
        .rst_n(rst_n));
  LUT5 #(
    .INIT(32'hFEFB0012)) 
    \banks[0].rr[0][0]_i_1 
       (.I0(\banks[0].ram_n_2 ),
        .I1(\banks[0].ram_n_3 ),
        .I2(\banks[0].ram_n_1 ),
        .I3(p_3_in),
        .I4(\banks[0].rr_reg[0] [0]),
        .O(\banks[0].rr[0][0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEFD0014)) 
    \banks[0].rr[0][1]_i_1 
       (.I0(\banks[0].ram_n_2 ),
        .I1(\banks[0].ram_n_3 ),
        .I2(\banks[0].ram_n_1 ),
        .I3(p_3_in),
        .I4(\banks[0].rr_reg[0] [1]),
        .O(\banks[0].rr[0][1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \banks[0].rr_reg[0][0] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[0].rr[0][0]_i_1_n_0 ),
        .Q(\banks[0].rr_reg[0] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \banks[0].rr_reg[0][1] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[0].rr[0][1]_i_1_n_0 ),
        .Q(\banks[0].rr_reg[0] [1]),
        .R(p_0_in));
  memory_bank_0 \banks[1].ram 
       (.Q(\req_strb_reg[3] ),
        .\banks[1].rr[1][1]_i_3_0 (\queued_reg_n_0_[0] ),
        .\banks[1].rr[1][1]_i_3_1 (\req_bank_reg[0] ),
        .\banks[1].rr[1][1]_i_3_2 (\req_bank_reg[1] ),
        .\banks[1].rr[1][1]_i_3_3 (\req_bank_reg[2] ),
        .\banks[1].rr[1][1]_i_3_4 (\req_bank_reg[3] ),
        .\banks[1].rr_reg[1] (\banks[1].rr_reg[1] ),
        .\banks[1].rr_reg[1][0]_0 (\banks[1].ram_n_1 ),
        .\banks[1].rr_reg[1][0]_1 (\banks[1].ram_n_2 ),
        .\banks[1].rr_reg[1][0]_2 (\banks[1].ram_n_3 ),
        .\banks[1].rr_reg[1]_0_sp_1 (\banks[1].ram_n_0 ),
        .clk(clk),
        .mem_reg_0(\req_strb_reg[2] ),
        .mem_reg_1(\req_strb_reg[0] ),
        .mem_reg_10(\req_row_reg[1] ),
        .mem_reg_11({data4,data3,data2,\req_wr_reg_n_0_[0] }),
        .mem_reg_12({\req_error_reg_n_0_[3] ,\req_error_reg_n_0_[2] ,\req_error_reg_n_0_[1] ,\req_error_reg_n_0_[0] }),
        .mem_reg_2(\req_strb_reg[1] ),
        .mem_reg_3(\req_data_reg[3] ),
        .mem_reg_4(\req_data_reg[2] ),
        .mem_reg_5(\req_data_reg[0] ),
        .mem_reg_6(\req_data_reg[1] ),
        .mem_reg_7(\req_row_reg[3] ),
        .mem_reg_8(\req_row_reg[2] ),
        .mem_reg_9(\req_row_reg[0] ),
        .p_0_in112_in(p_0_in112_in),
        .p_0_in112_in_repN_alias(p_0_in112_in_repN),
        .p_0_in114_in(p_0_in114_in),
        .p_0_in114_in_repN_2_alias(p_0_in114_in_repN_2),
        .p_0_in116_in(p_0_in116_in),
        .p_0_in116_in_repN_3_alias(p_0_in116_in_repN_3),
        .p_0_in116_in_repN_4_alias(p_0_in116_in_repN_4),
        .rdata(\br[1]__0 ),
        .\req_bank_reg[3][0]_repN_3_alias (\req_bank_reg[3][0]_repN_3 ),
        .\req_bank_reg[3][0]_repN_alias (\req_bank_reg[3][0]_repN ),
        .\req_bank_reg[3][1]_repN_1_alias (\req_bank_reg[3][1]_repN_1 ),
        .\req_bank_reg[3][1]_repN_alias (\req_bank_reg[3][1]_repN ),
        .rst_n(rst_n));
  LUT5 #(
    .INIT(32'hFEFB0012)) 
    \banks[1].rr[1][0]_i_1 
       (.I0(\banks[1].ram_n_2 ),
        .I1(\banks[1].ram_n_3 ),
        .I2(\banks[1].ram_n_1 ),
        .I3(\banks[1].ram_n_0 ),
        .I4(\banks[1].rr_reg[1] [0]),
        .O(\banks[1].rr[1][0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEFD0014)) 
    \banks[1].rr[1][1]_i_1 
       (.I0(\banks[1].ram_n_2 ),
        .I1(\banks[1].ram_n_3 ),
        .I2(\banks[1].ram_n_1 ),
        .I3(\banks[1].ram_n_0 ),
        .I4(\banks[1].rr_reg[1] [1]),
        .O(\banks[1].rr[1][1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \banks[1].rr_reg[1][0] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[1].rr[1][0]_i_1_n_0 ),
        .Q(\banks[1].rr_reg[1] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \banks[1].rr_reg[1][1] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[1].rr[1][1]_i_1_n_0 ),
        .Q(\banks[1].rr_reg[1] [1]),
        .R(p_0_in));
  memory_bank_1 \banks[2].ram 
       (.Q(\req_strb_reg[3] ),
        .\banks[2].rr[2][1]_i_3_0 (\queued_reg_n_0_[0] ),
        .\banks[2].rr[2][1]_i_3_1 (\req_bank_reg[0] ),
        .\banks[2].rr[2][1]_i_3_2 (\req_bank_reg[1] ),
        .\banks[2].rr[2][1]_i_3_3 (\req_bank_reg[2] ),
        .\banks[2].rr[2][1]_i_3_4 (\req_bank_reg[3] ),
        .\banks[2].rr_reg[2] (\banks[2].rr_reg[2] ),
        .\banks[2].rr_reg[2][0]_0 (\banks[2].ram_n_1 ),
        .\banks[2].rr_reg[2][0]_1 (\banks[2].ram_n_2 ),
        .\banks[2].rr_reg[2][0]_2 (\banks[2].ram_n_3 ),
        .\banks[2].rr_reg[2]_0_sp_1 (\banks[2].ram_n_0 ),
        .clk(clk),
        .mem_reg_0(\req_strb_reg[2] ),
        .mem_reg_1(\req_strb_reg[0] ),
        .mem_reg_10(\req_row_reg[1] ),
        .mem_reg_11({data4,data3,data2,\req_wr_reg_n_0_[0] }),
        .mem_reg_12({\req_error_reg_n_0_[3] ,\req_error_reg_n_0_[2] ,\req_error_reg_n_0_[1] ,\req_error_reg_n_0_[0] }),
        .mem_reg_2(\req_strb_reg[1] ),
        .mem_reg_3(\req_data_reg[3] ),
        .mem_reg_4(\req_data_reg[2] ),
        .mem_reg_5(\req_data_reg[0] ),
        .mem_reg_6(\req_data_reg[1] ),
        .mem_reg_7(\req_row_reg[3] ),
        .mem_reg_8(\req_row_reg[2] ),
        .mem_reg_9(\req_row_reg[0] ),
        .p_0_in112_in(p_0_in112_in),
        .p_0_in114_in(p_0_in114_in),
        .p_0_in114_in_repN_alias(p_0_in114_in_repN),
        .p_0_in116_in(p_0_in116_in),
        .p_0_in116_in_repN_3_alias(p_0_in116_in_repN_3),
        .p_0_in116_in_repN_5_alias(p_0_in116_in_repN_5),
        .\queued_reg_n_0_[0]_repN_alias (\queued_reg_n_0_[0]_repN ),
        .rdata(\br[2]__0 ),
        .\req_bank_reg[3][0]_repN_1_alias (\req_bank_reg[3][0]_repN_1 ),
        .\req_bank_reg[3][1]_repN_2_alias (\req_bank_reg[3][1]_repN_2 ),
        .rst_n(rst_n));
  LUT5 #(
    .INIT(32'hFEFB0012)) 
    \banks[2].rr[2][0]_i_1 
       (.I0(\banks[2].ram_n_2 ),
        .I1(\banks[2].ram_n_3 ),
        .I2(\banks[2].ram_n_1 ),
        .I3(\banks[2].ram_n_0 ),
        .I4(\banks[2].rr_reg[2] [0]),
        .O(\banks[2].rr[2][0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEFD0014)) 
    \banks[2].rr[2][1]_i_1 
       (.I0(\banks[2].ram_n_2 ),
        .I1(\banks[2].ram_n_3 ),
        .I2(\banks[2].ram_n_1 ),
        .I3(\banks[2].ram_n_0 ),
        .I4(\banks[2].rr_reg[2] [1]),
        .O(\banks[2].rr[2][1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \banks[2].rr_reg[2][0] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[2].rr[2][0]_i_1_n_0 ),
        .Q(\banks[2].rr_reg[2] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \banks[2].rr_reg[2][1] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[2].rr[2][1]_i_1_n_0 ),
        .Q(\banks[2].rr_reg[2] [1]),
        .R(p_0_in));
  memory_bank_2 \banks[3].ram 
       (.D(br),
        .Q(\req_strb_reg[3] ),
        .\banks[3].rr[3][1]_i_3_0 (\queued_reg_n_0_[0] ),
        .\banks[3].rr[3][1]_i_3_1 (\req_bank_reg[0] ),
        .\banks[3].rr[3][1]_i_3_2 (\req_bank_reg[1] ),
        .\banks[3].rr[3][1]_i_3_3 (\req_bank_reg[2] ),
        .\banks[3].rr[3][1]_i_3_4 (\req_bank_reg[3] ),
        .\banks[3].rr_reg[3] (\banks[3].rr_reg[3] ),
        .\banks[3].rr_reg[3][0]_0 (\banks[3].ram_n_1 ),
        .\banks[3].rr_reg[3][0]_1 (\banks[3].ram_n_2 ),
        .\banks[3].rr_reg[3][0]_2 (\banks[3].ram_n_3 ),
        .\banks[3].rr_reg[3]_0_sp_1 (\banks[3].ram_n_0 ),
        .clk(clk),
        .mem_reg_0(\req_strb_reg[2] ),
        .mem_reg_1(\req_strb_reg[0] ),
        .mem_reg_10(\req_row_reg[1] ),
        .mem_reg_11({data4,data3,data2,\req_wr_reg_n_0_[0] }),
        .mem_reg_12({\req_error_reg_n_0_[3] ,\req_error_reg_n_0_[2] ,\req_error_reg_n_0_[1] ,\req_error_reg_n_0_[0] }),
        .mem_reg_2(\req_strb_reg[1] ),
        .mem_reg_3(\req_data_reg[3] ),
        .mem_reg_4(\req_data_reg[2] ),
        .mem_reg_5(\req_data_reg[0] ),
        .mem_reg_6(\req_data_reg[1] ),
        .mem_reg_7(\req_row_reg[3] ),
        .mem_reg_8(\req_row_reg[2] ),
        .mem_reg_9(\req_row_reg[0] ),
        .p_0_in112_in(p_0_in112_in),
        .p_0_in112_in_repN_alias(p_0_in112_in_repN),
        .p_0_in114_in(p_0_in114_in),
        .p_0_in114_in_repN_3_alias(p_0_in114_in_repN_3),
        .p_0_in116_in(p_0_in116_in),
        .p_0_in116_in_repN_alias(p_0_in116_in_repN),
        .\pending_bank_reg[0][2] ({\banks[3].ram_n_100 ,\banks[3].ram_n_101 ,\banks[3].ram_n_102 ,\banks[3].ram_n_103 ,\banks[3].ram_n_104 ,\banks[3].ram_n_105 ,\banks[3].ram_n_106 ,\banks[3].ram_n_107 ,\banks[3].ram_n_108 ,\banks[3].ram_n_109 ,\banks[3].ram_n_110 ,\banks[3].ram_n_111 ,\banks[3].ram_n_112 ,\banks[3].ram_n_113 ,\banks[3].ram_n_114 ,\banks[3].ram_n_115 ,\banks[3].ram_n_116 ,\banks[3].ram_n_117 ,\banks[3].ram_n_118 ,\banks[3].ram_n_119 ,\banks[3].ram_n_120 ,\banks[3].ram_n_121 ,\banks[3].ram_n_122 ,\banks[3].ram_n_123 ,\banks[3].ram_n_124 ,\banks[3].ram_n_125 ,\banks[3].ram_n_126 ,\banks[3].ram_n_127 ,\banks[3].ram_n_128 ,\banks[3].ram_n_129 ,\banks[3].ram_n_130 ,\banks[3].ram_n_131 }),
        .\pending_bank_reg[1][2] ({\banks[3].ram_n_68 ,\banks[3].ram_n_69 ,\banks[3].ram_n_70 ,\banks[3].ram_n_71 ,\banks[3].ram_n_72 ,\banks[3].ram_n_73 ,\banks[3].ram_n_74 ,\banks[3].ram_n_75 ,\banks[3].ram_n_76 ,\banks[3].ram_n_77 ,\banks[3].ram_n_78 ,\banks[3].ram_n_79 ,\banks[3].ram_n_80 ,\banks[3].ram_n_81 ,\banks[3].ram_n_82 ,\banks[3].ram_n_83 ,\banks[3].ram_n_84 ,\banks[3].ram_n_85 ,\banks[3].ram_n_86 ,\banks[3].ram_n_87 ,\banks[3].ram_n_88 ,\banks[3].ram_n_89 ,\banks[3].ram_n_90 ,\banks[3].ram_n_91 ,\banks[3].ram_n_92 ,\banks[3].ram_n_93 ,\banks[3].ram_n_94 ,\banks[3].ram_n_95 ,\banks[3].ram_n_96 ,\banks[3].ram_n_97 ,\banks[3].ram_n_98 ,\banks[3].ram_n_99 }),
        .\pending_bank_reg[2][2] ({\banks[3].ram_n_36 ,\banks[3].ram_n_37 ,\banks[3].ram_n_38 ,\banks[3].ram_n_39 ,\banks[3].ram_n_40 ,\banks[3].ram_n_41 ,\banks[3].ram_n_42 ,\banks[3].ram_n_43 ,\banks[3].ram_n_44 ,\banks[3].ram_n_45 ,\banks[3].ram_n_46 ,\banks[3].ram_n_47 ,\banks[3].ram_n_48 ,\banks[3].ram_n_49 ,\banks[3].ram_n_50 ,\banks[3].ram_n_51 ,\banks[3].ram_n_52 ,\banks[3].ram_n_53 ,\banks[3].ram_n_54 ,\banks[3].ram_n_55 ,\banks[3].ram_n_56 ,\banks[3].ram_n_57 ,\banks[3].ram_n_58 ,\banks[3].ram_n_59 ,\banks[3].ram_n_60 ,\banks[3].ram_n_61 ,\banks[3].ram_n_62 ,\banks[3].ram_n_63 ,\banks[3].ram_n_64 ,\banks[3].ram_n_65 ,\banks[3].ram_n_66 ,\banks[3].ram_n_67 }),
        .\queued_reg_n_0_[0]_repN_1_alias (\queued_reg_n_0_[0]_repN_1 ),
        .rdata(\br[2]__0 ),
        .\rdata_reg[0][0] (\pending_bank_reg[0] ),
        .\rdata_reg[0][0]_0 (\banks[7].ram_n_101 ),
        .\rdata_reg[0][10] (\banks[7].ram_n_111 ),
        .\rdata_reg[0][11] (\banks[7].ram_n_112 ),
        .\rdata_reg[0][12] (\banks[7].ram_n_113 ),
        .\rdata_reg[0][13] (\banks[7].ram_n_114 ),
        .\rdata_reg[0][14] (\banks[7].ram_n_115 ),
        .\rdata_reg[0][15] (\banks[7].ram_n_116 ),
        .\rdata_reg[0][16] (\banks[7].ram_n_117 ),
        .\rdata_reg[0][17] (\banks[7].ram_n_118 ),
        .\rdata_reg[0][18] (\banks[7].ram_n_119 ),
        .\rdata_reg[0][19] (\banks[7].ram_n_120 ),
        .\rdata_reg[0][1] (\banks[7].ram_n_102 ),
        .\rdata_reg[0][20] (\banks[7].ram_n_121 ),
        .\rdata_reg[0][21] (\banks[7].ram_n_122 ),
        .\rdata_reg[0][22] (\banks[7].ram_n_123 ),
        .\rdata_reg[0][23] (\banks[7].ram_n_124 ),
        .\rdata_reg[0][24] (\banks[7].ram_n_125 ),
        .\rdata_reg[0][25] (\banks[7].ram_n_126 ),
        .\rdata_reg[0][26] (\banks[7].ram_n_127 ),
        .\rdata_reg[0][27] (\banks[7].ram_n_128 ),
        .\rdata_reg[0][28] (\banks[7].ram_n_129 ),
        .\rdata_reg[0][29] (\banks[7].ram_n_130 ),
        .\rdata_reg[0][2] (\banks[7].ram_n_103 ),
        .\rdata_reg[0][30] (\banks[7].ram_n_131 ),
        .\rdata_reg[0][31] (\banks[7].ram_n_132 ),
        .\rdata_reg[0][3] (\banks[7].ram_n_104 ),
        .\rdata_reg[0][4] (\banks[7].ram_n_105 ),
        .\rdata_reg[0][5] (\banks[7].ram_n_106 ),
        .\rdata_reg[0][6] (\banks[7].ram_n_107 ),
        .\rdata_reg[0][7] (\banks[7].ram_n_108 ),
        .\rdata_reg[0][8] (\banks[7].ram_n_109 ),
        .\rdata_reg[0][9] (\banks[7].ram_n_110 ),
        .\rdata_reg[1][0] (\pending_bank_reg[1] ),
        .\rdata_reg[1][0]_0 (\banks[7].ram_n_69 ),
        .\rdata_reg[1][10] (\banks[7].ram_n_79 ),
        .\rdata_reg[1][11] (\banks[7].ram_n_80 ),
        .\rdata_reg[1][12] (\banks[7].ram_n_81 ),
        .\rdata_reg[1][13] (\banks[7].ram_n_82 ),
        .\rdata_reg[1][14] (\banks[7].ram_n_83 ),
        .\rdata_reg[1][15] (\banks[7].ram_n_84 ),
        .\rdata_reg[1][16] (\banks[7].ram_n_85 ),
        .\rdata_reg[1][17] (\banks[7].ram_n_86 ),
        .\rdata_reg[1][18] (\banks[7].ram_n_87 ),
        .\rdata_reg[1][19] (\banks[7].ram_n_88 ),
        .\rdata_reg[1][1] (\banks[7].ram_n_70 ),
        .\rdata_reg[1][20] (\banks[7].ram_n_89 ),
        .\rdata_reg[1][21] (\banks[7].ram_n_90 ),
        .\rdata_reg[1][22] (\banks[7].ram_n_91 ),
        .\rdata_reg[1][23] (\banks[7].ram_n_92 ),
        .\rdata_reg[1][24] (\banks[7].ram_n_93 ),
        .\rdata_reg[1][25] (\banks[7].ram_n_94 ),
        .\rdata_reg[1][26] (\banks[7].ram_n_95 ),
        .\rdata_reg[1][27] (\banks[7].ram_n_96 ),
        .\rdata_reg[1][28] (\banks[7].ram_n_97 ),
        .\rdata_reg[1][29] (\banks[7].ram_n_98 ),
        .\rdata_reg[1][2] (\banks[7].ram_n_71 ),
        .\rdata_reg[1][30] (\banks[7].ram_n_99 ),
        .\rdata_reg[1][31] (\banks[7].ram_n_100 ),
        .\rdata_reg[1][3] (\banks[7].ram_n_72 ),
        .\rdata_reg[1][4] (\banks[7].ram_n_73 ),
        .\rdata_reg[1][5] (\banks[7].ram_n_74 ),
        .\rdata_reg[1][6] (\banks[7].ram_n_75 ),
        .\rdata_reg[1][7] (\banks[7].ram_n_76 ),
        .\rdata_reg[1][8] (\banks[7].ram_n_77 ),
        .\rdata_reg[1][9] (\banks[7].ram_n_78 ),
        .\rdata_reg[2][0] (\pending_bank_reg[2] ),
        .\rdata_reg[2][0]_0 (\banks[7].ram_n_37 ),
        .\rdata_reg[2][10] (\banks[7].ram_n_47 ),
        .\rdata_reg[2][11] (\banks[7].ram_n_48 ),
        .\rdata_reg[2][12] (\banks[7].ram_n_49 ),
        .\rdata_reg[2][13] (\banks[7].ram_n_50 ),
        .\rdata_reg[2][14] (\banks[7].ram_n_51 ),
        .\rdata_reg[2][15] (\banks[7].ram_n_52 ),
        .\rdata_reg[2][16] (\banks[7].ram_n_53 ),
        .\rdata_reg[2][17] (\banks[7].ram_n_54 ),
        .\rdata_reg[2][18] (\banks[7].ram_n_55 ),
        .\rdata_reg[2][19] (\banks[7].ram_n_56 ),
        .\rdata_reg[2][1] (\banks[7].ram_n_38 ),
        .\rdata_reg[2][20] (\banks[7].ram_n_57 ),
        .\rdata_reg[2][21] (\banks[7].ram_n_58 ),
        .\rdata_reg[2][22] (\banks[7].ram_n_59 ),
        .\rdata_reg[2][23] (\banks[7].ram_n_60 ),
        .\rdata_reg[2][24] (\banks[7].ram_n_61 ),
        .\rdata_reg[2][25] (\banks[7].ram_n_62 ),
        .\rdata_reg[2][26] (\banks[7].ram_n_63 ),
        .\rdata_reg[2][27] (\banks[7].ram_n_64 ),
        .\rdata_reg[2][28] (\banks[7].ram_n_65 ),
        .\rdata_reg[2][29] (\banks[7].ram_n_66 ),
        .\rdata_reg[2][2] (\banks[7].ram_n_39 ),
        .\rdata_reg[2][30] (\banks[7].ram_n_67 ),
        .\rdata_reg[2][31] (\banks[7].ram_n_68 ),
        .\rdata_reg[2][3] (\banks[7].ram_n_40 ),
        .\rdata_reg[2][4] (\banks[7].ram_n_41 ),
        .\rdata_reg[2][5] (\banks[7].ram_n_42 ),
        .\rdata_reg[2][6] (\banks[7].ram_n_43 ),
        .\rdata_reg[2][7] (\banks[7].ram_n_44 ),
        .\rdata_reg[2][8] (\banks[7].ram_n_45 ),
        .\rdata_reg[2][9] (\banks[7].ram_n_46 ),
        .\rdata_reg[3][0] (\pending_bank_reg[3] ),
        .\rdata_reg[3][0]_0 (\banks[7].ram_n_5 ),
        .\rdata_reg[3][10] (\banks[7].ram_n_15 ),
        .\rdata_reg[3][11] (\banks[7].ram_n_16 ),
        .\rdata_reg[3][12] (\banks[7].ram_n_17 ),
        .\rdata_reg[3][13] (\banks[7].ram_n_18 ),
        .\rdata_reg[3][14] (\banks[7].ram_n_19 ),
        .\rdata_reg[3][15] (\banks[7].ram_n_20 ),
        .\rdata_reg[3][16] (\banks[7].ram_n_21 ),
        .\rdata_reg[3][17] (\banks[7].ram_n_22 ),
        .\rdata_reg[3][18] (\banks[7].ram_n_23 ),
        .\rdata_reg[3][19] (\banks[7].ram_n_24 ),
        .\rdata_reg[3][1] (\banks[7].ram_n_6 ),
        .\rdata_reg[3][20] (\banks[7].ram_n_25 ),
        .\rdata_reg[3][21] (\banks[7].ram_n_26 ),
        .\rdata_reg[3][22] (\banks[7].ram_n_27 ),
        .\rdata_reg[3][23] (\banks[7].ram_n_28 ),
        .\rdata_reg[3][24] (\banks[7].ram_n_29 ),
        .\rdata_reg[3][25] (\banks[7].ram_n_30 ),
        .\rdata_reg[3][26] (\banks[7].ram_n_31 ),
        .\rdata_reg[3][27] (\banks[7].ram_n_32 ),
        .\rdata_reg[3][28] (\banks[7].ram_n_33 ),
        .\rdata_reg[3][29] (\banks[7].ram_n_34 ),
        .\rdata_reg[3][2] (\banks[7].ram_n_7 ),
        .\rdata_reg[3][30] (\banks[7].ram_n_35 ),
        .\rdata_reg[3][31] (\br[1]__0 ),
        .\rdata_reg[3][31]_0 (\br[0]__0 ),
        .\rdata_reg[3][31]_1 (\banks[7].ram_n_36 ),
        .\rdata_reg[3][3] (\banks[7].ram_n_8 ),
        .\rdata_reg[3][4] (\banks[7].ram_n_9 ),
        .\rdata_reg[3][5] (\banks[7].ram_n_10 ),
        .\rdata_reg[3][6] (\banks[7].ram_n_11 ),
        .\rdata_reg[3][7] (\banks[7].ram_n_12 ),
        .\rdata_reg[3][8] (\banks[7].ram_n_13 ),
        .\rdata_reg[3][9] (\banks[7].ram_n_14 ),
        .\req_bank_reg[3][0]_repN_2_alias (\req_bank_reg[3][0]_repN_2 ),
        .\req_bank_reg[3][1]_repN_3_alias (\req_bank_reg[3][1]_repN_3 ),
        .rst_n(rst_n));
  LUT5 #(
    .INIT(32'hFEFB0012)) 
    \banks[3].rr[3][0]_i_1 
       (.I0(\banks[3].ram_n_2 ),
        .I1(\banks[3].ram_n_3 ),
        .I2(\banks[3].ram_n_1 ),
        .I3(\banks[3].ram_n_0 ),
        .I4(\banks[3].rr_reg[3] [0]),
        .O(\banks[3].rr[3][0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEFD0014)) 
    \banks[3].rr[3][1]_i_1 
       (.I0(\banks[3].ram_n_2 ),
        .I1(\banks[3].ram_n_3 ),
        .I2(\banks[3].ram_n_1 ),
        .I3(\banks[3].ram_n_0 ),
        .I4(\banks[3].rr_reg[3] [1]),
        .O(\banks[3].rr[3][1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \banks[3].rr_reg[3][0] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[3].rr[3][0]_i_1_n_0 ),
        .Q(\banks[3].rr_reg[3] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \banks[3].rr_reg[3][1] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[3].rr[3][1]_i_1_n_0 ),
        .Q(\banks[3].rr_reg[3] [1]),
        .R(p_0_in));
  memory_bank_3 \banks[4].ram 
       (.Q(\req_strb_reg[3] ),
        .\banks[4].rr[4][1]_i_3_0 (\queued_reg_n_0_[0] ),
        .\banks[4].rr[4][1]_i_3_1 (\req_bank_reg[0] ),
        .\banks[4].rr[4][1]_i_3_2 (\req_bank_reg[1] ),
        .\banks[4].rr[4][1]_i_3_3 (\req_bank_reg[2] ),
        .\banks[4].rr[4][1]_i_3_4 (\req_bank_reg[3] ),
        .\banks[4].rr_reg[4] (\banks[4].rr_reg[4] ),
        .\banks[4].rr_reg[4][0]_0 (\banks[4].ram_n_1 ),
        .\banks[4].rr_reg[4][0]_1 (\banks[4].ram_n_2 ),
        .\banks[4].rr_reg[4][0]_2 (\banks[4].ram_n_3 ),
        .\banks[4].rr_reg[4]_0_sp_1 (\banks[4].ram_n_0 ),
        .clk(clk),
        .mem_reg_0(\req_strb_reg[2] ),
        .mem_reg_1(\req_strb_reg[0] ),
        .mem_reg_10(\req_row_reg[1] ),
        .mem_reg_11({data4,data3,data2,\req_wr_reg_n_0_[0] }),
        .mem_reg_12({\req_error_reg_n_0_[3] ,\req_error_reg_n_0_[2] ,\req_error_reg_n_0_[1] ,\req_error_reg_n_0_[0] }),
        .mem_reg_2(\req_strb_reg[1] ),
        .mem_reg_3(\req_data_reg[3] ),
        .mem_reg_4(\req_data_reg[2] ),
        .mem_reg_5(\req_data_reg[0] ),
        .mem_reg_6(\req_data_reg[1] ),
        .mem_reg_7(\req_row_reg[3] ),
        .mem_reg_8(\req_row_reg[2] ),
        .mem_reg_9(\req_row_reg[0] ),
        .p_0_in112_in(p_0_in112_in),
        .p_0_in112_in_repN_alias(p_0_in112_in_repN),
        .p_0_in114_in(p_0_in114_in),
        .p_0_in114_in_repN_3_alias(p_0_in114_in_repN_3),
        .p_0_in116_in(p_0_in116_in),
        .p_0_in116_in_repN_6_alias(p_0_in116_in_repN_6),
        .rdata(\br[4]__0 ),
        .\req_bank_reg[3][0]_repN_alias (\req_bank_reg[3][0]_repN ),
        .\req_bank_reg[3][1]_repN_alias (\req_bank_reg[3][1]_repN ),
        .rst_n(rst_n));
  LUT5 #(
    .INIT(32'hFEFB0012)) 
    \banks[4].rr[4][0]_i_1 
       (.I0(\banks[4].ram_n_2 ),
        .I1(\banks[4].ram_n_3 ),
        .I2(\banks[4].ram_n_1 ),
        .I3(\banks[4].ram_n_0 ),
        .I4(\banks[4].rr_reg[4] [0]),
        .O(\banks[4].rr[4][0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEFD0014)) 
    \banks[4].rr[4][1]_i_1 
       (.I0(\banks[4].ram_n_2 ),
        .I1(\banks[4].ram_n_3 ),
        .I2(\banks[4].ram_n_1 ),
        .I3(\banks[4].ram_n_0 ),
        .I4(\banks[4].rr_reg[4] [1]),
        .O(\banks[4].rr[4][1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \banks[4].rr_reg[4][0] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[4].rr[4][0]_i_1_n_0 ),
        .Q(\banks[4].rr_reg[4] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \banks[4].rr_reg[4][1] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[4].rr[4][1]_i_1_n_0 ),
        .Q(\banks[4].rr_reg[4] [1]),
        .R(p_0_in));
  memory_bank_4 \banks[5].ram 
       (.Q(\req_strb_reg[3] ),
        .\banks[5].rr[5][1]_i_3_0 (\queued_reg_n_0_[0] ),
        .\banks[5].rr[5][1]_i_3_1 (\req_bank_reg[0] ),
        .\banks[5].rr[5][1]_i_3_2 (\req_bank_reg[1] ),
        .\banks[5].rr[5][1]_i_3_3 (\req_bank_reg[2] ),
        .\banks[5].rr[5][1]_i_3_4 (\req_bank_reg[3] ),
        .\banks[5].rr_reg[5] (\banks[5].rr_reg[5] ),
        .\banks[5].rr_reg[5][0]_0 (\banks[5].ram_n_1 ),
        .\banks[5].rr_reg[5][0]_1 (\banks[5].ram_n_2 ),
        .\banks[5].rr_reg[5][0]_2 (\banks[5].ram_n_3 ),
        .\banks[5].rr_reg[5]_0_sp_1 (\banks[5].ram_n_0 ),
        .clk(clk),
        .mem_reg_0(\req_strb_reg[2] ),
        .mem_reg_1(\req_strb_reg[0] ),
        .mem_reg_10(\req_row_reg[1] ),
        .mem_reg_11({data4,data3,data2,\req_wr_reg_n_0_[0] }),
        .mem_reg_12({\req_error_reg_n_0_[3] ,\req_error_reg_n_0_[2] ,\req_error_reg_n_0_[1] ,\req_error_reg_n_0_[0] }),
        .mem_reg_2(\req_strb_reg[1] ),
        .mem_reg_3(\req_data_reg[3] ),
        .mem_reg_4(\req_data_reg[2] ),
        .mem_reg_5(\req_data_reg[0] ),
        .mem_reg_6(\req_data_reg[1] ),
        .mem_reg_7(\req_row_reg[3] ),
        .mem_reg_8(\req_row_reg[2] ),
        .mem_reg_9(\req_row_reg[0] ),
        .p_0_in112_in(p_0_in112_in),
        .p_0_in114_in(p_0_in114_in),
        .p_0_in114_in_repN_1_alias(p_0_in114_in_repN_1),
        .p_0_in116_in(p_0_in116_in),
        .p_0_in116_in_repN_3_alias(p_0_in116_in_repN_3),
        .p_0_in116_in_repN_5_alias(p_0_in116_in_repN_5),
        .rdata(\br[5]__0 ),
        .\req_bank_reg[3][0]_repN_1_alias (\req_bank_reg[3][0]_repN_1 ),
        .\req_bank_reg[3][1]_repN_2_alias (\req_bank_reg[3][1]_repN_2 ),
        .rst_n(rst_n));
  LUT5 #(
    .INIT(32'hFEFB0012)) 
    \banks[5].rr[5][0]_i_1 
       (.I0(\banks[5].ram_n_2 ),
        .I1(\banks[5].ram_n_3 ),
        .I2(\banks[5].ram_n_1 ),
        .I3(\banks[5].ram_n_0 ),
        .I4(\banks[5].rr_reg[5] [0]),
        .O(\banks[5].rr[5][0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEFD0014)) 
    \banks[5].rr[5][1]_i_1 
       (.I0(\banks[5].ram_n_2 ),
        .I1(\banks[5].ram_n_3 ),
        .I2(\banks[5].ram_n_1 ),
        .I3(\banks[5].ram_n_0 ),
        .I4(\banks[5].rr_reg[5] [1]),
        .O(\banks[5].rr[5][1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \banks[5].rr_reg[5][0] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[5].rr[5][0]_i_1_n_0 ),
        .Q(\banks[5].rr_reg[5] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \banks[5].rr_reg[5][1] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[5].rr[5][1]_i_1_n_0 ),
        .Q(\banks[5].rr_reg[5] [1]),
        .R(p_0_in));
  memory_bank_5 \banks[6].ram 
       (.Q(\req_strb_reg[3] ),
        .\banks[6].rr[6][1]_i_3_0 (\queued_reg_n_0_[0] ),
        .\banks[6].rr[6][1]_i_3_1 (\req_bank_reg[0] ),
        .\banks[6].rr[6][1]_i_3_2 (\req_bank_reg[1] ),
        .\banks[6].rr[6][1]_i_3_3 (\req_bank_reg[2] ),
        .\banks[6].rr[6][1]_i_3_4 (\req_bank_reg[3] ),
        .\banks[6].rr_reg[6] (\banks[6].rr_reg[6] ),
        .\banks[6].rr_reg[6][0]_0 (\banks[6].ram_n_1 ),
        .\banks[6].rr_reg[6][0]_1 (\banks[6].ram_n_2 ),
        .\banks[6].rr_reg[6][0]_2 (\banks[6].ram_n_3 ),
        .\banks[6].rr_reg[6]_0_sp_1 (\banks[6].ram_n_0 ),
        .clk(clk),
        .mem_reg_0(\req_strb_reg[2] ),
        .mem_reg_1(\req_strb_reg[0] ),
        .mem_reg_10(\req_row_reg[1] ),
        .mem_reg_11({data4,data3,data2,\req_wr_reg_n_0_[0] }),
        .mem_reg_12({\req_error_reg_n_0_[3] ,\req_error_reg_n_0_[2] ,\req_error_reg_n_0_[1] ,\req_error_reg_n_0_[0] }),
        .mem_reg_2(\req_strb_reg[1] ),
        .mem_reg_3(\req_data_reg[3] ),
        .mem_reg_4(\req_data_reg[2] ),
        .mem_reg_5(\req_data_reg[0] ),
        .mem_reg_6(\req_data_reg[1] ),
        .mem_reg_7(\req_row_reg[3] ),
        .mem_reg_8(\req_row_reg[2] ),
        .mem_reg_9(\req_row_reg[0] ),
        .p_0_in112_in(p_0_in112_in),
        .p_0_in114_in(p_0_in114_in),
        .p_0_in114_in_repN_1_alias(p_0_in114_in_repN_1),
        .p_0_in116_in(p_0_in116_in),
        .p_0_in116_in_repN_1_alias(p_0_in116_in_repN_1),
        .rdata(\br[6]__0 ),
        .\req_bank_reg[3][0]_repN_1_alias (\req_bank_reg[3][0]_repN_1 ),
        .\req_bank_reg[3][1]_repN_2_alias (\req_bank_reg[3][1]_repN_2 ),
        .rst_n(rst_n));
  LUT5 #(
    .INIT(32'hFEFB0012)) 
    \banks[6].rr[6][0]_i_1 
       (.I0(\banks[6].ram_n_2 ),
        .I1(\banks[6].ram_n_3 ),
        .I2(\banks[6].ram_n_1 ),
        .I3(\banks[6].ram_n_0 ),
        .I4(\banks[6].rr_reg[6] [0]),
        .O(\banks[6].rr[6][0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFEFD0014)) 
    \banks[6].rr[6][1]_i_1 
       (.I0(\banks[6].ram_n_2 ),
        .I1(\banks[6].ram_n_3 ),
        .I2(\banks[6].ram_n_1 ),
        .I3(\banks[6].ram_n_0 ),
        .I4(\banks[6].rr_reg[6] [1]),
        .O(\banks[6].rr[6][1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \banks[6].rr_reg[6][0] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[6].rr[6][0]_i_1_n_0 ),
        .Q(\banks[6].rr_reg[6] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \banks[6].rr_reg[6][1] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[6].rr[6][1]_i_1_n_0 ),
        .Q(\banks[6].rr_reg[6] [1]),
        .R(p_0_in));
  memory_bank_6 \banks[7].ram 
       (.Q({\req_error_reg_n_0_[3] ,\req_error_reg_n_0_[2] ,\req_error_reg_n_0_[1] ,\req_error_reg_n_0_[0] }),
        .\banks[7].rr_reg[7] (\banks[7].rr_reg[7] ),
        .\banks[7].rr_reg[7][0]_0 (\queued_reg_n_0_[0] ),
        .\banks[7].rr_reg[7][0]_1 (\req_bank_reg[0] ),
        .\banks[7].rr_reg[7][0]_2 (\req_bank_reg[1] ),
        .\banks[7].rr_reg[7][0]_3 (\req_bank_reg[2] ),
        .\banks[7].rr_reg[7][0]_4 (\req_bank_reg[3] ),
        .\banks[7].rr_reg[7]_0_sp_1 (\banks[7].ram_n_0 ),
        .clk(clk),
        .mem_reg_0(\banks[7].ram_n_5 ),
        .mem_reg_1(\banks[7].ram_n_6 ),
        .mem_reg_10(\banks[7].ram_n_15 ),
        .mem_reg_100(\banks[7].ram_n_105 ),
        .mem_reg_101(\banks[7].ram_n_106 ),
        .mem_reg_102(\banks[7].ram_n_107 ),
        .mem_reg_103(\banks[7].ram_n_108 ),
        .mem_reg_104(\banks[7].ram_n_109 ),
        .mem_reg_105(\banks[7].ram_n_110 ),
        .mem_reg_106(\banks[7].ram_n_111 ),
        .mem_reg_107(\banks[7].ram_n_112 ),
        .mem_reg_108(\banks[7].ram_n_113 ),
        .mem_reg_109(\banks[7].ram_n_114 ),
        .mem_reg_11(\banks[7].ram_n_16 ),
        .mem_reg_110(\banks[7].ram_n_115 ),
        .mem_reg_111(\banks[7].ram_n_116 ),
        .mem_reg_112(\banks[7].ram_n_117 ),
        .mem_reg_113(\banks[7].ram_n_118 ),
        .mem_reg_114(\banks[7].ram_n_119 ),
        .mem_reg_115(\banks[7].ram_n_120 ),
        .mem_reg_116(\banks[7].ram_n_121 ),
        .mem_reg_117(\banks[7].ram_n_122 ),
        .mem_reg_118(\banks[7].ram_n_123 ),
        .mem_reg_119(\banks[7].ram_n_124 ),
        .mem_reg_12(\banks[7].ram_n_17 ),
        .mem_reg_120(\banks[7].ram_n_125 ),
        .mem_reg_121(\banks[7].ram_n_126 ),
        .mem_reg_122(\banks[7].ram_n_127 ),
        .mem_reg_123(\banks[7].ram_n_128 ),
        .mem_reg_124(\banks[7].ram_n_129 ),
        .mem_reg_125(\banks[7].ram_n_130 ),
        .mem_reg_126(\banks[7].ram_n_131 ),
        .mem_reg_127(\banks[7].ram_n_132 ),
        .mem_reg_128(\req_strb_reg[3] ),
        .mem_reg_129(\req_strb_reg[2] ),
        .mem_reg_13(\banks[7].ram_n_18 ),
        .mem_reg_130(\req_strb_reg[1] ),
        .mem_reg_131(\req_strb_reg[0] ),
        .mem_reg_132(\req_row_reg[3] ),
        .mem_reg_133(\req_row_reg[2] ),
        .mem_reg_134(\req_row_reg[1] ),
        .mem_reg_135(\req_row_reg[0] ),
        .mem_reg_136({data4,data3,data2,\req_wr_reg_n_0_[0] }),
        .mem_reg_137(\req_data_reg[3] ),
        .mem_reg_138(\req_data_reg[2] ),
        .mem_reg_139(\req_data_reg[1] ),
        .mem_reg_14(\banks[7].ram_n_19 ),
        .mem_reg_140(\req_data_reg[0] ),
        .mem_reg_15(\banks[7].ram_n_20 ),
        .mem_reg_16(\banks[7].ram_n_21 ),
        .mem_reg_17(\banks[7].ram_n_22 ),
        .mem_reg_18(\banks[7].ram_n_23 ),
        .mem_reg_19(\banks[7].ram_n_24 ),
        .mem_reg_2(\banks[7].ram_n_7 ),
        .mem_reg_20(\banks[7].ram_n_25 ),
        .mem_reg_21(\banks[7].ram_n_26 ),
        .mem_reg_22(\banks[7].ram_n_27 ),
        .mem_reg_23(\banks[7].ram_n_28 ),
        .mem_reg_24(\banks[7].ram_n_29 ),
        .mem_reg_25(\banks[7].ram_n_30 ),
        .mem_reg_26(\banks[7].ram_n_31 ),
        .mem_reg_27(\banks[7].ram_n_32 ),
        .mem_reg_28(\banks[7].ram_n_33 ),
        .mem_reg_29(\banks[7].ram_n_34 ),
        .mem_reg_3(\banks[7].ram_n_8 ),
        .mem_reg_30(\banks[7].ram_n_35 ),
        .mem_reg_31(\banks[7].ram_n_36 ),
        .mem_reg_32(\banks[7].ram_n_37 ),
        .mem_reg_33(\banks[7].ram_n_38 ),
        .mem_reg_34(\banks[7].ram_n_39 ),
        .mem_reg_35(\banks[7].ram_n_40 ),
        .mem_reg_36(\banks[7].ram_n_41 ),
        .mem_reg_37(\banks[7].ram_n_42 ),
        .mem_reg_38(\banks[7].ram_n_43 ),
        .mem_reg_39(\banks[7].ram_n_44 ),
        .mem_reg_4(\banks[7].ram_n_9 ),
        .mem_reg_40(\banks[7].ram_n_45 ),
        .mem_reg_41(\banks[7].ram_n_46 ),
        .mem_reg_42(\banks[7].ram_n_47 ),
        .mem_reg_43(\banks[7].ram_n_48 ),
        .mem_reg_44(\banks[7].ram_n_49 ),
        .mem_reg_45(\banks[7].ram_n_50 ),
        .mem_reg_46(\banks[7].ram_n_51 ),
        .mem_reg_47(\banks[7].ram_n_52 ),
        .mem_reg_48(\banks[7].ram_n_53 ),
        .mem_reg_49(\banks[7].ram_n_54 ),
        .mem_reg_5(\banks[7].ram_n_10 ),
        .mem_reg_50(\banks[7].ram_n_55 ),
        .mem_reg_51(\banks[7].ram_n_56 ),
        .mem_reg_52(\banks[7].ram_n_57 ),
        .mem_reg_53(\banks[7].ram_n_58 ),
        .mem_reg_54(\banks[7].ram_n_59 ),
        .mem_reg_55(\banks[7].ram_n_60 ),
        .mem_reg_56(\banks[7].ram_n_61 ),
        .mem_reg_57(\banks[7].ram_n_62 ),
        .mem_reg_58(\banks[7].ram_n_63 ),
        .mem_reg_59(\banks[7].ram_n_64 ),
        .mem_reg_6(\banks[7].ram_n_11 ),
        .mem_reg_60(\banks[7].ram_n_65 ),
        .mem_reg_61(\banks[7].ram_n_66 ),
        .mem_reg_62(\banks[7].ram_n_67 ),
        .mem_reg_63(\banks[7].ram_n_68 ),
        .mem_reg_64(\banks[7].ram_n_69 ),
        .mem_reg_65(\banks[7].ram_n_70 ),
        .mem_reg_66(\banks[7].ram_n_71 ),
        .mem_reg_67(\banks[7].ram_n_72 ),
        .mem_reg_68(\banks[7].ram_n_73 ),
        .mem_reg_69(\banks[7].ram_n_74 ),
        .mem_reg_7(\banks[7].ram_n_12 ),
        .mem_reg_70(\banks[7].ram_n_75 ),
        .mem_reg_71(\banks[7].ram_n_76 ),
        .mem_reg_72(\banks[7].ram_n_77 ),
        .mem_reg_73(\banks[7].ram_n_78 ),
        .mem_reg_74(\banks[7].ram_n_79 ),
        .mem_reg_75(\banks[7].ram_n_80 ),
        .mem_reg_76(\banks[7].ram_n_81 ),
        .mem_reg_77(\banks[7].ram_n_82 ),
        .mem_reg_78(\banks[7].ram_n_83 ),
        .mem_reg_79(\banks[7].ram_n_84 ),
        .mem_reg_8(\banks[7].ram_n_13 ),
        .mem_reg_80(\banks[7].ram_n_85 ),
        .mem_reg_81(\banks[7].ram_n_86 ),
        .mem_reg_82(\banks[7].ram_n_87 ),
        .mem_reg_83(\banks[7].ram_n_88 ),
        .mem_reg_84(\banks[7].ram_n_89 ),
        .mem_reg_85(\banks[7].ram_n_90 ),
        .mem_reg_86(\banks[7].ram_n_91 ),
        .mem_reg_87(\banks[7].ram_n_92 ),
        .mem_reg_88(\banks[7].ram_n_93 ),
        .mem_reg_89(\banks[7].ram_n_94 ),
        .mem_reg_9(\banks[7].ram_n_14 ),
        .mem_reg_90(\banks[7].ram_n_95 ),
        .mem_reg_91(\banks[7].ram_n_96 ),
        .mem_reg_92(\banks[7].ram_n_97 ),
        .mem_reg_93(\banks[7].ram_n_98 ),
        .mem_reg_94(\banks[7].ram_n_99 ),
        .mem_reg_95(\banks[7].ram_n_100 ),
        .mem_reg_96(\banks[7].ram_n_101 ),
        .mem_reg_97(\banks[7].ram_n_102 ),
        .mem_reg_98(\banks[7].ram_n_103 ),
        .mem_reg_99(\banks[7].ram_n_104 ),
        .p_0_in112_in(p_0_in112_in),
        .p_0_in114_in(p_0_in114_in),
        .p_0_in116_in(p_0_in116_in),
        .p_0_in116_in_repN_2_alias(p_0_in116_in_repN_2),
        .\queued_reg_n_0_[0]_repN_1_alias (\queued_reg_n_0_[0]_repN_1 ),
        .rdata(\br[6]__0 ),
        .\rdata_reg[0][0] (\pending_bank_reg[0] [1:0]),
        .\rdata_reg[1][0] (\pending_bank_reg[1] [1:0]),
        .\rdata_reg[2][0] (\pending_bank_reg[2] [1:0]),
        .\rdata_reg[3][0] (\pending_bank_reg[3] [1:0]),
        .\rdata_reg[3][31] (\br[5]__0 ),
        .\rdata_reg[3][31]_0 (\br[4]__0 ),
        .\req_bank_reg[3][0]_repN_alias (\req_bank_reg[3][0]_repN ),
        .\req_bank_reg[3][1]_repN_alias (\req_bank_reg[3][1]_repN ),
        .\request[7]0 (\request[7]0 ),
        .\request[7]039_out (\request[7]039_out ),
        .\request[7]041_out (\request[7]041_out ),
        .\request[7]044_out (\request[7]044_out ),
        .rst_n(rst_n));
  LUT6 #(
    .INIT(64'h3F0F773737045504)) 
    \banks[7].rr[7][0]_i_1 
       (.I0(\request[7]039_out ),
        .I1(\banks[7].rr_reg[7] [0]),
        .I2(\request[7]044_out ),
        .I3(\request[7]041_out ),
        .I4(\banks[7].rr_reg[7] [1]),
        .I5(\request[7]0 ),
        .O(\banks[7].rr[7][0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h3300CC883F0FFFAA)) 
    \banks[7].rr[7][1]_i_1 
       (.I0(\request[7]039_out ),
        .I1(\banks[7].rr_reg[7] [0]),
        .I2(\request[7]044_out ),
        .I3(\request[7]041_out ),
        .I4(\banks[7].rr_reg[7] [1]),
        .I5(\request[7]0 ),
        .O(\banks[7].rr[7][1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \banks[7].rr_reg[7][0] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[7].rr[7][0]_i_1_n_0 ),
        .Q(\banks[7].rr_reg[7] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \banks[7].rr_reg[7][1] 
       (.C(clk),
        .CE(1'b1),
        .D(\banks[7].rr[7][1]_i_1_n_0 ),
        .Q(\banks[7].rr_reg[7] [1]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h4EEE)) 
    \busy[0]_i_1 
       (.I0(busy[0]),
        .I1(valid[0]),
        .I2(rready[0]),
        .I3(rvalid[0]),
        .O(\busy[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h4EEE)) 
    \busy[1]_i_1 
       (.I0(busy[1]),
        .I1(valid[1]),
        .I2(rready[1]),
        .I3(rvalid[1]),
        .O(\busy[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h4EEE)) 
    \busy[2]_i_1 
       (.I0(busy[2]),
        .I1(valid[2]),
        .I2(rready[2]),
        .I3(rvalid[2]),
        .O(\busy[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h4EEE)) 
    \busy[3]_i_1 
       (.I0(busy[3]),
        .I1(valid[3]),
        .I2(rready[3]),
        .I3(rvalid[3]),
        .O(\busy[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \busy_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\busy[0]_i_1_n_0 ),
        .Q(busy[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \busy_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\busy[1]_i_1_n_0 ),
        .Q(busy[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \busy_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\busy[2]_i_1_n_0 ),
        .Q(busy[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \busy_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\busy[3]_i_1_n_0 ),
        .Q(busy[3]),
        .R(p_0_in));
  LUT3 #(
    .INIT(8'hB8)) 
    \error[0]_i_1 
       (.I0(\pending_error_reg_n_0_[0] ),
        .I1(pending[0]),
        .I2(error[0]),
        .O(\error[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \error[1]_i_1 
       (.I0(\pending_error_reg_n_0_[1] ),
        .I1(pending[1]),
        .I2(error[1]),
        .O(\error[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \error[2]_i_1 
       (.I0(p_0_in12_in),
        .I1(pending[2]),
        .I2(error[2]),
        .O(\error[2]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \error[3]_i_1 
       (.I0(p_0_in15_in),
        .I1(pending[3]),
        .I2(error[3]),
        .O(\error[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\error[0]_i_1_n_0 ),
        .Q(error[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\error[1]_i_1_n_0 ),
        .Q(error[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\error[2]_i_1_n_0 ),
        .Q(error[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \error_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\error[3]_i_1_n_0 ),
        .Q(error[3]),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h5555555555555554)) 
    \pending[0]_i_1 
       (.I0(pending[0]),
        .I1(\pending[0]_i_2_n_0 ),
        .I2(\pending[0]_i_3_n_0 ),
        .I3(\banks[0].ram_n_2 ),
        .I4(\banks[5].ram_n_2 ),
        .I5(\banks[6].ram_n_2 ),
        .O(\pending[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pending[0]_i_2 
       (.I0(\banks[3].ram_n_2 ),
        .I1(\banks[4].ram_n_2 ),
        .I2(\banks[1].ram_n_2 ),
        .I3(\banks[2].ram_n_2 ),
        .O(\pending[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0C0F333700000000)) 
    \pending[0]_i_3 
       (.I0(\request[7]039_out ),
        .I1(\banks[7].rr_reg[7] [0]),
        .I2(\request[7]044_out ),
        .I3(\request[7]041_out ),
        .I4(\banks[7].rr_reg[7] [1]),
        .I5(\request[7]0 ),
        .O(\pending[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h5555555555555554)) 
    \pending[1]_i_1 
       (.I0(pending[1]),
        .I1(\pending[1]_i_2_n_0 ),
        .I2(\pending[1]_i_3_n_0 ),
        .I3(\banks[0].ram_n_3 ),
        .I4(\banks[5].ram_n_3 ),
        .I5(\banks[6].ram_n_3 ),
        .O(\pending[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pending[1]_i_2 
       (.I0(\banks[3].ram_n_3 ),
        .I1(\banks[4].ram_n_3 ),
        .I2(\banks[1].ram_n_3 ),
        .I3(\banks[2].ram_n_3 ),
        .O(\pending[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00AA00000BFF0000)) 
    \pending[1]_i_3 
       (.I0(\banks[7].rr_reg[7] [0]),
        .I1(\request[7]041_out ),
        .I2(\request[7]044_out ),
        .I3(\banks[7].rr_reg[7] [1]),
        .I4(\request[7]039_out ),
        .I5(\request[7]0 ),
        .O(\pending[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h5555555555555554)) 
    \pending[2]_i_1 
       (.I0(pending[2]),
        .I1(\pending[2]_i_2_n_0 ),
        .I2(\pending[2]_i_3_n_0 ),
        .I3(\banks[0].ram_n_1 ),
        .I4(\banks[5].ram_n_1 ),
        .I5(\banks[6].ram_n_1 ),
        .O(\pending[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pending[2]_i_2 
       (.I0(\banks[3].ram_n_1 ),
        .I1(\banks[4].ram_n_1 ),
        .I2(\banks[1].ram_n_1 ),
        .I3(\banks[2].ram_n_1 ),
        .O(\pending[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h300030003C007F00)) 
    \pending[2]_i_3 
       (.I0(\request[7]044_out ),
        .I1(\banks[7].rr_reg[7] [0]),
        .I2(\banks[7].rr_reg[7] [1]),
        .I3(\request[7]041_out ),
        .I4(\request[7]0 ),
        .I5(\request[7]039_out ),
        .O(\pending[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h5555555555555554)) 
    \pending[3]_i_1 
       (.I0(pending[3]),
        .I1(\pending[3]_i_2_n_0 ),
        .I2(\banks[7].ram_n_0 ),
        .I3(p_3_in),
        .I4(\banks[5].ram_n_0 ),
        .I5(\banks[6].ram_n_0 ),
        .O(\pending[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pending[3]_i_2 
       (.I0(\banks[3].ram_n_0 ),
        .I1(\banks[4].ram_n_0 ),
        .I2(\banks[1].ram_n_0 ),
        .I3(\banks[2].ram_n_0 ),
        .O(\pending[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[0][0] 
       (.C(clk),
        .CE(p_6_out[0]),
        .D(\req_bank_reg[0] [0]),
        .Q(\pending_bank_reg[0] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[0][1] 
       (.C(clk),
        .CE(p_6_out[0]),
        .D(\req_bank_reg[0] [1]),
        .Q(\pending_bank_reg[0] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[0][2] 
       (.C(clk),
        .CE(p_6_out[0]),
        .D(\req_bank_reg[0] [2]),
        .Q(\pending_bank_reg[0] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[1][0] 
       (.C(clk),
        .CE(p_6_out[1]),
        .D(\req_bank_reg[1] [0]),
        .Q(\pending_bank_reg[1] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[1][1] 
       (.C(clk),
        .CE(p_6_out[1]),
        .D(\req_bank_reg[1] [1]),
        .Q(\pending_bank_reg[1] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[1][2] 
       (.C(clk),
        .CE(p_6_out[1]),
        .D(\req_bank_reg[1] [2]),
        .Q(\pending_bank_reg[1] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[2][0] 
       (.C(clk),
        .CE(p_6_out[2]),
        .D(\req_bank_reg[2] [0]),
        .Q(\pending_bank_reg[2] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[2][1] 
       (.C(clk),
        .CE(p_6_out[2]),
        .D(\req_bank_reg[2] [1]),
        .Q(\pending_bank_reg[2] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[2][2] 
       (.C(clk),
        .CE(p_6_out[2]),
        .D(\req_bank_reg[2] [2]),
        .Q(\pending_bank_reg[2] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[3][0] 
       (.C(clk),
        .CE(p_6_out[3]),
        .D(\req_bank_reg[3] [0]),
        .Q(\pending_bank_reg[3] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[3][1] 
       (.C(clk),
        .CE(p_6_out[3]),
        .D(\req_bank_reg[3] [1]),
        .Q(\pending_bank_reg[3] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_bank_reg[3][2] 
       (.C(clk),
        .CE(p_6_out[3]),
        .D(\req_bank_reg[3] [2]),
        .Q(\pending_bank_reg[3] [2]),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \pending_error[0]_i_1 
       (.I0(\banks[6].ram_n_2 ),
        .I1(\banks[5].ram_n_2 ),
        .I2(\banks[0].ram_n_2 ),
        .I3(\pending[0]_i_3_n_0 ),
        .I4(\pending[0]_i_2_n_0 ),
        .O(p_6_out[0]));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \pending_error[1]_i_1 
       (.I0(\banks[6].ram_n_3 ),
        .I1(\banks[5].ram_n_3 ),
        .I2(\banks[0].ram_n_3 ),
        .I3(\pending[1]_i_3_n_0 ),
        .I4(\pending[1]_i_2_n_0 ),
        .O(p_6_out[1]));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \pending_error[2]_i_1 
       (.I0(\banks[6].ram_n_1 ),
        .I1(\banks[5].ram_n_1 ),
        .I2(\banks[0].ram_n_1 ),
        .I3(\pending[2]_i_3_n_0 ),
        .I4(\pending[2]_i_2_n_0 ),
        .O(p_6_out[2]));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \pending_error[3]_i_1 
       (.I0(\banks[6].ram_n_0 ),
        .I1(\banks[5].ram_n_0 ),
        .I2(p_3_in),
        .I3(\banks[7].ram_n_0 ),
        .I4(\pending[3]_i_2_n_0 ),
        .O(p_6_out[3]));
  FDRE #(
    .INIT(1'b0)) 
    \pending_error_reg[0] 
       (.C(clk),
        .CE(p_6_out[0]),
        .D(\req_error_reg_n_0_[0] ),
        .Q(\pending_error_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_error_reg[1] 
       (.C(clk),
        .CE(p_6_out[1]),
        .D(\req_error_reg_n_0_[1] ),
        .Q(\pending_error_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_error_reg[2] 
       (.C(clk),
        .CE(p_6_out[2]),
        .D(\req_error_reg_n_0_[2] ),
        .Q(p_0_in12_in),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_error_reg[3] 
       (.C(clk),
        .CE(p_6_out[3]),
        .D(\req_error_reg_n_0_[3] ),
        .Q(p_0_in15_in),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\pending[0]_i_1_n_0 ),
        .Q(pending[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\pending[1]_i_1_n_0 ),
        .Q(pending[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\pending[2]_i_1_n_0 ),
        .Q(pending[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\pending[3]_i_1_n_0 ),
        .Q(pending[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_write_reg[0] 
       (.C(clk),
        .CE(p_6_out[0]),
        .D(\req_wr_reg_n_0_[0] ),
        .Q(\pending_write_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_write_reg[1] 
       (.C(clk),
        .CE(p_6_out[1]),
        .D(data2),
        .Q(\pending_write_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_write_reg[2] 
       (.C(clk),
        .CE(p_6_out[2]),
        .D(data3),
        .Q(p_1_in13_in),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \pending_write_reg[3] 
       (.C(clk),
        .CE(p_6_out[3]),
        .D(data4),
        .Q(p_1_in16_in),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h000000000000AE00)) 
    \queued[0]_i_1 
       (.I0(\queued_reg_n_0_[0] ),
        .I1(valid[0]),
        .I2(busy[0]),
        .I3(rst_n),
        .I4(\queued[0]_i_2_n_0 ),
        .I5(\pending[0]_i_2_n_0 ),
        .O(\queued[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \queued[0]_i_2 
       (.I0(\pending[0]_i_3_n_0 ),
        .I1(\banks[0].ram_n_2 ),
        .I2(\banks[5].ram_n_2 ),
        .I3(\banks[6].ram_n_2 ),
        .O(\queued[0]_i_2_n_0 ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  LUT6 #(
    .INIT(64'h000000000000BA00)) 
    \queued[1]_i_1 
       (.I0(p_0_in112_in),
        .I1(busy[1]),
        .I2(valid[1]),
        .I3(rst_n),
        .I4(\queued[1]_i_2_n_0 ),
        .I5(\pending[1]_i_2_n_0 ),
        .O(\queued[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \queued[1]_i_2 
       (.I0(\pending[1]_i_3_n_0 ),
        .I1(\banks[0].ram_n_3 ),
        .I2(\banks[5].ram_n_3 ),
        .I3(\banks[6].ram_n_3 ),
        .O(\queued[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000BA00)) 
    \queued[2]_i_1 
       (.I0(p_0_in114_in),
        .I1(busy[2]),
        .I2(valid[2]),
        .I3(rst_n),
        .I4(\queued[2]_i_2_n_0 ),
        .I5(\pending[2]_i_2_n_0 ),
        .O(\queued[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \queued[2]_i_2 
       (.I0(\pending[2]_i_3_n_0 ),
        .I1(\banks[0].ram_n_1 ),
        .I2(\banks[5].ram_n_1 ),
        .I3(\banks[6].ram_n_1 ),
        .O(\queued[2]_i_2_n_0 ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h000000000000BA00)) 
    \queued[3]_i_1 
       (.I0(p_0_in116_in),
        .I1(busy[3]),
        .I2(valid[3]),
        .I3(rst_n),
        .I4(\queued[3]_i_2_n_0 ),
        .I5(\pending[3]_i_2_n_0 ),
        .O(\queued[3]_i_1_n_0 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \queued[3]_i_2 
       (.I0(\banks[7].ram_n_0 ),
        .I1(p_3_in),
        .I2(\banks[5].ram_n_0 ),
        .I3(\banks[6].ram_n_0 ),
        .O(\queued[3]_i_2_n_0 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[0]_i_1_n_0 ),
        .Q(\queued_reg_n_0_[0] ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[0]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[0]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[0]_i_1_n_0 ),
        .Q(\queued_reg_n_0_[0]_repN ),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[0]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[0]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[0]_i_1_n_0 ),
        .Q(\queued_reg_n_0_[0]_repN_1 ),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[1]_i_1_n_0 ),
        .Q(p_0_in112_in),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[1]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[1]_i_1_n_0 ),
        .Q(p_0_in112_in_repN),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[2]_i_1_n_0 ),
        .Q(p_0_in114_in),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[2]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[2]_i_1_n_0 ),
        .Q(p_0_in114_in_repN),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[2]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[2]_i_1_n_0 ),
        .Q(p_0_in114_in_repN_1),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[2]_replica_2 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[2]_i_1_n_0 ),
        .Q(p_0_in114_in_repN_2),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[2]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[2]_replica_3 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[2]_i_1_n_0 ),
        .Q(p_0_in114_in_repN_3),
        .R(1'b0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[3]_i_1_n_0 ),
        .Q(p_0_in116_in),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[3]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[3]_replica 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[3]_i_1_n_0 ),
        .Q(p_0_in116_in_repN),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[3]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[3]_replica_1 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[3]_i_1_n_0 ),
        .Q(p_0_in116_in_repN_1),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[3]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[3]_replica_2 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[3]_i_1_n_0 ),
        .Q(p_0_in116_in_repN_2),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[3]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[3]_replica_3 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[3]_i_1_n_0 ),
        .Q(p_0_in116_in_repN_3),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[3]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[3]_replica_4 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[3]_i_1_n_0 ),
        .Q(p_0_in116_in_repN_4),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[3]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[3]_replica_5 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[3]_i_1_n_0 ),
        .Q(p_0_in116_in_repN_5),
        .R(1'b0));
  (* ORIG_CELL_NAME = "queued_reg[3]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \queued_reg[3]_replica_6 
       (.C(clk),
        .CE(1'b1),
        .D(\queued[3]_i_1_n_0 ),
        .Q(p_0_in116_in_repN_6),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hE0FF)) 
    \rdata[0][31]_i_1 
       (.I0(\pending_write_reg_n_0_[0] ),
        .I1(\pending_error_reg_n_0_[0] ),
        .I2(pending[0]),
        .I3(rst_n),
        .O(\rdata[0][31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hE0FF)) 
    \rdata[1][31]_i_1 
       (.I0(\pending_write_reg_n_0_[1] ),
        .I1(\pending_error_reg_n_0_[1] ),
        .I2(pending[1]),
        .I3(rst_n),
        .O(\rdata[1][31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hE0FF)) 
    \rdata[2][31]_i_1 
       (.I0(p_1_in13_in),
        .I1(p_0_in12_in),
        .I2(pending[2]),
        .I3(rst_n),
        .O(\rdata[2][31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hE0FF)) 
    \rdata[3][31]_i_1 
       (.I0(p_1_in16_in),
        .I1(p_0_in15_in),
        .I2(pending[3]),
        .I3(rst_n),
        .O(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][0] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_131 ),
        .Q(\rdata[0] [0]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][10] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_121 ),
        .Q(\rdata[0] [10]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][11] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_120 ),
        .Q(\rdata[0] [11]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][12] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_119 ),
        .Q(\rdata[0] [12]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][13] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_118 ),
        .Q(\rdata[0] [13]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][14] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_117 ),
        .Q(\rdata[0] [14]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][15] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_116 ),
        .Q(\rdata[0] [15]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][16] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_115 ),
        .Q(\rdata[0] [16]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][17] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_114 ),
        .Q(\rdata[0] [17]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][18] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_113 ),
        .Q(\rdata[0] [18]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][19] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_112 ),
        .Q(\rdata[0] [19]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][1] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_130 ),
        .Q(\rdata[0] [1]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][20] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_111 ),
        .Q(\rdata[0] [20]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][21] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_110 ),
        .Q(\rdata[0] [21]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][22] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_109 ),
        .Q(\rdata[0] [22]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][23] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_108 ),
        .Q(\rdata[0] [23]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][24] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_107 ),
        .Q(\rdata[0] [24]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][25] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_106 ),
        .Q(\rdata[0] [25]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][26] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_105 ),
        .Q(\rdata[0] [26]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][27] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_104 ),
        .Q(\rdata[0] [27]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][28] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_103 ),
        .Q(\rdata[0] [28]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][29] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_102 ),
        .Q(\rdata[0] [29]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][2] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_129 ),
        .Q(\rdata[0] [2]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][30] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_101 ),
        .Q(\rdata[0] [30]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][31] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_100 ),
        .Q(\rdata[0] [31]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][3] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_128 ),
        .Q(\rdata[0] [3]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][4] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_127 ),
        .Q(\rdata[0] [4]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][5] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_126 ),
        .Q(\rdata[0] [5]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][6] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_125 ),
        .Q(\rdata[0] [6]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][7] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_124 ),
        .Q(\rdata[0] [7]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][8] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_123 ),
        .Q(\rdata[0] [8]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0][9] 
       (.C(clk),
        .CE(pending[0]),
        .D(\banks[3].ram_n_122 ),
        .Q(\rdata[0] [9]),
        .R(\rdata[0][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][0] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_99 ),
        .Q(\rdata[1] [0]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][10] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_89 ),
        .Q(\rdata[1] [10]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][11] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_88 ),
        .Q(\rdata[1] [11]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][12] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_87 ),
        .Q(\rdata[1] [12]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][13] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_86 ),
        .Q(\rdata[1] [13]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][14] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_85 ),
        .Q(\rdata[1] [14]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][15] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_84 ),
        .Q(\rdata[1] [15]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][16] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_83 ),
        .Q(\rdata[1] [16]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][17] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_82 ),
        .Q(\rdata[1] [17]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][18] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_81 ),
        .Q(\rdata[1] [18]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][19] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_80 ),
        .Q(\rdata[1] [19]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][1] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_98 ),
        .Q(\rdata[1] [1]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][20] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_79 ),
        .Q(\rdata[1] [20]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][21] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_78 ),
        .Q(\rdata[1] [21]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][22] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_77 ),
        .Q(\rdata[1] [22]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][23] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_76 ),
        .Q(\rdata[1] [23]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][24] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_75 ),
        .Q(\rdata[1] [24]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][25] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_74 ),
        .Q(\rdata[1] [25]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][26] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_73 ),
        .Q(\rdata[1] [26]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][27] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_72 ),
        .Q(\rdata[1] [27]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][28] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_71 ),
        .Q(\rdata[1] [28]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][29] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_70 ),
        .Q(\rdata[1] [29]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][2] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_97 ),
        .Q(\rdata[1] [2]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][30] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_69 ),
        .Q(\rdata[1] [30]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][31] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_68 ),
        .Q(\rdata[1] [31]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][3] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_96 ),
        .Q(\rdata[1] [3]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][4] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_95 ),
        .Q(\rdata[1] [4]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][5] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_94 ),
        .Q(\rdata[1] [5]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][6] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_93 ),
        .Q(\rdata[1] [6]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][7] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_92 ),
        .Q(\rdata[1] [7]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][8] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_91 ),
        .Q(\rdata[1] [8]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1][9] 
       (.C(clk),
        .CE(pending[1]),
        .D(\banks[3].ram_n_90 ),
        .Q(\rdata[1] [9]),
        .R(\rdata[1][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][0] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_67 ),
        .Q(\rdata[2] [0]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][10] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_57 ),
        .Q(\rdata[2] [10]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][11] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_56 ),
        .Q(\rdata[2] [11]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][12] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_55 ),
        .Q(\rdata[2] [12]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][13] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_54 ),
        .Q(\rdata[2] [13]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][14] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_53 ),
        .Q(\rdata[2] [14]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][15] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_52 ),
        .Q(\rdata[2] [15]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][16] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_51 ),
        .Q(\rdata[2] [16]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][17] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_50 ),
        .Q(\rdata[2] [17]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][18] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_49 ),
        .Q(\rdata[2] [18]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][19] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_48 ),
        .Q(\rdata[2] [19]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][1] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_66 ),
        .Q(\rdata[2] [1]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][20] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_47 ),
        .Q(\rdata[2] [20]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][21] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_46 ),
        .Q(\rdata[2] [21]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][22] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_45 ),
        .Q(\rdata[2] [22]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][23] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_44 ),
        .Q(\rdata[2] [23]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][24] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_43 ),
        .Q(\rdata[2] [24]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][25] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_42 ),
        .Q(\rdata[2] [25]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][26] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_41 ),
        .Q(\rdata[2] [26]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][27] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_40 ),
        .Q(\rdata[2] [27]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][28] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_39 ),
        .Q(\rdata[2] [28]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][29] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_38 ),
        .Q(\rdata[2] [29]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][2] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_65 ),
        .Q(\rdata[2] [2]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][30] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_37 ),
        .Q(\rdata[2] [30]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][31] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_36 ),
        .Q(\rdata[2] [31]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][3] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_64 ),
        .Q(\rdata[2] [3]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][4] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_63 ),
        .Q(\rdata[2] [4]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][5] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_62 ),
        .Q(\rdata[2] [5]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][6] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_61 ),
        .Q(\rdata[2] [6]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][7] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_60 ),
        .Q(\rdata[2] [7]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][8] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_59 ),
        .Q(\rdata[2] [8]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2][9] 
       (.C(clk),
        .CE(pending[2]),
        .D(\banks[3].ram_n_58 ),
        .Q(\rdata[2] [9]),
        .R(\rdata[2][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][0] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[0]),
        .Q(\rdata[3] [0]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][10] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[10]),
        .Q(\rdata[3] [10]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][11] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[11]),
        .Q(\rdata[3] [11]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][12] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[12]),
        .Q(\rdata[3] [12]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][13] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[13]),
        .Q(\rdata[3] [13]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][14] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[14]),
        .Q(\rdata[3] [14]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][15] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[15]),
        .Q(\rdata[3] [15]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][16] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[16]),
        .Q(\rdata[3] [16]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][17] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[17]),
        .Q(\rdata[3] [17]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][18] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[18]),
        .Q(\rdata[3] [18]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][19] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[19]),
        .Q(\rdata[3] [19]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][1] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[1]),
        .Q(\rdata[3] [1]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][20] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[20]),
        .Q(\rdata[3] [20]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][21] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[21]),
        .Q(\rdata[3] [21]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][22] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[22]),
        .Q(\rdata[3] [22]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][23] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[23]),
        .Q(\rdata[3] [23]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][24] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[24]),
        .Q(\rdata[3] [24]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][25] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[25]),
        .Q(\rdata[3] [25]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][26] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[26]),
        .Q(\rdata[3] [26]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][27] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[27]),
        .Q(\rdata[3] [27]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][28] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[28]),
        .Q(\rdata[3] [28]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][29] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[29]),
        .Q(\rdata[3] [29]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][2] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[2]),
        .Q(\rdata[3] [2]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][30] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[30]),
        .Q(\rdata[3] [30]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][31] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[31]),
        .Q(\rdata[3] [31]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][3] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[3]),
        .Q(\rdata[3] [3]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][4] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[4]),
        .Q(\rdata[3] [4]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][5] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[5]),
        .Q(\rdata[3] [5]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][6] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[6]),
        .Q(\rdata[3] [6]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][7] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[7]),
        .Q(\rdata[3] [7]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][8] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[8]),
        .Q(\rdata[3] [8]),
        .R(\rdata[3][31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3][9] 
       (.C(clk),
        .CE(pending[3]),
        .D(br[9]),
        .Q(\rdata[3] [9]),
        .R(\rdata[3][31]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \ready[0]_INST_0 
       (.I0(rst_n),
        .I1(busy[0]),
        .O(ready[0]));
  LUT2 #(
    .INIT(4'h2)) 
    \ready[1]_INST_0 
       (.I0(rst_n),
        .I1(busy[1]),
        .O(ready[1]));
  LUT2 #(
    .INIT(4'h2)) 
    \ready[2]_INST_0 
       (.I0(rst_n),
        .I1(busy[2]),
        .O(ready[2]));
  LUT2 #(
    .INIT(4'h2)) 
    \ready[3]_INST_0 
       (.I0(rst_n),
        .I1(busy[3]),
        .O(ready[3]));
  LUT2 #(
    .INIT(4'h2)) 
    \req_bank[0][2]_i_1 
       (.I0(valid[0]),
        .I1(busy[0]),
        .O(p_3_out[0]));
  LUT2 #(
    .INIT(4'h2)) 
    \req_bank[1][2]_i_1 
       (.I0(valid[1]),
        .I1(busy[1]),
        .O(p_3_out[1]));
  LUT2 #(
    .INIT(4'h2)) 
    \req_bank[2][2]_i_1 
       (.I0(valid[2]),
        .I1(busy[2]),
        .O(p_3_out[2]));
  LUT2 #(
    .INIT(4'h2)) 
    \req_bank[3][2]_i_1 
       (.I0(valid[3]),
        .I1(busy[3]),
        .O(p_3_out[3]));
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[0][0] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [2]),
        .Q(\req_bank_reg[0] [0]),
        .R(p_0_in));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[0][1] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [3]),
        .Q(\req_bank_reg[0] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[0][2] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [4]),
        .Q(\req_bank_reg[0] [2]),
        .R(p_0_in));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[1][0] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [2]),
        .Q(\req_bank_reg[1] [0]),
        .R(p_0_in));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[1][1] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [3]),
        .Q(\req_bank_reg[1] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[1][2] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [4]),
        .Q(\req_bank_reg[1] [2]),
        .R(p_0_in));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[2][0] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [2]),
        .Q(\req_bank_reg[2] [0]),
        .R(p_0_in));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[2][1] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [3]),
        .Q(\req_bank_reg[2] [1]),
        .R(p_0_in));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[2][2] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [4]),
        .Q(\req_bank_reg[2] [2]),
        .R(p_0_in));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][0] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [2]),
        .Q(\req_bank_reg[3] [0]),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "req_bank_reg[3][0]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][0]_replica 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [2]),
        .Q(\req_bank_reg[3][0]_repN ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "req_bank_reg[3][0]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][0]_replica_1 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [2]),
        .Q(\req_bank_reg[3][0]_repN_1 ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "req_bank_reg[3][0]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][0]_replica_2 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [2]),
        .Q(\req_bank_reg[3][0]_repN_2 ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "req_bank_reg[3][0]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][0]_replica_3 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [2]),
        .Q(\req_bank_reg[3][0]_repN_3 ),
        .R(p_0_in));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][1] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [3]),
        .Q(\req_bank_reg[3] [1]),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "req_bank_reg[3][1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][1]_replica 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [3]),
        .Q(\req_bank_reg[3][1]_repN ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "req_bank_reg[3][1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][1]_replica_1 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [3]),
        .Q(\req_bank_reg[3][1]_repN_1 ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "req_bank_reg[3][1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][1]_replica_2 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [3]),
        .Q(\req_bank_reg[3][1]_repN_2 ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "req_bank_reg[3][1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][1]_replica_3 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [3]),
        .Q(\req_bank_reg[3][1]_repN_3 ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_bank_reg[3][2] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [4]),
        .Q(\req_bank_reg[3] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][0] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [0]),
        .Q(\req_data_reg[0] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][10] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [10]),
        .Q(\req_data_reg[0] [10]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][11] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [11]),
        .Q(\req_data_reg[0] [11]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][12] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [12]),
        .Q(\req_data_reg[0] [12]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][13] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [13]),
        .Q(\req_data_reg[0] [13]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][14] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [14]),
        .Q(\req_data_reg[0] [14]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][15] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [15]),
        .Q(\req_data_reg[0] [15]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][16] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [16]),
        .Q(\req_data_reg[0] [16]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][17] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [17]),
        .Q(\req_data_reg[0] [17]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][18] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [18]),
        .Q(\req_data_reg[0] [18]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][19] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [19]),
        .Q(\req_data_reg[0] [19]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][1] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [1]),
        .Q(\req_data_reg[0] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][20] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [20]),
        .Q(\req_data_reg[0] [20]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][21] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [21]),
        .Q(\req_data_reg[0] [21]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][22] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [22]),
        .Q(\req_data_reg[0] [22]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][23] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [23]),
        .Q(\req_data_reg[0] [23]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][24] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [24]),
        .Q(\req_data_reg[0] [24]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][25] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [25]),
        .Q(\req_data_reg[0] [25]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][26] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [26]),
        .Q(\req_data_reg[0] [26]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][27] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [27]),
        .Q(\req_data_reg[0] [27]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][28] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [28]),
        .Q(\req_data_reg[0] [28]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][29] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [29]),
        .Q(\req_data_reg[0] [29]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][2] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [2]),
        .Q(\req_data_reg[0] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][30] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [30]),
        .Q(\req_data_reg[0] [30]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][31] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [31]),
        .Q(\req_data_reg[0] [31]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][3] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [3]),
        .Q(\req_data_reg[0] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][4] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [4]),
        .Q(\req_data_reg[0] [4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][5] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [5]),
        .Q(\req_data_reg[0] [5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][6] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [6]),
        .Q(\req_data_reg[0] [6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][7] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [7]),
        .Q(\req_data_reg[0] [7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][8] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [8]),
        .Q(\req_data_reg[0] [8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[0][9] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\wdata[0] [9]),
        .Q(\req_data_reg[0] [9]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][0] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [0]),
        .Q(\req_data_reg[1] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][10] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [10]),
        .Q(\req_data_reg[1] [10]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][11] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [11]),
        .Q(\req_data_reg[1] [11]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][12] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [12]),
        .Q(\req_data_reg[1] [12]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][13] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [13]),
        .Q(\req_data_reg[1] [13]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][14] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [14]),
        .Q(\req_data_reg[1] [14]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][15] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [15]),
        .Q(\req_data_reg[1] [15]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][16] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [16]),
        .Q(\req_data_reg[1] [16]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][17] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [17]),
        .Q(\req_data_reg[1] [17]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][18] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [18]),
        .Q(\req_data_reg[1] [18]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][19] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [19]),
        .Q(\req_data_reg[1] [19]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][1] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [1]),
        .Q(\req_data_reg[1] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][20] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [20]),
        .Q(\req_data_reg[1] [20]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][21] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [21]),
        .Q(\req_data_reg[1] [21]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][22] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [22]),
        .Q(\req_data_reg[1] [22]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][23] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [23]),
        .Q(\req_data_reg[1] [23]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][24] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [24]),
        .Q(\req_data_reg[1] [24]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][25] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [25]),
        .Q(\req_data_reg[1] [25]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][26] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [26]),
        .Q(\req_data_reg[1] [26]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][27] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [27]),
        .Q(\req_data_reg[1] [27]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][28] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [28]),
        .Q(\req_data_reg[1] [28]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][29] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [29]),
        .Q(\req_data_reg[1] [29]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][2] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [2]),
        .Q(\req_data_reg[1] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][30] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [30]),
        .Q(\req_data_reg[1] [30]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][31] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [31]),
        .Q(\req_data_reg[1] [31]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][3] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [3]),
        .Q(\req_data_reg[1] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][4] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [4]),
        .Q(\req_data_reg[1] [4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][5] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [5]),
        .Q(\req_data_reg[1] [5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][6] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [6]),
        .Q(\req_data_reg[1] [6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][7] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [7]),
        .Q(\req_data_reg[1] [7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][8] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [8]),
        .Q(\req_data_reg[1] [8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[1][9] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\wdata[1] [9]),
        .Q(\req_data_reg[1] [9]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][0] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [0]),
        .Q(\req_data_reg[2] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][10] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [10]),
        .Q(\req_data_reg[2] [10]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][11] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [11]),
        .Q(\req_data_reg[2] [11]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][12] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [12]),
        .Q(\req_data_reg[2] [12]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][13] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [13]),
        .Q(\req_data_reg[2] [13]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][14] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [14]),
        .Q(\req_data_reg[2] [14]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][15] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [15]),
        .Q(\req_data_reg[2] [15]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][16] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [16]),
        .Q(\req_data_reg[2] [16]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][17] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [17]),
        .Q(\req_data_reg[2] [17]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][18] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [18]),
        .Q(\req_data_reg[2] [18]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][19] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [19]),
        .Q(\req_data_reg[2] [19]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][1] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [1]),
        .Q(\req_data_reg[2] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][20] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [20]),
        .Q(\req_data_reg[2] [20]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][21] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [21]),
        .Q(\req_data_reg[2] [21]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][22] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [22]),
        .Q(\req_data_reg[2] [22]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][23] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [23]),
        .Q(\req_data_reg[2] [23]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][24] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [24]),
        .Q(\req_data_reg[2] [24]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][25] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [25]),
        .Q(\req_data_reg[2] [25]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][26] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [26]),
        .Q(\req_data_reg[2] [26]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][27] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [27]),
        .Q(\req_data_reg[2] [27]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][28] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [28]),
        .Q(\req_data_reg[2] [28]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][29] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [29]),
        .Q(\req_data_reg[2] [29]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][2] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [2]),
        .Q(\req_data_reg[2] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][30] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [30]),
        .Q(\req_data_reg[2] [30]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][31] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [31]),
        .Q(\req_data_reg[2] [31]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][3] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [3]),
        .Q(\req_data_reg[2] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][4] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [4]),
        .Q(\req_data_reg[2] [4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][5] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [5]),
        .Q(\req_data_reg[2] [5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][6] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [6]),
        .Q(\req_data_reg[2] [6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][7] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [7]),
        .Q(\req_data_reg[2] [7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][8] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [8]),
        .Q(\req_data_reg[2] [8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[2][9] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\wdata[2] [9]),
        .Q(\req_data_reg[2] [9]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][0] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [0]),
        .Q(\req_data_reg[3] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][10] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [10]),
        .Q(\req_data_reg[3] [10]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][11] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [11]),
        .Q(\req_data_reg[3] [11]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][12] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [12]),
        .Q(\req_data_reg[3] [12]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][13] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [13]),
        .Q(\req_data_reg[3] [13]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][14] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [14]),
        .Q(\req_data_reg[3] [14]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][15] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [15]),
        .Q(\req_data_reg[3] [15]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][16] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [16]),
        .Q(\req_data_reg[3] [16]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][17] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [17]),
        .Q(\req_data_reg[3] [17]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][18] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [18]),
        .Q(\req_data_reg[3] [18]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][19] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [19]),
        .Q(\req_data_reg[3] [19]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][1] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [1]),
        .Q(\req_data_reg[3] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][20] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [20]),
        .Q(\req_data_reg[3] [20]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][21] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [21]),
        .Q(\req_data_reg[3] [21]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][22] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [22]),
        .Q(\req_data_reg[3] [22]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][23] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [23]),
        .Q(\req_data_reg[3] [23]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][24] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [24]),
        .Q(\req_data_reg[3] [24]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][25] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [25]),
        .Q(\req_data_reg[3] [25]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][26] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [26]),
        .Q(\req_data_reg[3] [26]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][27] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [27]),
        .Q(\req_data_reg[3] [27]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][28] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [28]),
        .Q(\req_data_reg[3] [28]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][29] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [29]),
        .Q(\req_data_reg[3] [29]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][2] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [2]),
        .Q(\req_data_reg[3] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][30] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [30]),
        .Q(\req_data_reg[3] [30]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][31] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [31]),
        .Q(\req_data_reg[3] [31]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][3] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [3]),
        .Q(\req_data_reg[3] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][4] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [4]),
        .Q(\req_data_reg[3] [4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][5] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [5]),
        .Q(\req_data_reg[3] [5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][6] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [6]),
        .Q(\req_data_reg[3] [6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][7] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [7]),
        .Q(\req_data_reg[3] [7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][8] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [8]),
        .Q(\req_data_reg[3] [8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_data_reg[3][9] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\wdata[3] [9]),
        .Q(\req_data_reg[3] [9]),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \req_error[0]_i_1 
       (.I0(\req_error[0]_i_2_n_0 ),
        .I1(\req_error[0]_i_3_n_0 ),
        .I2(\addr[0] [0]),
        .I3(\req_error[0]_i_4_n_0 ),
        .O(p_0_out[0]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[0]_i_2 
       (.I0(\addr[0] [24]),
        .I1(\addr[0] [25]),
        .I2(\addr[0] [22]),
        .I3(\addr[0] [23]),
        .I4(\addr[0] [21]),
        .I5(\addr[0] [20]),
        .O(\req_error[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[0]_i_3 
       (.I0(\addr[0] [18]),
        .I1(\addr[0] [19]),
        .I2(\addr[0] [16]),
        .I3(\addr[0] [17]),
        .I4(\addr[0] [15]),
        .I5(\addr[0] [1]),
        .O(\req_error[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[0]_i_4 
       (.I0(\addr[0] [30]),
        .I1(\addr[0] [31]),
        .I2(\addr[0] [28]),
        .I3(\addr[0] [29]),
        .I4(\addr[0] [27]),
        .I5(\addr[0] [26]),
        .O(\req_error[0]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \req_error[1]_i_1 
       (.I0(\req_error[1]_i_2_n_0 ),
        .I1(\req_error[1]_i_3_n_0 ),
        .I2(\addr[1] [0]),
        .I3(\req_error[1]_i_4_n_0 ),
        .O(p_0_out[1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[1]_i_2 
       (.I0(\addr[1] [24]),
        .I1(\addr[1] [25]),
        .I2(\addr[1] [22]),
        .I3(\addr[1] [23]),
        .I4(\addr[1] [21]),
        .I5(\addr[1] [20]),
        .O(\req_error[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[1]_i_3 
       (.I0(\addr[1] [18]),
        .I1(\addr[1] [19]),
        .I2(\addr[1] [16]),
        .I3(\addr[1] [17]),
        .I4(\addr[1] [15]),
        .I5(\addr[1] [1]),
        .O(\req_error[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[1]_i_4 
       (.I0(\addr[1] [30]),
        .I1(\addr[1] [31]),
        .I2(\addr[1] [28]),
        .I3(\addr[1] [29]),
        .I4(\addr[1] [27]),
        .I5(\addr[1] [26]),
        .O(\req_error[1]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \req_error[2]_i_1 
       (.I0(\req_error[2]_i_2_n_0 ),
        .I1(\req_error[2]_i_3_n_0 ),
        .I2(\addr[2] [0]),
        .I3(\req_error[2]_i_4_n_0 ),
        .O(p_0_out[2]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[2]_i_2 
       (.I0(\addr[2] [24]),
        .I1(\addr[2] [25]),
        .I2(\addr[2] [22]),
        .I3(\addr[2] [23]),
        .I4(\addr[2] [21]),
        .I5(\addr[2] [20]),
        .O(\req_error[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[2]_i_3 
       (.I0(\addr[2] [18]),
        .I1(\addr[2] [19]),
        .I2(\addr[2] [16]),
        .I3(\addr[2] [17]),
        .I4(\addr[2] [15]),
        .I5(\addr[2] [1]),
        .O(\req_error[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[2]_i_4 
       (.I0(\addr[2] [30]),
        .I1(\addr[2] [31]),
        .I2(\addr[2] [28]),
        .I3(\addr[2] [29]),
        .I4(\addr[2] [27]),
        .I5(\addr[2] [26]),
        .O(\req_error[2]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \req_error[3]_i_1 
       (.I0(\req_error[3]_i_2_n_0 ),
        .I1(\req_error[3]_i_3_n_0 ),
        .I2(\addr[3] [0]),
        .I3(\req_error[3]_i_4_n_0 ),
        .O(p_0_out[3]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[3]_i_2 
       (.I0(\addr[3] [24]),
        .I1(\addr[3] [25]),
        .I2(\addr[3] [22]),
        .I3(\addr[3] [23]),
        .I4(\addr[3] [21]),
        .I5(\addr[3] [20]),
        .O(\req_error[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[3]_i_3 
       (.I0(\addr[3] [18]),
        .I1(\addr[3] [19]),
        .I2(\addr[3] [16]),
        .I3(\addr[3] [17]),
        .I4(\addr[3] [15]),
        .I5(\addr[3] [1]),
        .O(\req_error[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \req_error[3]_i_4 
       (.I0(\addr[3] [30]),
        .I1(\addr[3] [31]),
        .I2(\addr[3] [28]),
        .I3(\addr[3] [29]),
        .I4(\addr[3] [27]),
        .I5(\addr[3] [26]),
        .O(\req_error[3]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \req_error_reg[0] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(p_0_out[0]),
        .Q(\req_error_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_error_reg[1] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(p_0_out[1]),
        .Q(\req_error_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_error_reg[2] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(p_0_out[2]),
        .Q(\req_error_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_error_reg[3] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(p_0_out[3]),
        .Q(\req_error_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[0][0] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [5]),
        .Q(\req_row_reg[0] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[0][1] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [6]),
        .Q(\req_row_reg[0] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[0][2] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [7]),
        .Q(\req_row_reg[0] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[0][3] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [8]),
        .Q(\req_row_reg[0] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[0][4] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [9]),
        .Q(\req_row_reg[0] [4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[0][5] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [10]),
        .Q(\req_row_reg[0] [5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[0][6] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [11]),
        .Q(\req_row_reg[0] [6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[0][7] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [12]),
        .Q(\req_row_reg[0] [7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[0][8] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [13]),
        .Q(\req_row_reg[0] [8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[0][9] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\addr[0] [14]),
        .Q(\req_row_reg[0] [9]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[1][0] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [5]),
        .Q(\req_row_reg[1] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[1][1] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [6]),
        .Q(\req_row_reg[1] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[1][2] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [7]),
        .Q(\req_row_reg[1] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[1][3] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [8]),
        .Q(\req_row_reg[1] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[1][4] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [9]),
        .Q(\req_row_reg[1] [4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[1][5] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [10]),
        .Q(\req_row_reg[1] [5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[1][6] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [11]),
        .Q(\req_row_reg[1] [6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[1][7] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [12]),
        .Q(\req_row_reg[1] [7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[1][8] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [13]),
        .Q(\req_row_reg[1] [8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[1][9] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\addr[1] [14]),
        .Q(\req_row_reg[1] [9]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[2][0] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [5]),
        .Q(\req_row_reg[2] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[2][1] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [6]),
        .Q(\req_row_reg[2] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[2][2] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [7]),
        .Q(\req_row_reg[2] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[2][3] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [8]),
        .Q(\req_row_reg[2] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[2][4] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [9]),
        .Q(\req_row_reg[2] [4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[2][5] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [10]),
        .Q(\req_row_reg[2] [5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[2][6] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [11]),
        .Q(\req_row_reg[2] [6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[2][7] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [12]),
        .Q(\req_row_reg[2] [7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[2][8] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [13]),
        .Q(\req_row_reg[2] [8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[2][9] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\addr[2] [14]),
        .Q(\req_row_reg[2] [9]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[3][0] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [5]),
        .Q(\req_row_reg[3] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[3][1] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [6]),
        .Q(\req_row_reg[3] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[3][2] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [7]),
        .Q(\req_row_reg[3] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[3][3] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [8]),
        .Q(\req_row_reg[3] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[3][4] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [9]),
        .Q(\req_row_reg[3] [4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[3][5] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [10]),
        .Q(\req_row_reg[3] [5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[3][6] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [11]),
        .Q(\req_row_reg[3] [6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[3][7] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [12]),
        .Q(\req_row_reg[3] [7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[3][8] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [13]),
        .Q(\req_row_reg[3] [8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_row_reg[3][9] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\addr[3] [14]),
        .Q(\req_row_reg[3] [9]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[0][0] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\strb[0] [0]),
        .Q(\req_strb_reg[0] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[0][1] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\strb[0] [1]),
        .Q(\req_strb_reg[0] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[0][2] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\strb[0] [2]),
        .Q(\req_strb_reg[0] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[0][3] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(\strb[0] [3]),
        .Q(\req_strb_reg[0] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[1][0] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\strb[1] [0]),
        .Q(\req_strb_reg[1] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[1][1] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\strb[1] [1]),
        .Q(\req_strb_reg[1] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[1][2] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\strb[1] [2]),
        .Q(\req_strb_reg[1] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[1][3] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(\strb[1] [3]),
        .Q(\req_strb_reg[1] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[2][0] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\strb[2] [0]),
        .Q(\req_strb_reg[2] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[2][1] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\strb[2] [1]),
        .Q(\req_strb_reg[2] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[2][2] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\strb[2] [2]),
        .Q(\req_strb_reg[2] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[2][3] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(\strb[2] [3]),
        .Q(\req_strb_reg[2] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[3][0] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\strb[3] [0]),
        .Q(\req_strb_reg[3] [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[3][1] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\strb[3] [1]),
        .Q(\req_strb_reg[3] [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[3][2] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\strb[3] [2]),
        .Q(\req_strb_reg[3] [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_strb_reg[3][3] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(\strb[3] [3]),
        .Q(\req_strb_reg[3] [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_wr_reg[0] 
       (.C(clk),
        .CE(p_3_out[0]),
        .D(wr[0]),
        .Q(\req_wr_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_wr_reg[1] 
       (.C(clk),
        .CE(p_3_out[1]),
        .D(wr[1]),
        .Q(data2),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_wr_reg[2] 
       (.C(clk),
        .CE(p_3_out[2]),
        .D(wr[2]),
        .Q(data3),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \req_wr_reg[3] 
       (.C(clk),
        .CE(p_3_out[3]),
        .D(wr[3]),
        .Q(data4),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \rvalid[0]_i_1 
       (.I0(pending[0]),
        .I1(rready[0]),
        .I2(rvalid[0]),
        .O(\rvalid[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \rvalid[1]_i_1 
       (.I0(pending[1]),
        .I1(rready[1]),
        .I2(rvalid[1]),
        .O(\rvalid[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \rvalid[2]_i_1 
       (.I0(pending[2]),
        .I1(rready[2]),
        .I2(rvalid[2]),
        .O(\rvalid[2]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \rvalid[3]_i_1 
       (.I0(rst_n),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \rvalid[3]_i_2 
       (.I0(pending[3]),
        .I1(rready[3]),
        .I2(rvalid[3]),
        .O(\rvalid[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rvalid_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\rvalid[0]_i_1_n_0 ),
        .Q(rvalid[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rvalid_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\rvalid[1]_i_1_n_0 ),
        .Q(rvalid[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rvalid_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\rvalid[2]_i_1_n_0 ),
        .Q(rvalid[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \rvalid_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\rvalid[3]_i_2_n_0 ),
        .Q(rvalid[3]),
        .R(p_0_in));
endmodule

module memory_bank
   (p_3_in,
    \banks[0].rr_reg[0]_0_sp_1 ,
    \banks[0].rr_reg[0][0]_0 ,
    \banks[0].rr_reg[0][0]_1 ,
    rdata,
    Q,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    mem_reg_5,
    mem_reg_6,
    mem_reg_7,
    mem_reg_8,
    mem_reg_9,
    mem_reg_10,
    mem_reg_11,
    mem_reg_12,
    \banks[0].rr_reg[0] ,
    \banks[0].rr[0][1]_i_3_0 ,
    rst_n,
    \banks[0].rr[0][1]_i_3_1 ,
    p_0_in112_in,
    \banks[0].rr[0][1]_i_3_2 ,
    p_0_in114_in,
    \banks[0].rr[0][1]_i_3_3 ,
    p_0_in116_in,
    \banks[0].rr[0][1]_i_3_4 ,
    clk,
    p_0_in114_in_repN_alias,
    p_0_in116_in_repN_3_alias,
    p_0_in116_in_repN_5_alias,
    \req_bank_reg[3][0]_repN_1_alias ,
    \req_bank_reg[3][1]_repN_2_alias );
  output p_3_in;
  output \banks[0].rr_reg[0]_0_sp_1 ;
  output \banks[0].rr_reg[0][0]_0 ;
  output \banks[0].rr_reg[0][0]_1 ;
  output [31:0]rdata;
  input [3:0]Q;
  input [3:0]mem_reg_0;
  input [3:0]mem_reg_1;
  input [3:0]mem_reg_2;
  input [31:0]mem_reg_3;
  input [31:0]mem_reg_4;
  input [31:0]mem_reg_5;
  input [31:0]mem_reg_6;
  input [9:0]mem_reg_7;
  input [9:0]mem_reg_8;
  input [9:0]mem_reg_9;
  input [9:0]mem_reg_10;
  input [3:0]mem_reg_11;
  input [3:0]mem_reg_12;
  input [1:0]\banks[0].rr_reg[0] ;
  input \banks[0].rr[0][1]_i_3_0 ;
  input rst_n;
  input [2:0]\banks[0].rr[0][1]_i_3_1 ;
  input p_0_in112_in;
  input [2:0]\banks[0].rr[0][1]_i_3_2 ;
  input p_0_in114_in;
  input [2:0]\banks[0].rr[0][1]_i_3_3 ;
  input p_0_in116_in;
  input [2:0]\banks[0].rr[0][1]_i_3_4 ;
  input clk;
  input p_0_in114_in_repN_alias;
  input p_0_in116_in_repN_3_alias;
  input p_0_in116_in_repN_5_alias;
  input \req_bank_reg[3][0]_repN_1_alias ;
  input \req_bank_reg[3][1]_repN_2_alias ;

  wire [3:0]Q;
  wire \banks[0].rr[0][1]_i_3_0 ;
  wire [2:0]\banks[0].rr[0][1]_i_3_1 ;
  wire [2:0]\banks[0].rr[0][1]_i_3_2 ;
  wire [2:0]\banks[0].rr[0][1]_i_3_3 ;
  wire [2:0]\banks[0].rr[0][1]_i_3_4 ;
  wire [1:0]\banks[0].rr_reg[0] ;
  wire \banks[0].rr_reg[0][0]_0 ;
  wire \banks[0].rr_reg[0][0]_1 ;
  wire \banks[0].rr_reg[0]_0_sn_1 ;
  wire clk;
  wire [3:0]mem_reg_0;
  wire [3:0]mem_reg_1;
  wire [9:0]mem_reg_10;
  wire [3:0]mem_reg_11;
  wire [3:0]mem_reg_12;
  wire [3:0]mem_reg_2;
  wire [31:0]mem_reg_3;
  wire [31:0]mem_reg_4;
  wire [31:0]mem_reg_5;
  wire [31:0]mem_reg_6;
  wire [9:0]mem_reg_7;
  wire [9:0]mem_reg_8;
  wire [9:0]mem_reg_9;
  wire mem_reg_i_10_n_0;
  wire mem_reg_i_11_n_0;
  wire mem_reg_i_12_n_0;
  wire mem_reg_i_13_n_0;
  wire mem_reg_i_14_n_0;
  wire mem_reg_i_15_n_0;
  wire mem_reg_i_16_n_0;
  wire mem_reg_i_17_n_0;
  wire mem_reg_i_18_n_0;
  wire mem_reg_i_19_n_0;
  wire mem_reg_i_1_n_0;
  wire mem_reg_i_20_n_0;
  wire mem_reg_i_21_n_0;
  wire mem_reg_i_22_n_0;
  wire mem_reg_i_23_n_0;
  wire mem_reg_i_24_n_0;
  wire mem_reg_i_25_n_0;
  wire mem_reg_i_26_n_0;
  wire mem_reg_i_27_n_0;
  wire mem_reg_i_28_n_0;
  wire mem_reg_i_29_n_0;
  wire mem_reg_i_2_n_0;
  wire mem_reg_i_30_n_0;
  wire mem_reg_i_31_n_0;
  wire mem_reg_i_32_n_0;
  wire mem_reg_i_33_n_0;
  wire mem_reg_i_34_n_0;
  wire mem_reg_i_35_n_0;
  wire mem_reg_i_36_n_0;
  wire mem_reg_i_37_n_0;
  wire mem_reg_i_38_n_0;
  wire mem_reg_i_39_n_0;
  wire mem_reg_i_3_n_0;
  wire mem_reg_i_40_n_0;
  wire mem_reg_i_41_n_0;
  wire mem_reg_i_42_n_0;
  wire mem_reg_i_43_n_0;
  wire mem_reg_i_44_n_0;
  wire mem_reg_i_45_n_0;
  wire mem_reg_i_46_n_0;
  wire mem_reg_i_47_n_0;
  wire mem_reg_i_48_n_0;
  wire mem_reg_i_49_n_0;
  wire mem_reg_i_4_n_0;
  wire mem_reg_i_51_n_0;
  wire mem_reg_i_52_n_0;
  wire mem_reg_i_53_n_0;
  wire mem_reg_i_54_n_0;
  wire mem_reg_i_55_n_0;
  wire mem_reg_i_56_n_0;
  wire mem_reg_i_57_n_0;
  wire mem_reg_i_58_n_0;
  wire mem_reg_i_59_n_0;
  wire mem_reg_i_5_n_0;
  wire mem_reg_i_60_n_0;
  wire mem_reg_i_61_n_0;
  wire mem_reg_i_62_n_0;
  wire mem_reg_i_63_n_0;
  wire mem_reg_i_64_n_0;
  wire mem_reg_i_65_n_0;
  wire mem_reg_i_66_n_0;
  wire mem_reg_i_67_n_0;
  wire mem_reg_i_68_n_0;
  wire mem_reg_i_69_n_0;
  wire mem_reg_i_6_n_0;
  wire mem_reg_i_70_n_0;
  wire mem_reg_i_71_n_0;
  wire mem_reg_i_72_n_0;
  wire mem_reg_i_73_n_0;
  wire mem_reg_i_74_n_0;
  wire mem_reg_i_75_n_0;
  wire mem_reg_i_76_n_0;
  wire mem_reg_i_77_n_0;
  wire mem_reg_i_78_n_0;
  wire mem_reg_i_79_n_0;
  wire mem_reg_i_7_n_0;
  wire mem_reg_i_80_n_0;
  wire mem_reg_i_81_n_0;
  wire mem_reg_i_82_n_0;
  wire mem_reg_i_83_n_0;
  wire mem_reg_i_84_n_0;
  wire mem_reg_i_85_n_0;
  wire mem_reg_i_86_n_0;
  wire mem_reg_i_87_n_0;
  wire mem_reg_i_88_n_0;
  wire mem_reg_i_89_n_0;
  wire mem_reg_i_8_n_0;
  wire mem_reg_i_90_n_0;
  wire mem_reg_i_91_n_0;
  wire mem_reg_i_92_n_0;
  wire mem_reg_i_93_n_0;
  wire mem_reg_i_94_n_0;
  wire mem_reg_i_95_n_0;
  wire mem_reg_i_96_n_0;
  wire mem_reg_i_97_n_0;
  wire mem_reg_i_9_n_0;
  wire p_0_in112_in;
  wire p_0_in114_in;
  wire p_0_in114_in_repN_alias;
  wire p_0_in116_in;
  wire p_0_in116_in_repN_3_alias;
  wire p_0_in116_in_repN_5_alias;
  wire p_2_in;
  wire p_3_in;
  wire [31:0]rdata;
  wire \req_bank_reg[3][0]_repN_1_alias ;
  wire \req_bank_reg[3][1]_repN_2_alias ;
  wire \request[0]0 ;
  wire \request[0]0122_out ;
  wire \request[0]0124_out ;
  wire rst_n;
  wire NLW_mem_reg_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_DOADO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_RDADDRECC_UNCONNECTED;

  assign \banks[0].rr_reg[0]_0_sp_1  = \banks[0].rr_reg[0]_0_sn_1 ;
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'h0C0F333700000000)) 
    \banks[0].rr[0][1]_i_2 
       (.I0(p_2_in),
        .I1(\banks[0].rr_reg[0] [0]),
        .I2(\request[0]0124_out ),
        .I3(\request[0]0122_out ),
        .I4(\banks[0].rr_reg[0] [1]),
        .I5(\request[0]0 ),
        .O(\banks[0].rr_reg[0][0]_0 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h00AA00000BFF0000)) 
    \banks[0].rr[0][1]_i_3 
       (.I0(\banks[0].rr_reg[0] [0]),
        .I1(\request[0]0122_out ),
        .I2(\request[0]0124_out ),
        .I3(\banks[0].rr_reg[0] [1]),
        .I4(p_2_in),
        .I5(\request[0]0 ),
        .O(\banks[0].rr_reg[0][0]_1 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h300030003C007F00)) 
    \banks[0].rr[0][1]_i_4 
       (.I0(\request[0]0124_out ),
        .I1(\banks[0].rr_reg[0] [0]),
        .I2(\banks[0].rr_reg[0] [1]),
        .I3(\request[0]0122_out ),
        .I4(\request[0]0 ),
        .I5(p_2_in),
        .O(\banks[0].rr_reg[0]_0_sn_1 ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "memory_bank/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(36),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(36)) 
    mem_reg
       (.ADDRARDADDR({1'b1,mem_reg_i_3_n_0,mem_reg_i_4_n_0,mem_reg_i_5_n_0,mem_reg_i_6_n_0,mem_reg_i_7_n_0,mem_reg_i_8_n_0,mem_reg_i_9_n_0,mem_reg_i_10_n_0,mem_reg_i_11_n_0,mem_reg_i_12_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({1'b1,mem_reg_i_3_n_0,mem_reg_i_4_n_0,mem_reg_i_5_n_0,mem_reg_i_6_n_0,mem_reg_i_7_n_0,mem_reg_i_8_n_0,mem_reg_i_9_n_0,mem_reg_i_10_n_0,mem_reg_i_11_n_0,mem_reg_i_12_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b1),
        .CASCADEOUTA(NLW_mem_reg_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DBITERR(NLW_mem_reg_DBITERR_UNCONNECTED),
        .DIADI({mem_reg_i_13_n_0,mem_reg_i_14_n_0,mem_reg_i_15_n_0,mem_reg_i_16_n_0,mem_reg_i_17_n_0,mem_reg_i_18_n_0,mem_reg_i_19_n_0,mem_reg_i_20_n_0,mem_reg_i_21_n_0,mem_reg_i_22_n_0,mem_reg_i_23_n_0,mem_reg_i_24_n_0,mem_reg_i_25_n_0,mem_reg_i_26_n_0,mem_reg_i_27_n_0,mem_reg_i_28_n_0,mem_reg_i_29_n_0,mem_reg_i_30_n_0,mem_reg_i_31_n_0,mem_reg_i_32_n_0,mem_reg_i_33_n_0,mem_reg_i_34_n_0,mem_reg_i_35_n_0,mem_reg_i_36_n_0,mem_reg_i_37_n_0,mem_reg_i_38_n_0,mem_reg_i_39_n_0,mem_reg_i_40_n_0,mem_reg_i_41_n_0,mem_reg_i_42_n_0,mem_reg_i_43_n_0,mem_reg_i_44_n_0}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0,1'b0,1'b0}),
        .DOADO(NLW_mem_reg_DOADO_UNCONNECTED[31:0]),
        .DOBDO(rdata),
        .DOPADOP(NLW_mem_reg_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(mem_reg_i_1_n_0),
        .ENBWREN(mem_reg_i_2_n_0),
        .INJECTDBITERR(NLW_mem_reg_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_SBITERR_UNCONNECTED),
        .WEA({mem_reg_i_45_n_0,mem_reg_i_46_n_0,mem_reg_i_47_n_0,mem_reg_i_48_n_0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  LUT5 #(
    .INIT(32'h0ACC0A00)) 
    mem_reg_i_1
       (.I0(mem_reg_11[3]),
        .I1(mem_reg_i_49_n_0),
        .I2(mem_reg_12[3]),
        .I3(p_3_in),
        .I4(mem_reg_i_51_n_0),
        .O(mem_reg_i_1_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_10
       (.I0(mem_reg_i_59_n_0),
        .I1(p_3_in),
        .I2(mem_reg_7[2]),
        .O(mem_reg_i_10_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT CRITICAL_CELL_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    mem_reg_i_100
       (.I0(p_0_in116_in_repN_5_alias),
        .I1(rst_n),
        .I2(\req_bank_reg[3][1]_repN_2_alias ),
        .I3(\req_bank_reg[3][0]_repN_1_alias ),
        .I4(\banks[0].rr[0][1]_i_3_4 [2]),
        .O(\request[0]0124_out ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT PIN_SWAP" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    mem_reg_i_101
       (.I0(p_0_in114_in_repN_alias),
        .I1(rst_n),
        .I2(\banks[0].rr[0][1]_i_3_3 [1]),
        .I3(\banks[0].rr[0][1]_i_3_3 [0]),
        .I4(\banks[0].rr[0][1]_i_3_3 [2]),
        .O(\request[0]0122_out ));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_11
       (.I0(mem_reg_i_60_n_0),
        .I1(p_3_in),
        .I2(mem_reg_7[1]),
        .O(mem_reg_i_11_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_12
       (.I0(mem_reg_i_61_n_0),
        .I1(p_3_in),
        .I2(mem_reg_7[0]),
        .O(mem_reg_i_12_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_13
       (.I0(mem_reg_i_62_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[31]),
        .O(mem_reg_i_13_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_14
       (.I0(mem_reg_i_63_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[30]),
        .O(mem_reg_i_14_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_15
       (.I0(mem_reg_i_64_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[29]),
        .O(mem_reg_i_15_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_16
       (.I0(mem_reg_i_65_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[28]),
        .O(mem_reg_i_16_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_17
       (.I0(mem_reg_i_66_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[27]),
        .O(mem_reg_i_17_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_18
       (.I0(mem_reg_i_67_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[26]),
        .O(mem_reg_i_18_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_19
       (.I0(mem_reg_i_68_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[25]),
        .O(mem_reg_i_19_n_0));
  LUT5 #(
    .INIT(32'h050005CC)) 
    mem_reg_i_2
       (.I0(mem_reg_12[3]),
        .I1(mem_reg_i_51_n_0),
        .I2(mem_reg_11[3]),
        .I3(p_3_in),
        .I4(mem_reg_i_49_n_0),
        .O(mem_reg_i_2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_20
       (.I0(mem_reg_i_69_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[24]),
        .O(mem_reg_i_20_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_21
       (.I0(mem_reg_i_70_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[23]),
        .O(mem_reg_i_21_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_22
       (.I0(mem_reg_i_71_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[22]),
        .O(mem_reg_i_22_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_23
       (.I0(mem_reg_i_72_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[21]),
        .O(mem_reg_i_23_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_24
       (.I0(mem_reg_i_73_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[20]),
        .O(mem_reg_i_24_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_25
       (.I0(mem_reg_i_74_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[19]),
        .O(mem_reg_i_25_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_26
       (.I0(mem_reg_i_75_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[18]),
        .O(mem_reg_i_26_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_27
       (.I0(mem_reg_i_76_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[17]),
        .O(mem_reg_i_27_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_28
       (.I0(mem_reg_i_77_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[16]),
        .O(mem_reg_i_28_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_29
       (.I0(mem_reg_i_78_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[15]),
        .O(mem_reg_i_29_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_3
       (.I0(mem_reg_i_52_n_0),
        .I1(p_3_in),
        .I2(mem_reg_7[9]),
        .O(mem_reg_i_3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_30
       (.I0(mem_reg_i_79_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[14]),
        .O(mem_reg_i_30_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_31
       (.I0(mem_reg_i_80_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[13]),
        .O(mem_reg_i_31_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_32
       (.I0(mem_reg_i_81_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[12]),
        .O(mem_reg_i_32_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_33
       (.I0(mem_reg_i_82_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[11]),
        .O(mem_reg_i_33_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_34
       (.I0(mem_reg_i_83_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[10]),
        .O(mem_reg_i_34_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_35
       (.I0(mem_reg_i_84_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[9]),
        .O(mem_reg_i_35_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_36
       (.I0(mem_reg_i_85_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[8]),
        .O(mem_reg_i_36_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_37
       (.I0(mem_reg_i_86_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[7]),
        .O(mem_reg_i_37_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_38
       (.I0(mem_reg_i_87_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[6]),
        .O(mem_reg_i_38_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_39
       (.I0(mem_reg_i_88_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[5]),
        .O(mem_reg_i_39_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_40
       (.I0(mem_reg_i_89_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[4]),
        .O(mem_reg_i_40_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_41
       (.I0(mem_reg_i_90_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[3]),
        .O(mem_reg_i_41_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_42
       (.I0(mem_reg_i_91_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[2]),
        .O(mem_reg_i_42_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_43
       (.I0(mem_reg_i_92_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[1]),
        .O(mem_reg_i_43_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_44
       (.I0(mem_reg_i_93_n_0),
        .I1(p_3_in),
        .I2(mem_reg_3[0]),
        .O(mem_reg_i_44_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_45
       (.I0(mem_reg_i_94_n_0),
        .I1(p_3_in),
        .I2(Q[3]),
        .O(mem_reg_i_45_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_46
       (.I0(mem_reg_i_95_n_0),
        .I1(p_3_in),
        .I2(Q[2]),
        .O(mem_reg_i_46_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_47
       (.I0(mem_reg_i_96_n_0),
        .I1(p_3_in),
        .I2(Q[1]),
        .O(mem_reg_i_47_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_48
       (.I0(mem_reg_i_97_n_0),
        .I1(p_3_in),
        .I2(Q[0]),
        .O(mem_reg_i_48_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_49
       (.I0(mem_reg_11[2]),
        .I1(mem_reg_11[0]),
        .I2(mem_reg_11[1]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_49_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'hACACAFA0)) 
    mem_reg_i_4_comp
       (.I0(mem_reg_7[8]),
        .I1(mem_reg_8[8]),
        .I2(p_3_in),
        .I3(mem_reg_i_53_n_0),
        .I4(\banks[0].rr_reg[0]_0_sn_1 ),
        .O(mem_reg_i_4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_5
       (.I0(mem_reg_i_54_n_0),
        .I1(p_3_in),
        .I2(mem_reg_7[7]),
        .O(mem_reg_i_5_n_0));
  LUT6 #(
    .INIT(64'h88880000CCEF0000)) 
    mem_reg_i_50
       (.I0(\banks[0].rr_reg[0] [0]),
        .I1(\banks[0].rr_reg[0] [1]),
        .I2(\request[0]0 ),
        .I3(p_2_in),
        .I4(\request[0]0124_out ),
        .I5(\request[0]0122_out ),
        .O(p_3_in));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h550F550F55335500)) 
    mem_reg_i_51
       (.I0(mem_reg_12[2]),
        .I1(mem_reg_12[0]),
        .I2(mem_reg_12[1]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_51_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_52
       (.I0(mem_reg_8[9]),
        .I1(mem_reg_9[9]),
        .I2(mem_reg_10[9]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_52_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT4 #(
    .INIT(16'hACA0)) 
    mem_reg_i_53_comp
       (.I0(mem_reg_10[8]),
        .I1(mem_reg_9[8]),
        .I2(\banks[0].rr_reg[0][0]_1 ),
        .I3(\banks[0].rr_reg[0][0]_0 ),
        .O(mem_reg_i_53_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_54
       (.I0(mem_reg_8[7]),
        .I1(mem_reg_9[7]),
        .I2(mem_reg_10[7]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_54_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_55
       (.I0(mem_reg_8[6]),
        .I1(mem_reg_9[6]),
        .I2(mem_reg_10[6]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_55_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT4 #(
    .INIT(16'hACA0)) 
    mem_reg_i_56_comp
       (.I0(mem_reg_10[5]),
        .I1(mem_reg_9[5]),
        .I2(\banks[0].rr_reg[0][0]_1 ),
        .I3(\banks[0].rr_reg[0][0]_0 ),
        .O(mem_reg_i_56_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT4 #(
    .INIT(16'hACA0)) 
    mem_reg_i_57_comp
       (.I0(mem_reg_10[4]),
        .I1(mem_reg_9[4]),
        .I2(\banks[0].rr_reg[0][0]_1 ),
        .I3(\banks[0].rr_reg[0][0]_0 ),
        .O(mem_reg_i_57_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT4 #(
    .INIT(16'hACA0)) 
    mem_reg_i_58_comp
       (.I0(mem_reg_10[3]),
        .I1(mem_reg_9[3]),
        .I2(\banks[0].rr_reg[0][0]_1 ),
        .I3(\banks[0].rr_reg[0][0]_0 ),
        .O(mem_reg_i_58_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_59
       (.I0(mem_reg_8[2]),
        .I1(mem_reg_9[2]),
        .I2(mem_reg_10[2]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_59_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_6
       (.I0(mem_reg_i_55_n_0),
        .I1(p_3_in),
        .I2(mem_reg_7[6]),
        .O(mem_reg_i_6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_60
       (.I0(mem_reg_8[1]),
        .I1(mem_reg_9[1]),
        .I2(mem_reg_10[1]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_60_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_61
       (.I0(mem_reg_8[0]),
        .I1(mem_reg_9[0]),
        .I2(mem_reg_10[0]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_61_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_62
       (.I0(mem_reg_4[31]),
        .I1(mem_reg_5[31]),
        .I2(mem_reg_6[31]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_62_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_63
       (.I0(mem_reg_4[30]),
        .I1(mem_reg_5[30]),
        .I2(mem_reg_6[30]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_63_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_64
       (.I0(mem_reg_4[29]),
        .I1(mem_reg_5[29]),
        .I2(mem_reg_6[29]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_64_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_65
       (.I0(mem_reg_4[28]),
        .I1(mem_reg_5[28]),
        .I2(mem_reg_6[28]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_65_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_66
       (.I0(mem_reg_4[27]),
        .I1(mem_reg_5[27]),
        .I2(mem_reg_6[27]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_66_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_67
       (.I0(mem_reg_4[26]),
        .I1(mem_reg_5[26]),
        .I2(mem_reg_6[26]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_67_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_68
       (.I0(mem_reg_4[25]),
        .I1(mem_reg_5[25]),
        .I2(mem_reg_6[25]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_68_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_69
       (.I0(mem_reg_4[24]),
        .I1(mem_reg_5[24]),
        .I2(mem_reg_6[24]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_69_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_70
       (.I0(mem_reg_4[23]),
        .I1(mem_reg_5[23]),
        .I2(mem_reg_6[23]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_70_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_71
       (.I0(mem_reg_4[22]),
        .I1(mem_reg_5[22]),
        .I2(mem_reg_6[22]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_71_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_72
       (.I0(mem_reg_4[21]),
        .I1(mem_reg_5[21]),
        .I2(mem_reg_6[21]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_72_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_73
       (.I0(mem_reg_4[20]),
        .I1(mem_reg_5[20]),
        .I2(mem_reg_6[20]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_73_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_74
       (.I0(mem_reg_4[19]),
        .I1(mem_reg_5[19]),
        .I2(mem_reg_6[19]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_74_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_75
       (.I0(mem_reg_4[18]),
        .I1(mem_reg_5[18]),
        .I2(mem_reg_6[18]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_75_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_76
       (.I0(mem_reg_4[17]),
        .I1(mem_reg_5[17]),
        .I2(mem_reg_6[17]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_76_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_77
       (.I0(mem_reg_4[16]),
        .I1(mem_reg_5[16]),
        .I2(mem_reg_6[16]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_77_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_78
       (.I0(mem_reg_4[15]),
        .I1(mem_reg_5[15]),
        .I2(mem_reg_6[15]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_78_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_79
       (.I0(mem_reg_4[14]),
        .I1(mem_reg_5[14]),
        .I2(mem_reg_6[14]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_79_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'hACACAFA0)) 
    mem_reg_i_7_comp
       (.I0(mem_reg_7[5]),
        .I1(mem_reg_8[5]),
        .I2(p_3_in),
        .I3(mem_reg_i_56_n_0),
        .I4(\banks[0].rr_reg[0]_0_sn_1 ),
        .O(mem_reg_i_7_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_80
       (.I0(mem_reg_4[13]),
        .I1(mem_reg_5[13]),
        .I2(mem_reg_6[13]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_80_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_81
       (.I0(mem_reg_4[12]),
        .I1(mem_reg_5[12]),
        .I2(mem_reg_6[12]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_81_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_82
       (.I0(mem_reg_4[11]),
        .I1(mem_reg_5[11]),
        .I2(mem_reg_6[11]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_82_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_83
       (.I0(mem_reg_4[10]),
        .I1(mem_reg_5[10]),
        .I2(mem_reg_6[10]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_83_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_84
       (.I0(mem_reg_4[9]),
        .I1(mem_reg_5[9]),
        .I2(mem_reg_6[9]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_84_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_85
       (.I0(mem_reg_4[8]),
        .I1(mem_reg_5[8]),
        .I2(mem_reg_6[8]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_85_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_86
       (.I0(mem_reg_4[7]),
        .I1(mem_reg_5[7]),
        .I2(mem_reg_6[7]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_86_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_87
       (.I0(mem_reg_4[6]),
        .I1(mem_reg_5[6]),
        .I2(mem_reg_6[6]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_87_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_88
       (.I0(mem_reg_4[5]),
        .I1(mem_reg_5[5]),
        .I2(mem_reg_6[5]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_88_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_89
       (.I0(mem_reg_4[4]),
        .I1(mem_reg_5[4]),
        .I2(mem_reg_6[4]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_89_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'hACACAFA0)) 
    mem_reg_i_8_comp
       (.I0(mem_reg_7[4]),
        .I1(mem_reg_8[4]),
        .I2(p_3_in),
        .I3(mem_reg_i_57_n_0),
        .I4(\banks[0].rr_reg[0]_0_sn_1 ),
        .O(mem_reg_i_8_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_90
       (.I0(mem_reg_4[3]),
        .I1(mem_reg_5[3]),
        .I2(mem_reg_6[3]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_90_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_91
       (.I0(mem_reg_4[2]),
        .I1(mem_reg_5[2]),
        .I2(mem_reg_6[2]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_91_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_92
       (.I0(mem_reg_4[1]),
        .I1(mem_reg_5[1]),
        .I2(mem_reg_6[1]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_92_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_93
       (.I0(mem_reg_4[0]),
        .I1(mem_reg_5[0]),
        .I2(mem_reg_6[0]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_93_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_94
       (.I0(mem_reg_0[3]),
        .I1(mem_reg_1[3]),
        .I2(mem_reg_2[3]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_94_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_95
       (.I0(mem_reg_0[2]),
        .I1(mem_reg_1[2]),
        .I2(mem_reg_2[2]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_95_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_96
       (.I0(mem_reg_0[1]),
        .I1(mem_reg_1[1]),
        .I2(mem_reg_2[1]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_96_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_97
       (.I0(mem_reg_0[0]),
        .I1(mem_reg_1[0]),
        .I2(mem_reg_2[0]),
        .I3(\banks[0].rr_reg[0]_0_sn_1 ),
        .I4(\banks[0].rr_reg[0][0]_0 ),
        .I5(\banks[0].rr_reg[0][0]_1 ),
        .O(mem_reg_i_97_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    mem_reg_i_98
       (.I0(\banks[0].rr[0][1]_i_3_0 ),
        .I1(rst_n),
        .I2(\banks[0].rr[0][1]_i_3_1 [1]),
        .I3(\banks[0].rr[0][1]_i_3_1 [0]),
        .I4(\banks[0].rr[0][1]_i_3_1 [2]),
        .O(\request[0]0 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    mem_reg_i_99__0
       (.I0(p_0_in112_in),
        .I1(rst_n),
        .I2(\banks[0].rr[0][1]_i_3_2 [1]),
        .I3(\banks[0].rr[0][1]_i_3_2 [0]),
        .I4(\banks[0].rr[0][1]_i_3_2 [2]),
        .O(p_2_in));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'hACACAFA0)) 
    mem_reg_i_9_comp
       (.I0(mem_reg_7[3]),
        .I1(mem_reg_8[3]),
        .I2(p_3_in),
        .I3(mem_reg_i_58_n_0),
        .I4(\banks[0].rr_reg[0]_0_sn_1 ),
        .O(mem_reg_i_9_n_0));
endmodule

(* ORIG_REF_NAME = "memory_bank" *) 
module memory_bank_0
   (\banks[1].rr_reg[1]_0_sp_1 ,
    \banks[1].rr_reg[1][0]_0 ,
    \banks[1].rr_reg[1][0]_1 ,
    \banks[1].rr_reg[1][0]_2 ,
    rdata,
    Q,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    mem_reg_5,
    mem_reg_6,
    mem_reg_7,
    mem_reg_8,
    mem_reg_9,
    mem_reg_10,
    mem_reg_11,
    mem_reg_12,
    \banks[1].rr_reg[1] ,
    \banks[1].rr[1][1]_i_3_0 ,
    rst_n,
    \banks[1].rr[1][1]_i_3_1 ,
    p_0_in112_in,
    \banks[1].rr[1][1]_i_3_2 ,
    p_0_in114_in,
    \banks[1].rr[1][1]_i_3_3 ,
    p_0_in116_in,
    \banks[1].rr[1][1]_i_3_4 ,
    clk,
    p_0_in114_in_repN_2_alias,
    p_0_in112_in_repN_alias,
    p_0_in116_in_repN_3_alias,
    p_0_in116_in_repN_4_alias,
    \req_bank_reg[3][0]_repN_alias ,
    \req_bank_reg[3][0]_repN_3_alias ,
    \req_bank_reg[3][1]_repN_alias ,
    \req_bank_reg[3][1]_repN_1_alias );
  output \banks[1].rr_reg[1]_0_sp_1 ;
  output \banks[1].rr_reg[1][0]_0 ;
  output \banks[1].rr_reg[1][0]_1 ;
  output \banks[1].rr_reg[1][0]_2 ;
  output [31:0]rdata;
  input [3:0]Q;
  input [3:0]mem_reg_0;
  input [3:0]mem_reg_1;
  input [3:0]mem_reg_2;
  input [31:0]mem_reg_3;
  input [31:0]mem_reg_4;
  input [31:0]mem_reg_5;
  input [31:0]mem_reg_6;
  input [9:0]mem_reg_7;
  input [9:0]mem_reg_8;
  input [9:0]mem_reg_9;
  input [9:0]mem_reg_10;
  input [3:0]mem_reg_11;
  input [3:0]mem_reg_12;
  input [1:0]\banks[1].rr_reg[1] ;
  input \banks[1].rr[1][1]_i_3_0 ;
  input rst_n;
  input [2:0]\banks[1].rr[1][1]_i_3_1 ;
  input p_0_in112_in;
  input [2:0]\banks[1].rr[1][1]_i_3_2 ;
  input p_0_in114_in;
  input [2:0]\banks[1].rr[1][1]_i_3_3 ;
  input p_0_in116_in;
  input [2:0]\banks[1].rr[1][1]_i_3_4 ;
  input clk;
  input p_0_in114_in_repN_2_alias;
  input p_0_in112_in_repN_alias;
  input p_0_in116_in_repN_3_alias;
  input p_0_in116_in_repN_4_alias;
  input \req_bank_reg[3][0]_repN_alias ;
  input \req_bank_reg[3][0]_repN_3_alias ;
  input \req_bank_reg[3][1]_repN_alias ;
  input \req_bank_reg[3][1]_repN_1_alias ;

  wire [3:0]Q;
  wire \banks[1].rr[1][1]_i_3_0 ;
  wire [2:0]\banks[1].rr[1][1]_i_3_1 ;
  wire [2:0]\banks[1].rr[1][1]_i_3_2 ;
  wire [2:0]\banks[1].rr[1][1]_i_3_3 ;
  wire [2:0]\banks[1].rr[1][1]_i_3_4 ;
  wire [1:0]\banks[1].rr_reg[1] ;
  wire \banks[1].rr_reg[1][0]_0 ;
  wire \banks[1].rr_reg[1][0]_1 ;
  wire \banks[1].rr_reg[1][0]_2 ;
  wire \banks[1].rr_reg[1]_0_sn_1 ;
  wire clk;
  wire [3:0]mem_reg_0;
  wire [3:0]mem_reg_1;
  wire [9:0]mem_reg_10;
  wire [3:0]mem_reg_11;
  wire [3:0]mem_reg_12;
  wire [3:0]mem_reg_2;
  wire [31:0]mem_reg_3;
  wire [31:0]mem_reg_4;
  wire [31:0]mem_reg_5;
  wire [31:0]mem_reg_6;
  wire [9:0]mem_reg_7;
  wire [9:0]mem_reg_8;
  wire [9:0]mem_reg_9;
  wire mem_reg_i_10__6_n_0;
  wire mem_reg_i_11__6_n_0;
  wire mem_reg_i_12__6_n_0;
  wire mem_reg_i_13__6_n_0;
  wire mem_reg_i_14__6_n_0;
  wire mem_reg_i_15__6_n_0;
  wire mem_reg_i_16__6_n_0;
  wire mem_reg_i_17__6_n_0;
  wire mem_reg_i_18__6_n_0;
  wire mem_reg_i_19__6_n_0;
  wire mem_reg_i_1__0_n_0;
  wire mem_reg_i_20__6_n_0;
  wire mem_reg_i_21__6_n_0;
  wire mem_reg_i_22__6_n_0;
  wire mem_reg_i_23__6_n_0;
  wire mem_reg_i_24__6_n_0;
  wire mem_reg_i_25__6_n_0;
  wire mem_reg_i_26__6_n_0;
  wire mem_reg_i_27__6_n_0;
  wire mem_reg_i_28__6_n_0;
  wire mem_reg_i_29__6_n_0;
  wire mem_reg_i_2__0_n_0;
  wire mem_reg_i_30__6_n_0;
  wire mem_reg_i_31__6_n_0;
  wire mem_reg_i_32__6_n_0;
  wire mem_reg_i_33__6_n_0;
  wire mem_reg_i_34__6_n_0;
  wire mem_reg_i_35__6_n_0;
  wire mem_reg_i_36__6_n_0;
  wire mem_reg_i_37__6_n_0;
  wire mem_reg_i_38__6_n_0;
  wire mem_reg_i_39__6_n_0;
  wire mem_reg_i_3__6_n_0;
  wire mem_reg_i_40__6_n_0;
  wire mem_reg_i_41__6_n_0;
  wire mem_reg_i_42__6_n_0;
  wire mem_reg_i_43__6_n_0;
  wire mem_reg_i_44__6_n_0;
  wire mem_reg_i_45__6_n_0;
  wire mem_reg_i_46__6_n_0;
  wire mem_reg_i_47__6_n_0;
  wire mem_reg_i_48__6_n_0;
  wire mem_reg_i_49__6_n_0;
  wire mem_reg_i_4__6_n_0;
  wire mem_reg_i_51__6_n_0;
  wire mem_reg_i_52__6_n_0;
  wire mem_reg_i_53__6_n_0;
  wire mem_reg_i_54__6_n_0;
  wire mem_reg_i_55__6_n_0;
  wire mem_reg_i_56__6_n_0;
  wire mem_reg_i_57__6_n_0;
  wire mem_reg_i_58__6_n_0;
  wire mem_reg_i_59__6_n_0;
  wire mem_reg_i_5__6_n_0;
  wire mem_reg_i_60__6_n_0;
  wire mem_reg_i_61__6_n_0;
  wire mem_reg_i_62__6_n_0;
  wire mem_reg_i_63__6_n_0;
  wire mem_reg_i_64__6_n_0;
  wire mem_reg_i_65__6_n_0;
  wire mem_reg_i_66__6_n_0;
  wire mem_reg_i_67__6_n_0;
  wire mem_reg_i_68__6_n_0;
  wire mem_reg_i_69__6_n_0;
  wire mem_reg_i_6__6_n_0;
  wire mem_reg_i_70__6_n_0;
  wire mem_reg_i_71__6_n_0;
  wire mem_reg_i_72__6_n_0;
  wire mem_reg_i_73__6_n_0;
  wire mem_reg_i_74__6_n_0;
  wire mem_reg_i_75__6_n_0;
  wire mem_reg_i_76__6_n_0;
  wire mem_reg_i_77__6_n_0;
  wire mem_reg_i_78__6_n_0;
  wire mem_reg_i_79__6_n_0;
  wire mem_reg_i_7__6_n_0;
  wire mem_reg_i_80__6_n_0;
  wire mem_reg_i_81__6_n_0;
  wire mem_reg_i_82__6_n_0;
  wire mem_reg_i_83__6_n_0;
  wire mem_reg_i_84__6_n_0;
  wire mem_reg_i_85__6_n_0;
  wire mem_reg_i_86__6_n_0;
  wire mem_reg_i_87__6_n_0;
  wire mem_reg_i_88__6_n_0;
  wire mem_reg_i_89__6_n_0;
  wire mem_reg_i_8__6_n_0;
  wire mem_reg_i_90__6_n_0;
  wire mem_reg_i_91__6_n_0;
  wire mem_reg_i_92__6_n_0;
  wire mem_reg_i_93__6_n_0;
  wire mem_reg_i_94__6_n_0;
  wire mem_reg_i_95__6_n_0;
  wire mem_reg_i_96__6_n_0;
  wire mem_reg_i_97__6_n_0;
  wire mem_reg_i_9__6_n_0;
  wire p_0_in112_in;
  wire p_0_in112_in_repN_alias;
  wire p_0_in114_in;
  wire p_0_in114_in_repN_2_alias;
  wire p_0_in116_in;
  wire p_0_in116_in_repN_3_alias;
  wire p_0_in116_in_repN_4_alias;
  wire [31:0]rdata;
  wire \req_bank_reg[3][0]_repN_3_alias ;
  wire \req_bank_reg[3][0]_repN_alias ;
  wire \req_bank_reg[3][1]_repN_1_alias ;
  wire \req_bank_reg[3][1]_repN_alias ;
  wire \request[1]0 ;
  wire \request[1]0104_out ;
  wire \request[1]0104_out_repN ;
  wire \request[1]0107_out ;
  wire \request[1]0107_out_repN ;
  wire \request[1]0107_out_repN_1 ;
  wire \request[1]0110_out ;
  wire \request[1]0110_out_repN ;
  wire rst_n;
  wire NLW_mem_reg_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_DOADO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_RDADDRECC_UNCONNECTED;

  assign \banks[1].rr_reg[1]_0_sp_1  = \banks[1].rr_reg[1]_0_sn_1 ;
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h0C0F333700000000)) 
    \banks[1].rr[1][1]_i_2 
       (.I0(\request[1]0104_out_repN ),
        .I1(\banks[1].rr_reg[1] [0]),
        .I2(\request[1]0110_out ),
        .I3(\request[1]0107_out_repN ),
        .I4(\banks[1].rr_reg[1] [1]),
        .I5(\request[1]0 ),
        .O(\banks[1].rr_reg[1][0]_1 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h00AA00000BFF0000)) 
    \banks[1].rr[1][1]_i_3 
       (.I0(\banks[1].rr_reg[1] [0]),
        .I1(\request[1]0107_out_repN_1 ),
        .I2(\request[1]0110_out_repN ),
        .I3(\banks[1].rr_reg[1] [1]),
        .I4(\request[1]0104_out ),
        .I5(\request[1]0 ),
        .O(\banks[1].rr_reg[1][0]_2 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h300030003C007F00)) 
    \banks[1].rr[1][1]_i_4 
       (.I0(\request[1]0110_out ),
        .I1(\banks[1].rr_reg[1] [0]),
        .I2(\banks[1].rr_reg[1] [1]),
        .I3(\request[1]0107_out_repN ),
        .I4(\request[1]0 ),
        .I5(\request[1]0104_out_repN ),
        .O(\banks[1].rr_reg[1][0]_0 ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "memory_bank/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(36),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(36)) 
    mem_reg
       (.ADDRARDADDR({1'b1,mem_reg_i_3__6_n_0,mem_reg_i_4__6_n_0,mem_reg_i_5__6_n_0,mem_reg_i_6__6_n_0,mem_reg_i_7__6_n_0,mem_reg_i_8__6_n_0,mem_reg_i_9__6_n_0,mem_reg_i_10__6_n_0,mem_reg_i_11__6_n_0,mem_reg_i_12__6_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({1'b1,mem_reg_i_3__6_n_0,mem_reg_i_4__6_n_0,mem_reg_i_5__6_n_0,mem_reg_i_6__6_n_0,mem_reg_i_7__6_n_0,mem_reg_i_8__6_n_0,mem_reg_i_9__6_n_0,mem_reg_i_10__6_n_0,mem_reg_i_11__6_n_0,mem_reg_i_12__6_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b1),
        .CASCADEOUTA(NLW_mem_reg_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DBITERR(NLW_mem_reg_DBITERR_UNCONNECTED),
        .DIADI({mem_reg_i_13__6_n_0,mem_reg_i_14__6_n_0,mem_reg_i_15__6_n_0,mem_reg_i_16__6_n_0,mem_reg_i_17__6_n_0,mem_reg_i_18__6_n_0,mem_reg_i_19__6_n_0,mem_reg_i_20__6_n_0,mem_reg_i_21__6_n_0,mem_reg_i_22__6_n_0,mem_reg_i_23__6_n_0,mem_reg_i_24__6_n_0,mem_reg_i_25__6_n_0,mem_reg_i_26__6_n_0,mem_reg_i_27__6_n_0,mem_reg_i_28__6_n_0,mem_reg_i_29__6_n_0,mem_reg_i_30__6_n_0,mem_reg_i_31__6_n_0,mem_reg_i_32__6_n_0,mem_reg_i_33__6_n_0,mem_reg_i_34__6_n_0,mem_reg_i_35__6_n_0,mem_reg_i_36__6_n_0,mem_reg_i_37__6_n_0,mem_reg_i_38__6_n_0,mem_reg_i_39__6_n_0,mem_reg_i_40__6_n_0,mem_reg_i_41__6_n_0,mem_reg_i_42__6_n_0,mem_reg_i_43__6_n_0,mem_reg_i_44__6_n_0}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0,1'b0,1'b0}),
        .DOADO(NLW_mem_reg_DOADO_UNCONNECTED[31:0]),
        .DOBDO(rdata),
        .DOPADOP(NLW_mem_reg_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(mem_reg_i_1__0_n_0),
        .ENBWREN(mem_reg_i_2__0_n_0),
        .INJECTDBITERR(NLW_mem_reg_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_SBITERR_UNCONNECTED),
        .WEA({mem_reg_i_45__6_n_0,mem_reg_i_46__6_n_0,mem_reg_i_47__6_n_0,mem_reg_i_48__6_n_0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_100__5
       (.I0(p_0_in116_in_repN_3_alias),
        .I1(rst_n),
        .I2(\req_bank_reg[3][1]_repN_1_alias ),
        .I3(\req_bank_reg[3][0]_repN_3_alias ),
        .I4(\banks[1].rr[1][1]_i_3_4 [2]),
        .O(\request[1]0110_out ));
  (* ORIG_CELL_NAME = "mem_reg_i_100__5" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_100__5_replica
       (.I0(p_0_in116_in_repN_4_alias),
        .I1(rst_n),
        .I2(\req_bank_reg[3][1]_repN_alias ),
        .I3(\req_bank_reg[3][0]_repN_alias ),
        .I4(\banks[1].rr[1][1]_i_3_4 [2]),
        .O(\request[1]0110_out_repN ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_101__5
       (.I0(p_0_in114_in_repN_2_alias),
        .I1(rst_n),
        .I2(\banks[1].rr[1][1]_i_3_3 [1]),
        .I3(\banks[1].rr[1][1]_i_3_3 [0]),
        .I4(\banks[1].rr[1][1]_i_3_3 [2]),
        .O(\request[1]0107_out ));
  (* ORIG_CELL_NAME = "mem_reg_i_101__5" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_101__5_replica
       (.I0(p_0_in114_in_repN_2_alias),
        .I1(rst_n),
        .I2(\banks[1].rr[1][1]_i_3_3 [1]),
        .I3(\banks[1].rr[1][1]_i_3_3 [0]),
        .I4(\banks[1].rr[1][1]_i_3_3 [2]),
        .O(\request[1]0107_out_repN ));
  (* ORIG_CELL_NAME = "mem_reg_i_101__5" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_101__5_replica_1
       (.I0(p_0_in114_in_repN_2_alias),
        .I1(rst_n),
        .I2(\banks[1].rr[1][1]_i_3_3 [1]),
        .I3(\banks[1].rr[1][1]_i_3_3 [0]),
        .I4(\banks[1].rr[1][1]_i_3_3 [2]),
        .O(\request[1]0107_out_repN_1 ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_10__6
       (.I0(mem_reg_i_59__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_7[2]),
        .O(mem_reg_i_10__6_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_11__6
       (.I0(mem_reg_i_60__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_7[1]),
        .O(mem_reg_i_11__6_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_12__6
       (.I0(mem_reg_i_61__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_7[0]),
        .O(mem_reg_i_12__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_13__6
       (.I0(mem_reg_i_62__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[31]),
        .O(mem_reg_i_13__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_14__6
       (.I0(mem_reg_i_63__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[30]),
        .O(mem_reg_i_14__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_15__6
       (.I0(mem_reg_i_64__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[29]),
        .O(mem_reg_i_15__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_16__6
       (.I0(mem_reg_i_65__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[28]),
        .O(mem_reg_i_16__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_17__6
       (.I0(mem_reg_i_66__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[27]),
        .O(mem_reg_i_17__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_18__6
       (.I0(mem_reg_i_67__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[26]),
        .O(mem_reg_i_18__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_19__6
       (.I0(mem_reg_i_68__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[25]),
        .O(mem_reg_i_19__6_n_0));
  LUT5 #(
    .INIT(32'h0ACC0A00)) 
    mem_reg_i_1__0
       (.I0(mem_reg_11[3]),
        .I1(mem_reg_i_49__6_n_0),
        .I2(mem_reg_12[3]),
        .I3(\banks[1].rr_reg[1]_0_sn_1 ),
        .I4(mem_reg_i_51__6_n_0),
        .O(mem_reg_i_1__0_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_20__6
       (.I0(mem_reg_i_69__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[24]),
        .O(mem_reg_i_20__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_21__6
       (.I0(mem_reg_i_70__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[23]),
        .O(mem_reg_i_21__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_22__6
       (.I0(mem_reg_i_71__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[22]),
        .O(mem_reg_i_22__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_23__6
       (.I0(mem_reg_i_72__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[21]),
        .O(mem_reg_i_23__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_24__6
       (.I0(mem_reg_i_73__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[20]),
        .O(mem_reg_i_24__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_25__6
       (.I0(mem_reg_i_74__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[19]),
        .O(mem_reg_i_25__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_26__6
       (.I0(mem_reg_i_75__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[18]),
        .O(mem_reg_i_26__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_27__6
       (.I0(mem_reg_i_76__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[17]),
        .O(mem_reg_i_27__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_28__6
       (.I0(mem_reg_i_77__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[16]),
        .O(mem_reg_i_28__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_29__6
       (.I0(mem_reg_i_78__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[15]),
        .O(mem_reg_i_29__6_n_0));
  LUT5 #(
    .INIT(32'h050005CC)) 
    mem_reg_i_2__0
       (.I0(mem_reg_12[3]),
        .I1(mem_reg_i_51__6_n_0),
        .I2(mem_reg_11[3]),
        .I3(\banks[1].rr_reg[1]_0_sn_1 ),
        .I4(mem_reg_i_49__6_n_0),
        .O(mem_reg_i_2__0_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_30__6
       (.I0(mem_reg_i_79__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[14]),
        .O(mem_reg_i_30__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_31__6
       (.I0(mem_reg_i_80__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[13]),
        .O(mem_reg_i_31__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_32__6
       (.I0(mem_reg_i_81__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[12]),
        .O(mem_reg_i_32__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_33__6
       (.I0(mem_reg_i_82__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[11]),
        .O(mem_reg_i_33__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_34__6
       (.I0(mem_reg_i_83__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[10]),
        .O(mem_reg_i_34__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_35__6
       (.I0(mem_reg_i_84__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[9]),
        .O(mem_reg_i_35__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_36__6
       (.I0(mem_reg_i_85__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[8]),
        .O(mem_reg_i_36__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_37__6
       (.I0(mem_reg_i_86__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[7]),
        .O(mem_reg_i_37__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_38__6
       (.I0(mem_reg_i_87__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[6]),
        .O(mem_reg_i_38__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_39__6
       (.I0(mem_reg_i_88__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[5]),
        .O(mem_reg_i_39__6_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_3__6
       (.I0(mem_reg_i_52__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_7[9]),
        .O(mem_reg_i_3__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_40__6
       (.I0(mem_reg_i_89__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[4]),
        .O(mem_reg_i_40__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_41__6
       (.I0(mem_reg_i_90__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[3]),
        .O(mem_reg_i_41__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_42__6
       (.I0(mem_reg_i_91__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[2]),
        .O(mem_reg_i_42__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_43__6
       (.I0(mem_reg_i_92__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[1]),
        .O(mem_reg_i_43__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_44__6
       (.I0(mem_reg_i_93__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_3[0]),
        .O(mem_reg_i_44__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_45__6
       (.I0(mem_reg_i_94__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(Q[3]),
        .O(mem_reg_i_45__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_46__6
       (.I0(mem_reg_i_95__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(Q[2]),
        .O(mem_reg_i_46__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_47__6
       (.I0(mem_reg_i_96__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(Q[1]),
        .O(mem_reg_i_47__6_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_48__6
       (.I0(mem_reg_i_97__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(Q[0]),
        .O(mem_reg_i_48__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_49__6
       (.I0(mem_reg_11[2]),
        .I1(mem_reg_11[0]),
        .I2(mem_reg_11[1]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_49__6_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_4__6
       (.I0(mem_reg_i_53__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_7[8]),
        .O(mem_reg_i_4__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h88880000CCEF0000)) 
    mem_reg_i_50__6
       (.I0(\banks[1].rr_reg[1] [0]),
        .I1(\banks[1].rr_reg[1] [1]),
        .I2(\request[1]0 ),
        .I3(\request[1]0104_out ),
        .I4(\request[1]0110_out ),
        .I5(\request[1]0107_out ),
        .O(\banks[1].rr_reg[1]_0_sn_1 ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT6 #(
    .INIT(64'h550F550F55335500)) 
    mem_reg_i_51__6
       (.I0(mem_reg_12[2]),
        .I1(mem_reg_12[0]),
        .I2(mem_reg_12[1]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_51__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_52__6
       (.I0(mem_reg_8[9]),
        .I1(mem_reg_9[9]),
        .I2(mem_reg_10[9]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_52__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_53__6
       (.I0(mem_reg_8[8]),
        .I1(mem_reg_9[8]),
        .I2(mem_reg_10[8]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_53__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_54__6
       (.I0(mem_reg_8[7]),
        .I1(mem_reg_9[7]),
        .I2(mem_reg_10[7]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_54__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_55__6
       (.I0(mem_reg_8[6]),
        .I1(mem_reg_9[6]),
        .I2(mem_reg_10[6]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_55__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_56__6
       (.I0(mem_reg_8[5]),
        .I1(mem_reg_9[5]),
        .I2(mem_reg_10[5]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_56__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_57__6
       (.I0(mem_reg_8[4]),
        .I1(mem_reg_9[4]),
        .I2(mem_reg_10[4]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_57__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_58__6
       (.I0(mem_reg_8[3]),
        .I1(mem_reg_9[3]),
        .I2(mem_reg_10[3]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_58__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_59__6
       (.I0(mem_reg_8[2]),
        .I1(mem_reg_9[2]),
        .I2(mem_reg_10[2]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_59__6_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_5__6
       (.I0(mem_reg_i_54__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_7[7]),
        .O(mem_reg_i_5__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_60__6
       (.I0(mem_reg_8[1]),
        .I1(mem_reg_9[1]),
        .I2(mem_reg_10[1]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_60__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_61__6
       (.I0(mem_reg_8[0]),
        .I1(mem_reg_9[0]),
        .I2(mem_reg_10[0]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_61__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_62__6
       (.I0(mem_reg_4[31]),
        .I1(mem_reg_5[31]),
        .I2(mem_reg_6[31]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_62__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_63__6
       (.I0(mem_reg_4[30]),
        .I1(mem_reg_5[30]),
        .I2(mem_reg_6[30]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_63__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_64__6
       (.I0(mem_reg_4[29]),
        .I1(mem_reg_5[29]),
        .I2(mem_reg_6[29]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_64__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_65__6
       (.I0(mem_reg_4[28]),
        .I1(mem_reg_5[28]),
        .I2(mem_reg_6[28]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_65__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_66__6
       (.I0(mem_reg_4[27]),
        .I1(mem_reg_5[27]),
        .I2(mem_reg_6[27]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_66__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_67__6
       (.I0(mem_reg_4[26]),
        .I1(mem_reg_5[26]),
        .I2(mem_reg_6[26]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_67__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_68__6
       (.I0(mem_reg_4[25]),
        .I1(mem_reg_5[25]),
        .I2(mem_reg_6[25]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_68__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_69__6
       (.I0(mem_reg_4[24]),
        .I1(mem_reg_5[24]),
        .I2(mem_reg_6[24]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_69__6_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_6__6
       (.I0(mem_reg_i_55__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_7[6]),
        .O(mem_reg_i_6__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_70__6
       (.I0(mem_reg_4[23]),
        .I1(mem_reg_5[23]),
        .I2(mem_reg_6[23]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_70__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_71__6
       (.I0(mem_reg_4[22]),
        .I1(mem_reg_5[22]),
        .I2(mem_reg_6[22]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_71__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_72__6
       (.I0(mem_reg_4[21]),
        .I1(mem_reg_5[21]),
        .I2(mem_reg_6[21]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_72__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_73__6
       (.I0(mem_reg_4[20]),
        .I1(mem_reg_5[20]),
        .I2(mem_reg_6[20]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_73__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_74__6
       (.I0(mem_reg_4[19]),
        .I1(mem_reg_5[19]),
        .I2(mem_reg_6[19]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_74__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_75__6
       (.I0(mem_reg_4[18]),
        .I1(mem_reg_5[18]),
        .I2(mem_reg_6[18]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_75__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_76__6
       (.I0(mem_reg_4[17]),
        .I1(mem_reg_5[17]),
        .I2(mem_reg_6[17]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_76__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_77__6
       (.I0(mem_reg_4[16]),
        .I1(mem_reg_5[16]),
        .I2(mem_reg_6[16]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_77__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_78__6
       (.I0(mem_reg_4[15]),
        .I1(mem_reg_5[15]),
        .I2(mem_reg_6[15]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_78__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_79__6
       (.I0(mem_reg_4[14]),
        .I1(mem_reg_5[14]),
        .I2(mem_reg_6[14]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_79__6_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_7__6
       (.I0(mem_reg_i_56__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_7[5]),
        .O(mem_reg_i_7__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_80__6
       (.I0(mem_reg_4[13]),
        .I1(mem_reg_5[13]),
        .I2(mem_reg_6[13]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_80__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_81__6
       (.I0(mem_reg_4[12]),
        .I1(mem_reg_5[12]),
        .I2(mem_reg_6[12]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_81__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_82__6
       (.I0(mem_reg_4[11]),
        .I1(mem_reg_5[11]),
        .I2(mem_reg_6[11]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_82__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_83__6
       (.I0(mem_reg_4[10]),
        .I1(mem_reg_5[10]),
        .I2(mem_reg_6[10]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_83__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_84__6
       (.I0(mem_reg_4[9]),
        .I1(mem_reg_5[9]),
        .I2(mem_reg_6[9]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_84__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_85__6
       (.I0(mem_reg_4[8]),
        .I1(mem_reg_5[8]),
        .I2(mem_reg_6[8]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_85__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_86__6
       (.I0(mem_reg_4[7]),
        .I1(mem_reg_5[7]),
        .I2(mem_reg_6[7]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_86__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_87__6
       (.I0(mem_reg_4[6]),
        .I1(mem_reg_5[6]),
        .I2(mem_reg_6[6]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_87__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_88__6
       (.I0(mem_reg_4[5]),
        .I1(mem_reg_5[5]),
        .I2(mem_reg_6[5]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_88__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_89__6
       (.I0(mem_reg_4[4]),
        .I1(mem_reg_5[4]),
        .I2(mem_reg_6[4]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_89__6_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_8__6
       (.I0(mem_reg_i_57__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_7[4]),
        .O(mem_reg_i_8__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_90__6
       (.I0(mem_reg_4[3]),
        .I1(mem_reg_5[3]),
        .I2(mem_reg_6[3]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_90__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_91__6
       (.I0(mem_reg_4[2]),
        .I1(mem_reg_5[2]),
        .I2(mem_reg_6[2]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_91__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_92__6
       (.I0(mem_reg_4[1]),
        .I1(mem_reg_5[1]),
        .I2(mem_reg_6[1]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_92__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_93__6
       (.I0(mem_reg_4[0]),
        .I1(mem_reg_5[0]),
        .I2(mem_reg_6[0]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_93__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_94__6
       (.I0(mem_reg_0[3]),
        .I1(mem_reg_1[3]),
        .I2(mem_reg_2[3]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_94__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_95__6
       (.I0(mem_reg_0[2]),
        .I1(mem_reg_1[2]),
        .I2(mem_reg_2[2]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_95__6_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_96__6
       (.I0(mem_reg_0[1]),
        .I1(mem_reg_1[1]),
        .I2(mem_reg_2[1]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_96__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_97__6
       (.I0(mem_reg_0[0]),
        .I1(mem_reg_1[0]),
        .I2(mem_reg_2[0]),
        .I3(\banks[1].rr_reg[1][0]_0 ),
        .I4(\banks[1].rr_reg[1][0]_1 ),
        .I5(\banks[1].rr_reg[1][0]_2 ),
        .O(mem_reg_i_97__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_98__6
       (.I0(\banks[1].rr[1][1]_i_3_0 ),
        .I1(rst_n),
        .I2(\banks[1].rr[1][1]_i_3_1 [1]),
        .I3(\banks[1].rr[1][1]_i_3_1 [0]),
        .I4(\banks[1].rr[1][1]_i_3_1 [2]),
        .O(\request[1]0 ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_99__6
       (.I0(p_0_in112_in_repN_alias),
        .I1(rst_n),
        .I2(\banks[1].rr[1][1]_i_3_2 [1]),
        .I3(\banks[1].rr[1][1]_i_3_2 [0]),
        .I4(\banks[1].rr[1][1]_i_3_2 [2]),
        .O(\request[1]0104_out ));
  (* ORIG_CELL_NAME = "mem_reg_i_99__6" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_99__6_replica
       (.I0(p_0_in112_in_repN_alias),
        .I1(rst_n),
        .I2(\banks[1].rr[1][1]_i_3_2 [1]),
        .I3(\banks[1].rr[1][1]_i_3_2 [0]),
        .I4(\banks[1].rr[1][1]_i_3_2 [2]),
        .O(\request[1]0104_out_repN ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_9__6
       (.I0(mem_reg_i_58__6_n_0),
        .I1(\banks[1].rr_reg[1]_0_sn_1 ),
        .I2(mem_reg_7[3]),
        .O(mem_reg_i_9__6_n_0));
endmodule

(* ORIG_REF_NAME = "memory_bank" *) 
module memory_bank_1
   (\banks[2].rr_reg[2]_0_sp_1 ,
    \banks[2].rr_reg[2][0]_0 ,
    \banks[2].rr_reg[2][0]_1 ,
    \banks[2].rr_reg[2][0]_2 ,
    rdata,
    Q,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    mem_reg_5,
    mem_reg_6,
    mem_reg_7,
    mem_reg_8,
    mem_reg_9,
    mem_reg_10,
    mem_reg_11,
    mem_reg_12,
    \banks[2].rr_reg[2] ,
    \banks[2].rr[2][1]_i_3_0 ,
    rst_n,
    \banks[2].rr[2][1]_i_3_1 ,
    p_0_in112_in,
    \banks[2].rr[2][1]_i_3_2 ,
    p_0_in114_in,
    \banks[2].rr[2][1]_i_3_3 ,
    p_0_in116_in,
    \banks[2].rr[2][1]_i_3_4 ,
    clk,
    p_0_in114_in_repN_alias,
    p_0_in116_in_repN_3_alias,
    p_0_in116_in_repN_5_alias,
    \req_bank_reg[3][0]_repN_1_alias ,
    \req_bank_reg[3][1]_repN_2_alias ,
    \queued_reg_n_0_[0]_repN_alias );
  output \banks[2].rr_reg[2]_0_sp_1 ;
  output \banks[2].rr_reg[2][0]_0 ;
  output \banks[2].rr_reg[2][0]_1 ;
  output \banks[2].rr_reg[2][0]_2 ;
  output [31:0]rdata;
  input [3:0]Q;
  input [3:0]mem_reg_0;
  input [3:0]mem_reg_1;
  input [3:0]mem_reg_2;
  input [31:0]mem_reg_3;
  input [31:0]mem_reg_4;
  input [31:0]mem_reg_5;
  input [31:0]mem_reg_6;
  input [9:0]mem_reg_7;
  input [9:0]mem_reg_8;
  input [9:0]mem_reg_9;
  input [9:0]mem_reg_10;
  input [3:0]mem_reg_11;
  input [3:0]mem_reg_12;
  input [1:0]\banks[2].rr_reg[2] ;
  input \banks[2].rr[2][1]_i_3_0 ;
  input rst_n;
  input [2:0]\banks[2].rr[2][1]_i_3_1 ;
  input p_0_in112_in;
  input [2:0]\banks[2].rr[2][1]_i_3_2 ;
  input p_0_in114_in;
  input [2:0]\banks[2].rr[2][1]_i_3_3 ;
  input p_0_in116_in;
  input [2:0]\banks[2].rr[2][1]_i_3_4 ;
  input clk;
  input p_0_in114_in_repN_alias;
  input p_0_in116_in_repN_3_alias;
  input p_0_in116_in_repN_5_alias;
  input \req_bank_reg[3][0]_repN_1_alias ;
  input \req_bank_reg[3][1]_repN_2_alias ;
  input \queued_reg_n_0_[0]_repN_alias ;

  wire [3:0]Q;
  wire \banks[2].rr[2][1]_i_3_0 ;
  wire [2:0]\banks[2].rr[2][1]_i_3_1 ;
  wire [2:0]\banks[2].rr[2][1]_i_3_2 ;
  wire [2:0]\banks[2].rr[2][1]_i_3_3 ;
  wire [2:0]\banks[2].rr[2][1]_i_3_4 ;
  wire [1:0]\banks[2].rr_reg[2] ;
  wire \banks[2].rr_reg[2][0]_0 ;
  wire \banks[2].rr_reg[2][0]_0_repN ;
  wire \banks[2].rr_reg[2][0]_1 ;
  wire \banks[2].rr_reg[2][0]_2 ;
  wire \banks[2].rr_reg[2]_0_sn_1 ;
  wire clk;
  wire [3:0]mem_reg_0;
  wire [3:0]mem_reg_1;
  wire [9:0]mem_reg_10;
  wire [3:0]mem_reg_11;
  wire [3:0]mem_reg_12;
  wire [3:0]mem_reg_2;
  wire [31:0]mem_reg_3;
  wire [31:0]mem_reg_4;
  wire [31:0]mem_reg_5;
  wire [31:0]mem_reg_6;
  wire [9:0]mem_reg_7;
  wire [9:0]mem_reg_8;
  wire [9:0]mem_reg_9;
  wire mem_reg_i_10__5_n_0;
  wire mem_reg_i_11__5_n_0;
  wire mem_reg_i_12__5_n_0;
  wire mem_reg_i_13__5_n_0;
  wire mem_reg_i_14__5_n_0;
  wire mem_reg_i_15__5_n_0;
  wire mem_reg_i_16__5_n_0;
  wire mem_reg_i_17__5_n_0;
  wire mem_reg_i_18__5_n_0;
  wire mem_reg_i_19__5_n_0;
  wire mem_reg_i_1__1_n_0;
  wire mem_reg_i_20__5_n_0;
  wire mem_reg_i_21__5_n_0;
  wire mem_reg_i_22__5_n_0;
  wire mem_reg_i_23__5_n_0;
  wire mem_reg_i_24__5_n_0;
  wire mem_reg_i_25__5_n_0;
  wire mem_reg_i_26__5_n_0;
  wire mem_reg_i_27__5_n_0;
  wire mem_reg_i_28__5_n_0;
  wire mem_reg_i_29__5_n_0;
  wire mem_reg_i_2__1_n_0;
  wire mem_reg_i_30__5_n_0;
  wire mem_reg_i_31__5_n_0;
  wire mem_reg_i_32__5_n_0;
  wire mem_reg_i_33__5_n_0;
  wire mem_reg_i_34__5_n_0;
  wire mem_reg_i_35__5_n_0;
  wire mem_reg_i_36__5_n_0;
  wire mem_reg_i_37__5_n_0;
  wire mem_reg_i_38__5_n_0;
  wire mem_reg_i_39__5_n_0;
  wire mem_reg_i_3__5_n_0;
  wire mem_reg_i_40__5_n_0;
  wire mem_reg_i_41__5_n_0;
  wire mem_reg_i_42__5_n_0;
  wire mem_reg_i_43__5_n_0;
  wire mem_reg_i_44__5_n_0;
  wire mem_reg_i_45__5_n_0;
  wire mem_reg_i_46__5_n_0;
  wire mem_reg_i_47__5_n_0;
  wire mem_reg_i_48__5_n_0;
  wire mem_reg_i_49__5_n_0;
  wire mem_reg_i_4__5_n_0;
  wire mem_reg_i_51__5_n_0;
  wire mem_reg_i_52__5_n_0;
  wire mem_reg_i_53__5_n_0;
  wire mem_reg_i_54__5_n_0;
  wire mem_reg_i_55__5_n_0;
  wire mem_reg_i_56__5_n_0;
  wire mem_reg_i_57__5_n_0;
  wire mem_reg_i_58__5_n_0;
  wire mem_reg_i_59__5_n_0;
  wire mem_reg_i_5__5_n_0;
  wire mem_reg_i_60__5_n_0;
  wire mem_reg_i_61__5_n_0;
  wire mem_reg_i_62__5_n_0;
  wire mem_reg_i_63__5_n_0;
  wire mem_reg_i_64__5_n_0;
  wire mem_reg_i_65__5_n_0;
  wire mem_reg_i_66__5_n_0;
  wire mem_reg_i_67__5_n_0;
  wire mem_reg_i_68__5_n_0;
  wire mem_reg_i_69__5_n_0;
  wire mem_reg_i_6__5_n_0;
  wire mem_reg_i_70__5_n_0;
  wire mem_reg_i_71__5_n_0;
  wire mem_reg_i_72__5_n_0;
  wire mem_reg_i_73__5_n_0;
  wire mem_reg_i_74__5_n_0;
  wire mem_reg_i_75__5_n_0;
  wire mem_reg_i_76__5_n_0;
  wire mem_reg_i_77__5_n_0;
  wire mem_reg_i_78__5_n_0;
  wire mem_reg_i_79__5_n_0;
  wire mem_reg_i_7__5_n_0;
  wire mem_reg_i_80__5_n_0;
  wire mem_reg_i_81__5_n_0;
  wire mem_reg_i_82__5_n_0;
  wire mem_reg_i_83__5_n_0;
  wire mem_reg_i_84__5_n_0;
  wire mem_reg_i_85__5_n_0;
  wire mem_reg_i_86__5_n_0;
  wire mem_reg_i_87__5_n_0;
  wire mem_reg_i_88__5_n_0;
  wire mem_reg_i_89__5_n_0;
  wire mem_reg_i_8__5_n_0;
  wire mem_reg_i_90__5_n_0;
  wire mem_reg_i_91__5_n_0;
  wire mem_reg_i_92__5_n_0;
  wire mem_reg_i_93__5_n_0;
  wire mem_reg_i_94__5_n_0;
  wire mem_reg_i_95__5_n_0;
  wire mem_reg_i_96__5_n_0;
  wire mem_reg_i_97__5_n_0;
  wire mem_reg_i_9__5_n_0;
  wire p_0_in112_in;
  wire p_0_in114_in;
  wire p_0_in114_in_repN_alias;
  wire p_0_in116_in;
  wire p_0_in116_in_repN_3_alias;
  wire p_0_in116_in_repN_5_alias;
  wire \queued_reg_n_0_[0]_repN_alias ;
  wire [31:0]rdata;
  wire \req_bank_reg[3][0]_repN_1_alias ;
  wire \req_bank_reg[3][1]_repN_2_alias ;
  wire \request[2]0 ;
  wire \request[2]093_out ;
  wire \request[2]096_out ;
  wire \request[2]099_out ;
  wire \request[2]099_out_repN ;
  wire rst_n;
  wire NLW_mem_reg_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_DOADO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_RDADDRECC_UNCONNECTED;

  assign \banks[2].rr_reg[2]_0_sp_1  = \banks[2].rr_reg[2]_0_sn_1 ;
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h0C0F333700000000)) 
    \banks[2].rr[2][1]_i_2 
       (.I0(\request[2]093_out ),
        .I1(\banks[2].rr_reg[2] [0]),
        .I2(\request[2]099_out ),
        .I3(\request[2]096_out ),
        .I4(\banks[2].rr_reg[2] [1]),
        .I5(\request[2]0 ),
        .O(\banks[2].rr_reg[2][0]_1 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT PLACEMENT_OPT CRITICAL_CELL_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h00AA00000BFF0000)) 
    \banks[2].rr[2][1]_i_3 
       (.I0(\banks[2].rr_reg[2] [0]),
        .I1(\request[2]096_out ),
        .I2(\request[2]099_out_repN ),
        .I3(\banks[2].rr_reg[2] [1]),
        .I4(\request[2]093_out ),
        .I5(\request[2]0 ),
        .O(\banks[2].rr_reg[2][0]_2 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h300030003C007F00)) 
    \banks[2].rr[2][1]_i_4 
       (.I0(\request[2]099_out_repN ),
        .I1(\banks[2].rr_reg[2] [0]),
        .I2(\banks[2].rr_reg[2] [1]),
        .I3(\request[2]096_out ),
        .I4(\request[2]0 ),
        .I5(\request[2]093_out ),
        .O(\banks[2].rr_reg[2][0]_0 ));
  (* ORIG_CELL_NAME = "banks[2].rr[2][1]_i_4" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h300030003C007F00)) 
    \banks[2].rr[2][1]_i_4_replica 
       (.I0(\request[2]099_out ),
        .I1(\banks[2].rr_reg[2] [0]),
        .I2(\banks[2].rr_reg[2] [1]),
        .I3(\request[2]096_out ),
        .I4(\request[2]0 ),
        .I5(\request[2]093_out ),
        .O(\banks[2].rr_reg[2][0]_0_repN ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "memory_bank/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(36),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(36)) 
    mem_reg
       (.ADDRARDADDR({1'b1,mem_reg_i_3__5_n_0,mem_reg_i_4__5_n_0,mem_reg_i_5__5_n_0,mem_reg_i_6__5_n_0,mem_reg_i_7__5_n_0,mem_reg_i_8__5_n_0,mem_reg_i_9__5_n_0,mem_reg_i_10__5_n_0,mem_reg_i_11__5_n_0,mem_reg_i_12__5_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({1'b1,mem_reg_i_3__5_n_0,mem_reg_i_4__5_n_0,mem_reg_i_5__5_n_0,mem_reg_i_6__5_n_0,mem_reg_i_7__5_n_0,mem_reg_i_8__5_n_0,mem_reg_i_9__5_n_0,mem_reg_i_10__5_n_0,mem_reg_i_11__5_n_0,mem_reg_i_12__5_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b1),
        .CASCADEOUTA(NLW_mem_reg_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DBITERR(NLW_mem_reg_DBITERR_UNCONNECTED),
        .DIADI({mem_reg_i_13__5_n_0,mem_reg_i_14__5_n_0,mem_reg_i_15__5_n_0,mem_reg_i_16__5_n_0,mem_reg_i_17__5_n_0,mem_reg_i_18__5_n_0,mem_reg_i_19__5_n_0,mem_reg_i_20__5_n_0,mem_reg_i_21__5_n_0,mem_reg_i_22__5_n_0,mem_reg_i_23__5_n_0,mem_reg_i_24__5_n_0,mem_reg_i_25__5_n_0,mem_reg_i_26__5_n_0,mem_reg_i_27__5_n_0,mem_reg_i_28__5_n_0,mem_reg_i_29__5_n_0,mem_reg_i_30__5_n_0,mem_reg_i_31__5_n_0,mem_reg_i_32__5_n_0,mem_reg_i_33__5_n_0,mem_reg_i_34__5_n_0,mem_reg_i_35__5_n_0,mem_reg_i_36__5_n_0,mem_reg_i_37__5_n_0,mem_reg_i_38__5_n_0,mem_reg_i_39__5_n_0,mem_reg_i_40__5_n_0,mem_reg_i_41__5_n_0,mem_reg_i_42__5_n_0,mem_reg_i_43__5_n_0,mem_reg_i_44__5_n_0}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0,1'b0,1'b0}),
        .DOADO(NLW_mem_reg_DOADO_UNCONNECTED[31:0]),
        .DOBDO(rdata),
        .DOPADOP(NLW_mem_reg_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(mem_reg_i_1__1_n_0),
        .ENBWREN(mem_reg_i_2__1_n_0),
        .INJECTDBITERR(NLW_mem_reg_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_SBITERR_UNCONNECTED),
        .WEA({mem_reg_i_45__5_n_0,mem_reg_i_46__5_n_0,mem_reg_i_47__5_n_0,mem_reg_i_48__5_n_0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT FANOUT_OPT PLACEMENT_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_100__4
       (.I0(p_0_in116_in_repN_5_alias),
        .I1(rst_n),
        .I2(\req_bank_reg[3][0]_repN_1_alias ),
        .I3(\req_bank_reg[3][1]_repN_2_alias ),
        .I4(\banks[2].rr[2][1]_i_3_4 [2]),
        .O(\request[2]099_out ));
  (* ORIG_CELL_NAME = "mem_reg_i_100__4" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PIN_SWAP" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_100__4_replica
       (.I0(p_0_in116_in_repN_5_alias),
        .I1(rst_n),
        .I2(\req_bank_reg[3][0]_repN_1_alias ),
        .I3(\req_bank_reg[3][1]_repN_2_alias ),
        .I4(\banks[2].rr[2][1]_i_3_4 [2]),
        .O(\request[2]099_out_repN ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_101__4
       (.I0(p_0_in114_in_repN_alias),
        .I1(rst_n),
        .I2(\banks[2].rr[2][1]_i_3_3 [0]),
        .I3(\banks[2].rr[2][1]_i_3_3 [1]),
        .I4(\banks[2].rr[2][1]_i_3_3 [2]),
        .O(\request[2]096_out ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_10__5
       (.I0(mem_reg_i_59__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_7[2]),
        .O(mem_reg_i_10__5_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_11__5
       (.I0(mem_reg_i_60__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_7[1]),
        .O(mem_reg_i_11__5_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_12__5
       (.I0(mem_reg_i_61__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_7[0]),
        .O(mem_reg_i_12__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_13__5
       (.I0(mem_reg_i_62__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[31]),
        .O(mem_reg_i_13__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_14__5
       (.I0(mem_reg_i_63__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[30]),
        .O(mem_reg_i_14__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_15__5
       (.I0(mem_reg_i_64__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[29]),
        .O(mem_reg_i_15__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_16__5
       (.I0(mem_reg_i_65__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[28]),
        .O(mem_reg_i_16__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_17__5
       (.I0(mem_reg_i_66__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[27]),
        .O(mem_reg_i_17__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_18__5
       (.I0(mem_reg_i_67__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[26]),
        .O(mem_reg_i_18__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_19__5
       (.I0(mem_reg_i_68__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[25]),
        .O(mem_reg_i_19__5_n_0));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT5 #(
    .INIT(32'h0ACC0A00)) 
    mem_reg_i_1__1
       (.I0(mem_reg_11[3]),
        .I1(mem_reg_i_49__5_n_0),
        .I2(mem_reg_12[3]),
        .I3(\banks[2].rr_reg[2]_0_sn_1 ),
        .I4(mem_reg_i_51__5_n_0),
        .O(mem_reg_i_1__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_20__5
       (.I0(mem_reg_i_69__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[24]),
        .O(mem_reg_i_20__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_21__5
       (.I0(mem_reg_i_70__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[23]),
        .O(mem_reg_i_21__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_22__5
       (.I0(mem_reg_i_71__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[22]),
        .O(mem_reg_i_22__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_23__5
       (.I0(mem_reg_i_72__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[21]),
        .O(mem_reg_i_23__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_24__5
       (.I0(mem_reg_i_73__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[20]),
        .O(mem_reg_i_24__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_25__5
       (.I0(mem_reg_i_74__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[19]),
        .O(mem_reg_i_25__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_26__5
       (.I0(mem_reg_i_75__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[18]),
        .O(mem_reg_i_26__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_27__5
       (.I0(mem_reg_i_76__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[17]),
        .O(mem_reg_i_27__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_28__5
       (.I0(mem_reg_i_77__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[16]),
        .O(mem_reg_i_28__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_29__5
       (.I0(mem_reg_i_78__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[15]),
        .O(mem_reg_i_29__5_n_0));
  LUT5 #(
    .INIT(32'h050005CC)) 
    mem_reg_i_2__1
       (.I0(mem_reg_12[3]),
        .I1(mem_reg_i_51__5_n_0),
        .I2(mem_reg_11[3]),
        .I3(\banks[2].rr_reg[2]_0_sn_1 ),
        .I4(mem_reg_i_49__5_n_0),
        .O(mem_reg_i_2__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_30__5
       (.I0(mem_reg_i_79__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[14]),
        .O(mem_reg_i_30__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_31__5
       (.I0(mem_reg_i_80__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[13]),
        .O(mem_reg_i_31__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_32__5
       (.I0(mem_reg_i_81__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[12]),
        .O(mem_reg_i_32__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_33__5
       (.I0(mem_reg_i_82__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[11]),
        .O(mem_reg_i_33__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_34__5
       (.I0(mem_reg_i_83__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[10]),
        .O(mem_reg_i_34__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_35__5
       (.I0(mem_reg_i_84__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[9]),
        .O(mem_reg_i_35__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_36__5
       (.I0(mem_reg_i_85__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[8]),
        .O(mem_reg_i_36__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_37__5
       (.I0(mem_reg_i_86__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[7]),
        .O(mem_reg_i_37__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_38__5
       (.I0(mem_reg_i_87__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[6]),
        .O(mem_reg_i_38__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_39__5
       (.I0(mem_reg_i_88__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[5]),
        .O(mem_reg_i_39__5_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_3__5
       (.I0(mem_reg_i_52__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_7[9]),
        .O(mem_reg_i_3__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_40__5
       (.I0(mem_reg_i_89__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[4]),
        .O(mem_reg_i_40__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_41__5
       (.I0(mem_reg_i_90__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[3]),
        .O(mem_reg_i_41__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_42__5
       (.I0(mem_reg_i_91__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[2]),
        .O(mem_reg_i_42__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_43__5
       (.I0(mem_reg_i_92__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[1]),
        .O(mem_reg_i_43__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_44__5
       (.I0(mem_reg_i_93__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_3[0]),
        .O(mem_reg_i_44__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_45__5
       (.I0(mem_reg_i_94__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(Q[3]),
        .O(mem_reg_i_45__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_46__5
       (.I0(mem_reg_i_95__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(Q[2]),
        .O(mem_reg_i_46__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_47__5
       (.I0(mem_reg_i_96__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(Q[1]),
        .O(mem_reg_i_47__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_48__5
       (.I0(mem_reg_i_97__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(Q[0]),
        .O(mem_reg_i_48__5_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_49__5
       (.I0(mem_reg_11[2]),
        .I1(mem_reg_11[0]),
        .I2(mem_reg_11[1]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_49__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_4__5
       (.I0(mem_reg_i_53__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_7[8]),
        .O(mem_reg_i_4__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'h88880000CCEF0000)) 
    mem_reg_i_50__5
       (.I0(\banks[2].rr_reg[2] [0]),
        .I1(\banks[2].rr_reg[2] [1]),
        .I2(\request[2]0 ),
        .I3(\request[2]093_out ),
        .I4(\request[2]099_out_repN ),
        .I5(\request[2]096_out ),
        .O(\banks[2].rr_reg[2]_0_sn_1 ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT6 #(
    .INIT(64'h550F550F55335500)) 
    mem_reg_i_51__5
       (.I0(mem_reg_12[2]),
        .I1(mem_reg_12[0]),
        .I2(mem_reg_12[1]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_51__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_52__5
       (.I0(mem_reg_8[9]),
        .I1(mem_reg_9[9]),
        .I2(mem_reg_10[9]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_52__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_53__5
       (.I0(mem_reg_8[8]),
        .I1(mem_reg_9[8]),
        .I2(mem_reg_10[8]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_53__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_54__5
       (.I0(mem_reg_8[7]),
        .I1(mem_reg_9[7]),
        .I2(mem_reg_10[7]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_54__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_55__5
       (.I0(mem_reg_8[6]),
        .I1(mem_reg_9[6]),
        .I2(mem_reg_10[6]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_55__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_56__5
       (.I0(mem_reg_8[5]),
        .I1(mem_reg_9[5]),
        .I2(mem_reg_10[5]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_56__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_57__5
       (.I0(mem_reg_8[4]),
        .I1(mem_reg_9[4]),
        .I2(mem_reg_10[4]),
        .I3(\banks[2].rr_reg[2][0]_0_repN ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_57__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_58__5
       (.I0(mem_reg_8[3]),
        .I1(mem_reg_9[3]),
        .I2(mem_reg_10[3]),
        .I3(\banks[2].rr_reg[2][0]_0_repN ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_58__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_59__5
       (.I0(mem_reg_8[2]),
        .I1(mem_reg_9[2]),
        .I2(mem_reg_10[2]),
        .I3(\banks[2].rr_reg[2][0]_0_repN ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_59__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_5__5
       (.I0(mem_reg_i_54__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_7[7]),
        .O(mem_reg_i_5__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_60__5
       (.I0(mem_reg_8[1]),
        .I1(mem_reg_9[1]),
        .I2(mem_reg_10[1]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_60__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_61__5
       (.I0(mem_reg_8[0]),
        .I1(mem_reg_9[0]),
        .I2(mem_reg_10[0]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_61__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_62__5
       (.I0(mem_reg_4[31]),
        .I1(mem_reg_5[31]),
        .I2(mem_reg_6[31]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_62__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_63__5
       (.I0(mem_reg_4[30]),
        .I1(mem_reg_5[30]),
        .I2(mem_reg_6[30]),
        .I3(\banks[2].rr_reg[2][0]_0_repN ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_63__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_64__5
       (.I0(mem_reg_4[29]),
        .I1(mem_reg_5[29]),
        .I2(mem_reg_6[29]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_64__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_65__5
       (.I0(mem_reg_4[28]),
        .I1(mem_reg_5[28]),
        .I2(mem_reg_6[28]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_65__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_66__5
       (.I0(mem_reg_4[27]),
        .I1(mem_reg_5[27]),
        .I2(mem_reg_6[27]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_66__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_67__5
       (.I0(mem_reg_4[26]),
        .I1(mem_reg_5[26]),
        .I2(mem_reg_6[26]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_67__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_68__5
       (.I0(mem_reg_4[25]),
        .I1(mem_reg_5[25]),
        .I2(mem_reg_6[25]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_68__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_69__5
       (.I0(mem_reg_4[24]),
        .I1(mem_reg_5[24]),
        .I2(mem_reg_6[24]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_69__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_6__5
       (.I0(mem_reg_i_55__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_7[6]),
        .O(mem_reg_i_6__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_70__5
       (.I0(mem_reg_4[23]),
        .I1(mem_reg_5[23]),
        .I2(mem_reg_6[23]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_70__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_71__5
       (.I0(mem_reg_4[22]),
        .I1(mem_reg_5[22]),
        .I2(mem_reg_6[22]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_71__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_72__5
       (.I0(mem_reg_4[21]),
        .I1(mem_reg_5[21]),
        .I2(mem_reg_6[21]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_72__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_73__5
       (.I0(mem_reg_4[20]),
        .I1(mem_reg_5[20]),
        .I2(mem_reg_6[20]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_73__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_74__5
       (.I0(mem_reg_4[19]),
        .I1(mem_reg_5[19]),
        .I2(mem_reg_6[19]),
        .I3(\banks[2].rr_reg[2][0]_0_repN ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_74__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_75__5
       (.I0(mem_reg_4[18]),
        .I1(mem_reg_5[18]),
        .I2(mem_reg_6[18]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_75__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_76__5
       (.I0(mem_reg_4[17]),
        .I1(mem_reg_5[17]),
        .I2(mem_reg_6[17]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_76__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_77__5
       (.I0(mem_reg_4[16]),
        .I1(mem_reg_5[16]),
        .I2(mem_reg_6[16]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_77__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_78__5
       (.I0(mem_reg_4[15]),
        .I1(mem_reg_5[15]),
        .I2(mem_reg_6[15]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_78__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_79__5
       (.I0(mem_reg_4[14]),
        .I1(mem_reg_5[14]),
        .I2(mem_reg_6[14]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_79__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_7__5
       (.I0(mem_reg_i_56__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_7[5]),
        .O(mem_reg_i_7__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_80__5
       (.I0(mem_reg_4[13]),
        .I1(mem_reg_5[13]),
        .I2(mem_reg_6[13]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_80__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_81__5
       (.I0(mem_reg_4[12]),
        .I1(mem_reg_5[12]),
        .I2(mem_reg_6[12]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_81__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_82__5
       (.I0(mem_reg_4[11]),
        .I1(mem_reg_5[11]),
        .I2(mem_reg_6[11]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_82__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_83__5
       (.I0(mem_reg_4[10]),
        .I1(mem_reg_5[10]),
        .I2(mem_reg_6[10]),
        .I3(\banks[2].rr_reg[2][0]_0_repN ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_83__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_84__5
       (.I0(mem_reg_4[9]),
        .I1(mem_reg_5[9]),
        .I2(mem_reg_6[9]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_84__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_85__5
       (.I0(mem_reg_4[8]),
        .I1(mem_reg_5[8]),
        .I2(mem_reg_6[8]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_85__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_86__5
       (.I0(mem_reg_4[7]),
        .I1(mem_reg_5[7]),
        .I2(mem_reg_6[7]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_86__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_87__5
       (.I0(mem_reg_4[6]),
        .I1(mem_reg_5[6]),
        .I2(mem_reg_6[6]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_87__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_88__5
       (.I0(mem_reg_4[5]),
        .I1(mem_reg_5[5]),
        .I2(mem_reg_6[5]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_88__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_89__5
       (.I0(mem_reg_4[4]),
        .I1(mem_reg_5[4]),
        .I2(mem_reg_6[4]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_89__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_8__5
       (.I0(mem_reg_i_57__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_7[4]),
        .O(mem_reg_i_8__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_90__5
       (.I0(mem_reg_4[3]),
        .I1(mem_reg_5[3]),
        .I2(mem_reg_6[3]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_90__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_91__5
       (.I0(mem_reg_4[2]),
        .I1(mem_reg_5[2]),
        .I2(mem_reg_6[2]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_91__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_92__5
       (.I0(mem_reg_4[1]),
        .I1(mem_reg_5[1]),
        .I2(mem_reg_6[1]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_92__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_93__5
       (.I0(mem_reg_4[0]),
        .I1(mem_reg_5[0]),
        .I2(mem_reg_6[0]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_93__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_94__5
       (.I0(mem_reg_0[3]),
        .I1(mem_reg_1[3]),
        .I2(mem_reg_2[3]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_94__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_95__5
       (.I0(mem_reg_0[2]),
        .I1(mem_reg_1[2]),
        .I2(mem_reg_2[2]),
        .I3(\banks[2].rr_reg[2][0]_0_repN ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_95__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_96__5
       (.I0(mem_reg_0[1]),
        .I1(mem_reg_1[1]),
        .I2(mem_reg_2[1]),
        .I3(\banks[2].rr_reg[2][0]_0_repN ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_96__5_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_97__5
       (.I0(mem_reg_0[0]),
        .I1(mem_reg_1[0]),
        .I2(mem_reg_2[0]),
        .I3(\banks[2].rr_reg[2][0]_0 ),
        .I4(\banks[2].rr_reg[2][0]_1 ),
        .I5(\banks[2].rr_reg[2][0]_2 ),
        .O(mem_reg_i_97__5_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_98__5
       (.I0(\queued_reg_n_0_[0]_repN_alias ),
        .I1(rst_n),
        .I2(\banks[2].rr[2][1]_i_3_1 [0]),
        .I3(\banks[2].rr[2][1]_i_3_1 [1]),
        .I4(\banks[2].rr[2][1]_i_3_1 [2]),
        .O(\request[2]0 ));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT5 #(
    .INIT(32'h00000800)) 
    mem_reg_i_99__5
       (.I0(p_0_in112_in),
        .I1(rst_n),
        .I2(\banks[2].rr[2][1]_i_3_2 [0]),
        .I3(\banks[2].rr[2][1]_i_3_2 [1]),
        .I4(\banks[2].rr[2][1]_i_3_2 [2]),
        .O(\request[2]093_out ));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_9__5
       (.I0(mem_reg_i_58__5_n_0),
        .I1(\banks[2].rr_reg[2]_0_sn_1 ),
        .I2(mem_reg_7[3]),
        .O(mem_reg_i_9__5_n_0));
endmodule

(* ORIG_REF_NAME = "memory_bank" *) 
module memory_bank_2
   (\banks[3].rr_reg[3]_0_sp_1 ,
    \banks[3].rr_reg[3][0]_0 ,
    \banks[3].rr_reg[3][0]_1 ,
    \banks[3].rr_reg[3][0]_2 ,
    D,
    \pending_bank_reg[2][2] ,
    \pending_bank_reg[1][2] ,
    \pending_bank_reg[0][2] ,
    Q,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    mem_reg_5,
    mem_reg_6,
    mem_reg_7,
    mem_reg_8,
    mem_reg_9,
    mem_reg_10,
    mem_reg_11,
    mem_reg_12,
    \banks[3].rr_reg[3] ,
    \banks[3].rr[3][1]_i_3_0 ,
    rst_n,
    \banks[3].rr[3][1]_i_3_1 ,
    p_0_in112_in,
    \banks[3].rr[3][1]_i_3_2 ,
    p_0_in114_in,
    \banks[3].rr[3][1]_i_3_3 ,
    p_0_in116_in,
    \banks[3].rr[3][1]_i_3_4 ,
    \rdata_reg[3][0] ,
    \rdata_reg[3][0]_0 ,
    rdata,
    \rdata_reg[3][31] ,
    \rdata_reg[3][31]_0 ,
    \rdata_reg[3][1] ,
    \rdata_reg[3][2] ,
    \rdata_reg[3][3] ,
    \rdata_reg[3][4] ,
    \rdata_reg[3][5] ,
    \rdata_reg[3][6] ,
    \rdata_reg[3][7] ,
    \rdata_reg[3][8] ,
    \rdata_reg[3][9] ,
    \rdata_reg[3][10] ,
    \rdata_reg[3][11] ,
    \rdata_reg[3][12] ,
    \rdata_reg[3][13] ,
    \rdata_reg[3][14] ,
    \rdata_reg[3][15] ,
    \rdata_reg[3][16] ,
    \rdata_reg[3][17] ,
    \rdata_reg[3][18] ,
    \rdata_reg[3][19] ,
    \rdata_reg[3][20] ,
    \rdata_reg[3][21] ,
    \rdata_reg[3][22] ,
    \rdata_reg[3][23] ,
    \rdata_reg[3][24] ,
    \rdata_reg[3][25] ,
    \rdata_reg[3][26] ,
    \rdata_reg[3][27] ,
    \rdata_reg[3][28] ,
    \rdata_reg[3][29] ,
    \rdata_reg[3][30] ,
    \rdata_reg[3][31]_1 ,
    \rdata_reg[2][0] ,
    \rdata_reg[2][0]_0 ,
    \rdata_reg[2][1] ,
    \rdata_reg[2][2] ,
    \rdata_reg[2][3] ,
    \rdata_reg[2][4] ,
    \rdata_reg[2][5] ,
    \rdata_reg[2][6] ,
    \rdata_reg[2][7] ,
    \rdata_reg[2][8] ,
    \rdata_reg[2][9] ,
    \rdata_reg[2][10] ,
    \rdata_reg[2][11] ,
    \rdata_reg[2][12] ,
    \rdata_reg[2][13] ,
    \rdata_reg[2][14] ,
    \rdata_reg[2][15] ,
    \rdata_reg[2][16] ,
    \rdata_reg[2][17] ,
    \rdata_reg[2][18] ,
    \rdata_reg[2][19] ,
    \rdata_reg[2][20] ,
    \rdata_reg[2][21] ,
    \rdata_reg[2][22] ,
    \rdata_reg[2][23] ,
    \rdata_reg[2][24] ,
    \rdata_reg[2][25] ,
    \rdata_reg[2][26] ,
    \rdata_reg[2][27] ,
    \rdata_reg[2][28] ,
    \rdata_reg[2][29] ,
    \rdata_reg[2][30] ,
    \rdata_reg[2][31] ,
    \rdata_reg[1][0] ,
    \rdata_reg[1][0]_0 ,
    \rdata_reg[1][1] ,
    \rdata_reg[1][2] ,
    \rdata_reg[1][3] ,
    \rdata_reg[1][4] ,
    \rdata_reg[1][5] ,
    \rdata_reg[1][6] ,
    \rdata_reg[1][7] ,
    \rdata_reg[1][8] ,
    \rdata_reg[1][9] ,
    \rdata_reg[1][10] ,
    \rdata_reg[1][11] ,
    \rdata_reg[1][12] ,
    \rdata_reg[1][13] ,
    \rdata_reg[1][14] ,
    \rdata_reg[1][15] ,
    \rdata_reg[1][16] ,
    \rdata_reg[1][17] ,
    \rdata_reg[1][18] ,
    \rdata_reg[1][19] ,
    \rdata_reg[1][20] ,
    \rdata_reg[1][21] ,
    \rdata_reg[1][22] ,
    \rdata_reg[1][23] ,
    \rdata_reg[1][24] ,
    \rdata_reg[1][25] ,
    \rdata_reg[1][26] ,
    \rdata_reg[1][27] ,
    \rdata_reg[1][28] ,
    \rdata_reg[1][29] ,
    \rdata_reg[1][30] ,
    \rdata_reg[1][31] ,
    \rdata_reg[0][0] ,
    \rdata_reg[0][0]_0 ,
    \rdata_reg[0][1] ,
    \rdata_reg[0][2] ,
    \rdata_reg[0][3] ,
    \rdata_reg[0][4] ,
    \rdata_reg[0][5] ,
    \rdata_reg[0][6] ,
    \rdata_reg[0][7] ,
    \rdata_reg[0][8] ,
    \rdata_reg[0][9] ,
    \rdata_reg[0][10] ,
    \rdata_reg[0][11] ,
    \rdata_reg[0][12] ,
    \rdata_reg[0][13] ,
    \rdata_reg[0][14] ,
    \rdata_reg[0][15] ,
    \rdata_reg[0][16] ,
    \rdata_reg[0][17] ,
    \rdata_reg[0][18] ,
    \rdata_reg[0][19] ,
    \rdata_reg[0][20] ,
    \rdata_reg[0][21] ,
    \rdata_reg[0][22] ,
    \rdata_reg[0][23] ,
    \rdata_reg[0][24] ,
    \rdata_reg[0][25] ,
    \rdata_reg[0][26] ,
    \rdata_reg[0][27] ,
    \rdata_reg[0][28] ,
    \rdata_reg[0][29] ,
    \rdata_reg[0][30] ,
    \rdata_reg[0][31] ,
    clk,
    p_0_in116_in_repN_alias,
    p_0_in114_in_repN_3_alias,
    p_0_in112_in_repN_alias,
    \req_bank_reg[3][0]_repN_2_alias ,
    \req_bank_reg[3][1]_repN_3_alias ,
    \queued_reg_n_0_[0]_repN_1_alias );
  output \banks[3].rr_reg[3]_0_sp_1 ;
  output \banks[3].rr_reg[3][0]_0 ;
  output \banks[3].rr_reg[3][0]_1 ;
  output \banks[3].rr_reg[3][0]_2 ;
  output [31:0]D;
  output [31:0]\pending_bank_reg[2][2] ;
  output [31:0]\pending_bank_reg[1][2] ;
  output [31:0]\pending_bank_reg[0][2] ;
  input [3:0]Q;
  input [3:0]mem_reg_0;
  input [3:0]mem_reg_1;
  input [3:0]mem_reg_2;
  input [31:0]mem_reg_3;
  input [31:0]mem_reg_4;
  input [31:0]mem_reg_5;
  input [31:0]mem_reg_6;
  input [9:0]mem_reg_7;
  input [9:0]mem_reg_8;
  input [9:0]mem_reg_9;
  input [9:0]mem_reg_10;
  input [3:0]mem_reg_11;
  input [3:0]mem_reg_12;
  input [1:0]\banks[3].rr_reg[3] ;
  input \banks[3].rr[3][1]_i_3_0 ;
  input rst_n;
  input [2:0]\banks[3].rr[3][1]_i_3_1 ;
  input p_0_in112_in;
  input [2:0]\banks[3].rr[3][1]_i_3_2 ;
  input p_0_in114_in;
  input [2:0]\banks[3].rr[3][1]_i_3_3 ;
  input p_0_in116_in;
  input [2:0]\banks[3].rr[3][1]_i_3_4 ;
  input [2:0]\rdata_reg[3][0] ;
  input \rdata_reg[3][0]_0 ;
  input [31:0]rdata;
  input [31:0]\rdata_reg[3][31] ;
  input [31:0]\rdata_reg[3][31]_0 ;
  input \rdata_reg[3][1] ;
  input \rdata_reg[3][2] ;
  input \rdata_reg[3][3] ;
  input \rdata_reg[3][4] ;
  input \rdata_reg[3][5] ;
  input \rdata_reg[3][6] ;
  input \rdata_reg[3][7] ;
  input \rdata_reg[3][8] ;
  input \rdata_reg[3][9] ;
  input \rdata_reg[3][10] ;
  input \rdata_reg[3][11] ;
  input \rdata_reg[3][12] ;
  input \rdata_reg[3][13] ;
  input \rdata_reg[3][14] ;
  input \rdata_reg[3][15] ;
  input \rdata_reg[3][16] ;
  input \rdata_reg[3][17] ;
  input \rdata_reg[3][18] ;
  input \rdata_reg[3][19] ;
  input \rdata_reg[3][20] ;
  input \rdata_reg[3][21] ;
  input \rdata_reg[3][22] ;
  input \rdata_reg[3][23] ;
  input \rdata_reg[3][24] ;
  input \rdata_reg[3][25] ;
  input \rdata_reg[3][26] ;
  input \rdata_reg[3][27] ;
  input \rdata_reg[3][28] ;
  input \rdata_reg[3][29] ;
  input \rdata_reg[3][30] ;
  input \rdata_reg[3][31]_1 ;
  input [2:0]\rdata_reg[2][0] ;
  input \rdata_reg[2][0]_0 ;
  input \rdata_reg[2][1] ;
  input \rdata_reg[2][2] ;
  input \rdata_reg[2][3] ;
  input \rdata_reg[2][4] ;
  input \rdata_reg[2][5] ;
  input \rdata_reg[2][6] ;
  input \rdata_reg[2][7] ;
  input \rdata_reg[2][8] ;
  input \rdata_reg[2][9] ;
  input \rdata_reg[2][10] ;
  input \rdata_reg[2][11] ;
  input \rdata_reg[2][12] ;
  input \rdata_reg[2][13] ;
  input \rdata_reg[2][14] ;
  input \rdata_reg[2][15] ;
  input \rdata_reg[2][16] ;
  input \rdata_reg[2][17] ;
  input \rdata_reg[2][18] ;
  input \rdata_reg[2][19] ;
  input \rdata_reg[2][20] ;
  input \rdata_reg[2][21] ;
  input \rdata_reg[2][22] ;
  input \rdata_reg[2][23] ;
  input \rdata_reg[2][24] ;
  input \rdata_reg[2][25] ;
  input \rdata_reg[2][26] ;
  input \rdata_reg[2][27] ;
  input \rdata_reg[2][28] ;
  input \rdata_reg[2][29] ;
  input \rdata_reg[2][30] ;
  input \rdata_reg[2][31] ;
  input [2:0]\rdata_reg[1][0] ;
  input \rdata_reg[1][0]_0 ;
  input \rdata_reg[1][1] ;
  input \rdata_reg[1][2] ;
  input \rdata_reg[1][3] ;
  input \rdata_reg[1][4] ;
  input \rdata_reg[1][5] ;
  input \rdata_reg[1][6] ;
  input \rdata_reg[1][7] ;
  input \rdata_reg[1][8] ;
  input \rdata_reg[1][9] ;
  input \rdata_reg[1][10] ;
  input \rdata_reg[1][11] ;
  input \rdata_reg[1][12] ;
  input \rdata_reg[1][13] ;
  input \rdata_reg[1][14] ;
  input \rdata_reg[1][15] ;
  input \rdata_reg[1][16] ;
  input \rdata_reg[1][17] ;
  input \rdata_reg[1][18] ;
  input \rdata_reg[1][19] ;
  input \rdata_reg[1][20] ;
  input \rdata_reg[1][21] ;
  input \rdata_reg[1][22] ;
  input \rdata_reg[1][23] ;
  input \rdata_reg[1][24] ;
  input \rdata_reg[1][25] ;
  input \rdata_reg[1][26] ;
  input \rdata_reg[1][27] ;
  input \rdata_reg[1][28] ;
  input \rdata_reg[1][29] ;
  input \rdata_reg[1][30] ;
  input \rdata_reg[1][31] ;
  input [2:0]\rdata_reg[0][0] ;
  input \rdata_reg[0][0]_0 ;
  input \rdata_reg[0][1] ;
  input \rdata_reg[0][2] ;
  input \rdata_reg[0][3] ;
  input \rdata_reg[0][4] ;
  input \rdata_reg[0][5] ;
  input \rdata_reg[0][6] ;
  input \rdata_reg[0][7] ;
  input \rdata_reg[0][8] ;
  input \rdata_reg[0][9] ;
  input \rdata_reg[0][10] ;
  input \rdata_reg[0][11] ;
  input \rdata_reg[0][12] ;
  input \rdata_reg[0][13] ;
  input \rdata_reg[0][14] ;
  input \rdata_reg[0][15] ;
  input \rdata_reg[0][16] ;
  input \rdata_reg[0][17] ;
  input \rdata_reg[0][18] ;
  input \rdata_reg[0][19] ;
  input \rdata_reg[0][20] ;
  input \rdata_reg[0][21] ;
  input \rdata_reg[0][22] ;
  input \rdata_reg[0][23] ;
  input \rdata_reg[0][24] ;
  input \rdata_reg[0][25] ;
  input \rdata_reg[0][26] ;
  input \rdata_reg[0][27] ;
  input \rdata_reg[0][28] ;
  input \rdata_reg[0][29] ;
  input \rdata_reg[0][30] ;
  input \rdata_reg[0][31] ;
  input clk;
  input p_0_in116_in_repN_alias;
  input p_0_in114_in_repN_3_alias;
  input p_0_in112_in_repN_alias;
  input \req_bank_reg[3][0]_repN_2_alias ;
  input \req_bank_reg[3][1]_repN_3_alias ;
  input \queued_reg_n_0_[0]_repN_1_alias ;

  wire [31:0]D;
  wire [3:0]Q;
  wire \banks[3].rr[3][1]_i_3_0 ;
  wire [2:0]\banks[3].rr[3][1]_i_3_1 ;
  wire [2:0]\banks[3].rr[3][1]_i_3_2 ;
  wire [2:0]\banks[3].rr[3][1]_i_3_3 ;
  wire [2:0]\banks[3].rr[3][1]_i_3_4 ;
  wire [1:0]\banks[3].rr_reg[3] ;
  wire \banks[3].rr_reg[3][0]_0 ;
  wire \banks[3].rr_reg[3][0]_1 ;
  wire \banks[3].rr_reg[3][0]_2 ;
  wire \banks[3].rr_reg[3]_0_sn_1 ;
  wire [31:0]\br[3]__0 ;
  wire clk;
  wire [3:0]mem_reg_0;
  wire [3:0]mem_reg_1;
  wire [9:0]mem_reg_10;
  wire [3:0]mem_reg_11;
  wire [3:0]mem_reg_12;
  wire [3:0]mem_reg_2;
  wire [31:0]mem_reg_3;
  wire [31:0]mem_reg_4;
  wire [31:0]mem_reg_5;
  wire [31:0]mem_reg_6;
  wire [9:0]mem_reg_7;
  wire [9:0]mem_reg_8;
  wire [9:0]mem_reg_9;
  wire mem_reg_i_10__4_n_0;
  wire mem_reg_i_11__4_n_0;
  wire mem_reg_i_12__4_n_0;
  wire mem_reg_i_13__4_n_0;
  wire mem_reg_i_14__4_n_0;
  wire mem_reg_i_15__4_n_0;
  wire mem_reg_i_16__4_n_0;
  wire mem_reg_i_17__4_n_0;
  wire mem_reg_i_18__4_n_0;
  wire mem_reg_i_19__4_n_0;
  wire mem_reg_i_1__2_n_0;
  wire mem_reg_i_20__4_n_0;
  wire mem_reg_i_21__4_n_0;
  wire mem_reg_i_22__4_n_0;
  wire mem_reg_i_23__4_n_0;
  wire mem_reg_i_24__4_n_0;
  wire mem_reg_i_25__4_n_0;
  wire mem_reg_i_26__4_n_0;
  wire mem_reg_i_27__4_n_0;
  wire mem_reg_i_28__4_n_0;
  wire mem_reg_i_29__4_n_0;
  wire mem_reg_i_2__2_n_0;
  wire mem_reg_i_30__4_n_0;
  wire mem_reg_i_31__4_n_0;
  wire mem_reg_i_32__4_n_0;
  wire mem_reg_i_33__4_n_0;
  wire mem_reg_i_34__4_n_0;
  wire mem_reg_i_35__4_n_0;
  wire mem_reg_i_36__4_n_0;
  wire mem_reg_i_37__4_n_0;
  wire mem_reg_i_38__4_n_0;
  wire mem_reg_i_39__4_n_0;
  wire mem_reg_i_3__4_n_0;
  wire mem_reg_i_40__4_n_0;
  wire mem_reg_i_41__4_n_0;
  wire mem_reg_i_42__4_n_0;
  wire mem_reg_i_43__4_n_0;
  wire mem_reg_i_44__4_n_0;
  wire mem_reg_i_45__4_n_0;
  wire mem_reg_i_46__4_n_0;
  wire mem_reg_i_47__4_n_0;
  wire mem_reg_i_48__4_n_0;
  wire mem_reg_i_49__4_n_0;
  wire mem_reg_i_4__4_n_0;
  wire mem_reg_i_51__4_n_0;
  wire mem_reg_i_52__4_n_0;
  wire mem_reg_i_53__4_n_0;
  wire mem_reg_i_54__4_n_0;
  wire mem_reg_i_55__4_n_0;
  wire mem_reg_i_56__4_n_0;
  wire mem_reg_i_57__4_n_0;
  wire mem_reg_i_58__4_n_0;
  wire mem_reg_i_59__4_n_0;
  wire mem_reg_i_5__4_n_0;
  wire mem_reg_i_60__4_n_0;
  wire mem_reg_i_61__4_n_0;
  wire mem_reg_i_62__4_n_0;
  wire mem_reg_i_63__4_n_0;
  wire mem_reg_i_64__4_n_0;
  wire mem_reg_i_65__4_n_0;
  wire mem_reg_i_66__4_n_0;
  wire mem_reg_i_67__4_n_0;
  wire mem_reg_i_68__4_n_0;
  wire mem_reg_i_69__4_n_0;
  wire mem_reg_i_6__4_n_0;
  wire mem_reg_i_70__4_n_0;
  wire mem_reg_i_71__4_n_0;
  wire mem_reg_i_72__4_n_0;
  wire mem_reg_i_73__4_n_0;
  wire mem_reg_i_74__4_n_0;
  wire mem_reg_i_75__4_n_0;
  wire mem_reg_i_76__4_n_0;
  wire mem_reg_i_77__4_n_0;
  wire mem_reg_i_78__4_n_0;
  wire mem_reg_i_79__4_n_0;
  wire mem_reg_i_7__4_n_0;
  wire mem_reg_i_80__4_n_0;
  wire mem_reg_i_81__4_n_0;
  wire mem_reg_i_82__4_n_0;
  wire mem_reg_i_83__4_n_0;
  wire mem_reg_i_84__4_n_0;
  wire mem_reg_i_85__4_n_0;
  wire mem_reg_i_86__4_n_0;
  wire mem_reg_i_87__4_n_0;
  wire mem_reg_i_88__4_n_0;
  wire mem_reg_i_89__4_n_0;
  wire mem_reg_i_8__4_n_0;
  wire mem_reg_i_90__4_n_0;
  wire mem_reg_i_91__4_n_0;
  wire mem_reg_i_92__4_n_0;
  wire mem_reg_i_93__4_n_0;
  wire mem_reg_i_94__4_n_0;
  wire mem_reg_i_95__4_n_0;
  wire mem_reg_i_96__4_n_0;
  wire mem_reg_i_97__4_n_0;
  wire mem_reg_i_9__4_n_0;
  wire p_0_in112_in;
  wire p_0_in112_in_repN_alias;
  wire p_0_in114_in;
  wire p_0_in114_in_repN_3_alias;
  wire p_0_in116_in;
  wire p_0_in116_in_repN_alias;
  wire [31:0]\pending_bank_reg[0][2] ;
  wire [31:0]\pending_bank_reg[1][2] ;
  wire [31:0]\pending_bank_reg[2][2] ;
  wire \queued_reg_n_0_[0]_repN_1_alias ;
  wire [31:0]rdata;
  wire \rdata[0][0]_i_2_n_0 ;
  wire \rdata[0][10]_i_2_n_0 ;
  wire \rdata[0][11]_i_2_n_0 ;
  wire \rdata[0][12]_i_2_n_0 ;
  wire \rdata[0][13]_i_2_n_0 ;
  wire \rdata[0][14]_i_2_n_0 ;
  wire \rdata[0][15]_i_2_n_0 ;
  wire \rdata[0][16]_i_2_n_0 ;
  wire \rdata[0][17]_i_2_n_0 ;
  wire \rdata[0][18]_i_2_n_0 ;
  wire \rdata[0][19]_i_2_n_0 ;
  wire \rdata[0][1]_i_2_n_0 ;
  wire \rdata[0][20]_i_2_n_0 ;
  wire \rdata[0][21]_i_2_n_0 ;
  wire \rdata[0][22]_i_2_n_0 ;
  wire \rdata[0][23]_i_2_n_0 ;
  wire \rdata[0][24]_i_2_n_0 ;
  wire \rdata[0][25]_i_2_n_0 ;
  wire \rdata[0][26]_i_2_n_0 ;
  wire \rdata[0][27]_i_2_n_0 ;
  wire \rdata[0][28]_i_2_n_0 ;
  wire \rdata[0][29]_i_2_n_0 ;
  wire \rdata[0][2]_i_2_n_0 ;
  wire \rdata[0][30]_i_2_n_0 ;
  wire \rdata[0][31]_i_3_n_0 ;
  wire \rdata[0][3]_i_2_n_0 ;
  wire \rdata[0][4]_i_2_n_0 ;
  wire \rdata[0][5]_i_2_n_0 ;
  wire \rdata[0][6]_i_2_n_0 ;
  wire \rdata[0][7]_i_2_n_0 ;
  wire \rdata[0][8]_i_2_n_0 ;
  wire \rdata[0][9]_i_2_n_0 ;
  wire \rdata[1][0]_i_2_n_0 ;
  wire \rdata[1][10]_i_2_n_0 ;
  wire \rdata[1][11]_i_2_n_0 ;
  wire \rdata[1][12]_i_2_n_0 ;
  wire \rdata[1][13]_i_2_n_0 ;
  wire \rdata[1][14]_i_2_n_0 ;
  wire \rdata[1][15]_i_2_n_0 ;
  wire \rdata[1][16]_i_2_n_0 ;
  wire \rdata[1][17]_i_2_n_0 ;
  wire \rdata[1][18]_i_2_n_0 ;
  wire \rdata[1][19]_i_2_n_0 ;
  wire \rdata[1][1]_i_2_n_0 ;
  wire \rdata[1][20]_i_2_n_0 ;
  wire \rdata[1][21]_i_2_n_0 ;
  wire \rdata[1][22]_i_2_n_0 ;
  wire \rdata[1][23]_i_2_n_0 ;
  wire \rdata[1][24]_i_2_n_0 ;
  wire \rdata[1][25]_i_2_n_0 ;
  wire \rdata[1][26]_i_2_n_0 ;
  wire \rdata[1][27]_i_2_n_0 ;
  wire \rdata[1][28]_i_2_n_0 ;
  wire \rdata[1][29]_i_2_n_0 ;
  wire \rdata[1][2]_i_2_n_0 ;
  wire \rdata[1][30]_i_2_n_0 ;
  wire \rdata[1][31]_i_3_n_0 ;
  wire \rdata[1][3]_i_2_n_0 ;
  wire \rdata[1][4]_i_2_n_0 ;
  wire \rdata[1][5]_i_2_n_0 ;
  wire \rdata[1][6]_i_2_n_0 ;
  wire \rdata[1][7]_i_2_n_0 ;
  wire \rdata[1][8]_i_2_n_0 ;
  wire \rdata[1][9]_i_2_n_0 ;
  wire \rdata[2][0]_i_2_n_0 ;
  wire \rdata[2][10]_i_2_n_0 ;
  wire \rdata[2][11]_i_2_n_0 ;
  wire \rdata[2][12]_i_2_n_0 ;
  wire \rdata[2][13]_i_2_n_0 ;
  wire \rdata[2][14]_i_2_n_0 ;
  wire \rdata[2][15]_i_2_n_0 ;
  wire \rdata[2][16]_i_2_n_0 ;
  wire \rdata[2][17]_i_2_n_0 ;
  wire \rdata[2][18]_i_2_n_0 ;
  wire \rdata[2][19]_i_2_n_0 ;
  wire \rdata[2][1]_i_2_n_0 ;
  wire \rdata[2][20]_i_2_n_0 ;
  wire \rdata[2][21]_i_2_n_0 ;
  wire \rdata[2][22]_i_2_n_0 ;
  wire \rdata[2][23]_i_2_n_0 ;
  wire \rdata[2][24]_i_2_n_0 ;
  wire \rdata[2][25]_i_2_n_0 ;
  wire \rdata[2][26]_i_2_n_0 ;
  wire \rdata[2][27]_i_2_n_0 ;
  wire \rdata[2][28]_i_2_n_0 ;
  wire \rdata[2][29]_i_2_n_0 ;
  wire \rdata[2][2]_i_2_n_0 ;
  wire \rdata[2][30]_i_2_n_0 ;
  wire \rdata[2][31]_i_3_n_0 ;
  wire \rdata[2][3]_i_2_n_0 ;
  wire \rdata[2][4]_i_2_n_0 ;
  wire \rdata[2][5]_i_2_n_0 ;
  wire \rdata[2][6]_i_2_n_0 ;
  wire \rdata[2][7]_i_2_n_0 ;
  wire \rdata[2][8]_i_2_n_0 ;
  wire \rdata[2][9]_i_2_n_0 ;
  wire \rdata[3][0]_i_2_n_0 ;
  wire \rdata[3][10]_i_2_n_0 ;
  wire \rdata[3][11]_i_2_n_0 ;
  wire \rdata[3][12]_i_2_n_0 ;
  wire \rdata[3][13]_i_2_n_0 ;
  wire \rdata[3][14]_i_2_n_0 ;
  wire \rdata[3][15]_i_2_n_0 ;
  wire \rdata[3][16]_i_2_n_0 ;
  wire \rdata[3][17]_i_2_n_0 ;
  wire \rdata[3][18]_i_2_n_0 ;
  wire \rdata[3][19]_i_2_n_0 ;
  wire \rdata[3][1]_i_2_n_0 ;
  wire \rdata[3][20]_i_2_n_0 ;
  wire \rdata[3][21]_i_2_n_0 ;
  wire \rdata[3][22]_i_2_n_0 ;
  wire \rdata[3][23]_i_2_n_0 ;
  wire \rdata[3][24]_i_2_n_0 ;
  wire \rdata[3][25]_i_2_n_0 ;
  wire \rdata[3][26]_i_2_n_0 ;
  wire \rdata[3][27]_i_2_n_0 ;
  wire \rdata[3][28]_i_2_n_0 ;
  wire \rdata[3][29]_i_2_n_0 ;
  wire \rdata[3][2]_i_2_n_0 ;
  wire \rdata[3][30]_i_2_n_0 ;
  wire \rdata[3][31]_i_3_n_0 ;
  wire \rdata[3][3]_i_2_n_0 ;
  wire \rdata[3][4]_i_2_n_0 ;
  wire \rdata[3][5]_i_2_n_0 ;
  wire \rdata[3][6]_i_2_n_0 ;
  wire \rdata[3][7]_i_2_n_0 ;
  wire \rdata[3][8]_i_2_n_0 ;
  wire \rdata[3][9]_i_2_n_0 ;
  wire [2:0]\rdata_reg[0][0] ;
  wire \rdata_reg[0][0]_0 ;
  wire \rdata_reg[0][10] ;
  wire \rdata_reg[0][11] ;
  wire \rdata_reg[0][12] ;
  wire \rdata_reg[0][13] ;
  wire \rdata_reg[0][14] ;
  wire \rdata_reg[0][15] ;
  wire \rdata_reg[0][16] ;
  wire \rdata_reg[0][17] ;
  wire \rdata_reg[0][18] ;
  wire \rdata_reg[0][19] ;
  wire \rdata_reg[0][1] ;
  wire \rdata_reg[0][20] ;
  wire \rdata_reg[0][21] ;
  wire \rdata_reg[0][22] ;
  wire \rdata_reg[0][23] ;
  wire \rdata_reg[0][24] ;
  wire \rdata_reg[0][25] ;
  wire \rdata_reg[0][26] ;
  wire \rdata_reg[0][27] ;
  wire \rdata_reg[0][28] ;
  wire \rdata_reg[0][29] ;
  wire \rdata_reg[0][2] ;
  wire \rdata_reg[0][30] ;
  wire \rdata_reg[0][31] ;
  wire \rdata_reg[0][3] ;
  wire \rdata_reg[0][4] ;
  wire \rdata_reg[0][5] ;
  wire \rdata_reg[0][6] ;
  wire \rdata_reg[0][7] ;
  wire \rdata_reg[0][8] ;
  wire \rdata_reg[0][9] ;
  wire [2:0]\rdata_reg[1][0] ;
  wire \rdata_reg[1][0]_0 ;
  wire \rdata_reg[1][10] ;
  wire \rdata_reg[1][11] ;
  wire \rdata_reg[1][12] ;
  wire \rdata_reg[1][13] ;
  wire \rdata_reg[1][14] ;
  wire \rdata_reg[1][15] ;
  wire \rdata_reg[1][16] ;
  wire \rdata_reg[1][17] ;
  wire \rdata_reg[1][18] ;
  wire \rdata_reg[1][19] ;
  wire \rdata_reg[1][1] ;
  wire \rdata_reg[1][20] ;
  wire \rdata_reg[1][21] ;
  wire \rdata_reg[1][22] ;
  wire \rdata_reg[1][23] ;
  wire \rdata_reg[1][24] ;
  wire \rdata_reg[1][25] ;
  wire \rdata_reg[1][26] ;
  wire \rdata_reg[1][27] ;
  wire \rdata_reg[1][28] ;
  wire \rdata_reg[1][29] ;
  wire \rdata_reg[1][2] ;
  wire \rdata_reg[1][30] ;
  wire \rdata_reg[1][31] ;
  wire \rdata_reg[1][3] ;
  wire \rdata_reg[1][4] ;
  wire \rdata_reg[1][5] ;
  wire \rdata_reg[1][6] ;
  wire \rdata_reg[1][7] ;
  wire \rdata_reg[1][8] ;
  wire \rdata_reg[1][9] ;
  wire [2:0]\rdata_reg[2][0] ;
  wire \rdata_reg[2][0]_0 ;
  wire \rdata_reg[2][10] ;
  wire \rdata_reg[2][11] ;
  wire \rdata_reg[2][12] ;
  wire \rdata_reg[2][13] ;
  wire \rdata_reg[2][14] ;
  wire \rdata_reg[2][15] ;
  wire \rdata_reg[2][16] ;
  wire \rdata_reg[2][17] ;
  wire \rdata_reg[2][18] ;
  wire \rdata_reg[2][19] ;
  wire \rdata_reg[2][1] ;
  wire \rdata_reg[2][20] ;
  wire \rdata_reg[2][21] ;
  wire \rdata_reg[2][22] ;
  wire \rdata_reg[2][23] ;
  wire \rdata_reg[2][24] ;
  wire \rdata_reg[2][25] ;
  wire \rdata_reg[2][26] ;
  wire \rdata_reg[2][27] ;
  wire \rdata_reg[2][28] ;
  wire \rdata_reg[2][29] ;
  wire \rdata_reg[2][2] ;
  wire \rdata_reg[2][30] ;
  wire \rdata_reg[2][31] ;
  wire \rdata_reg[2][3] ;
  wire \rdata_reg[2][4] ;
  wire \rdata_reg[2][5] ;
  wire \rdata_reg[2][6] ;
  wire \rdata_reg[2][7] ;
  wire \rdata_reg[2][8] ;
  wire \rdata_reg[2][9] ;
  wire [2:0]\rdata_reg[3][0] ;
  wire \rdata_reg[3][0]_0 ;
  wire \rdata_reg[3][10] ;
  wire \rdata_reg[3][11] ;
  wire \rdata_reg[3][12] ;
  wire \rdata_reg[3][13] ;
  wire \rdata_reg[3][14] ;
  wire \rdata_reg[3][15] ;
  wire \rdata_reg[3][16] ;
  wire \rdata_reg[3][17] ;
  wire \rdata_reg[3][18] ;
  wire \rdata_reg[3][19] ;
  wire \rdata_reg[3][1] ;
  wire \rdata_reg[3][20] ;
  wire \rdata_reg[3][21] ;
  wire \rdata_reg[3][22] ;
  wire \rdata_reg[3][23] ;
  wire \rdata_reg[3][24] ;
  wire \rdata_reg[3][25] ;
  wire \rdata_reg[3][26] ;
  wire \rdata_reg[3][27] ;
  wire \rdata_reg[3][28] ;
  wire \rdata_reg[3][29] ;
  wire \rdata_reg[3][2] ;
  wire \rdata_reg[3][30] ;
  wire [31:0]\rdata_reg[3][31] ;
  wire [31:0]\rdata_reg[3][31]_0 ;
  wire \rdata_reg[3][31]_1 ;
  wire \rdata_reg[3][3] ;
  wire \rdata_reg[3][4] ;
  wire \rdata_reg[3][5] ;
  wire \rdata_reg[3][6] ;
  wire \rdata_reg[3][7] ;
  wire \rdata_reg[3][8] ;
  wire \rdata_reg[3][9] ;
  wire \req_bank_reg[3][0]_repN_2_alias ;
  wire \req_bank_reg[3][1]_repN_3_alias ;
  wire \request[3]0 ;
  wire \request[3]082_out ;
  wire \request[3]085_out ;
  wire \request[3]088_out ;
  wire rst_n;
  wire NLW_mem_reg_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_DOADO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_RDADDRECC_UNCONNECTED;

  assign \banks[3].rr_reg[3]_0_sp_1  = \banks[3].rr_reg[3]_0_sn_1 ;
  LUT6 #(
    .INIT(64'h0C0F333700000000)) 
    \banks[3].rr[3][1]_i_2 
       (.I0(\request[3]082_out ),
        .I1(\banks[3].rr_reg[3] [0]),
        .I2(\request[3]088_out ),
        .I3(\request[3]085_out ),
        .I4(\banks[3].rr_reg[3] [1]),
        .I5(\request[3]0 ),
        .O(\banks[3].rr_reg[3][0]_1 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h00AA00000BFF0000)) 
    \banks[3].rr[3][1]_i_3 
       (.I0(\banks[3].rr_reg[3] [0]),
        .I1(\request[3]085_out ),
        .I2(\request[3]088_out ),
        .I3(\banks[3].rr_reg[3] [1]),
        .I4(\request[3]082_out ),
        .I5(\request[3]0 ),
        .O(\banks[3].rr_reg[3][0]_2 ));
  LUT6 #(
    .INIT(64'h300030003C007F00)) 
    \banks[3].rr[3][1]_i_4 
       (.I0(\request[3]088_out ),
        .I1(\banks[3].rr_reg[3] [0]),
        .I2(\banks[3].rr_reg[3] [1]),
        .I3(\request[3]085_out ),
        .I4(\request[3]0 ),
        .I5(\request[3]082_out ),
        .O(\banks[3].rr_reg[3][0]_0 ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "memory_bank/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(36),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(36)) 
    mem_reg
       (.ADDRARDADDR({1'b1,mem_reg_i_3__4_n_0,mem_reg_i_4__4_n_0,mem_reg_i_5__4_n_0,mem_reg_i_6__4_n_0,mem_reg_i_7__4_n_0,mem_reg_i_8__4_n_0,mem_reg_i_9__4_n_0,mem_reg_i_10__4_n_0,mem_reg_i_11__4_n_0,mem_reg_i_12__4_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({1'b1,mem_reg_i_3__4_n_0,mem_reg_i_4__4_n_0,mem_reg_i_5__4_n_0,mem_reg_i_6__4_n_0,mem_reg_i_7__4_n_0,mem_reg_i_8__4_n_0,mem_reg_i_9__4_n_0,mem_reg_i_10__4_n_0,mem_reg_i_11__4_n_0,mem_reg_i_12__4_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b1),
        .CASCADEOUTA(NLW_mem_reg_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DBITERR(NLW_mem_reg_DBITERR_UNCONNECTED),
        .DIADI({mem_reg_i_13__4_n_0,mem_reg_i_14__4_n_0,mem_reg_i_15__4_n_0,mem_reg_i_16__4_n_0,mem_reg_i_17__4_n_0,mem_reg_i_18__4_n_0,mem_reg_i_19__4_n_0,mem_reg_i_20__4_n_0,mem_reg_i_21__4_n_0,mem_reg_i_22__4_n_0,mem_reg_i_23__4_n_0,mem_reg_i_24__4_n_0,mem_reg_i_25__4_n_0,mem_reg_i_26__4_n_0,mem_reg_i_27__4_n_0,mem_reg_i_28__4_n_0,mem_reg_i_29__4_n_0,mem_reg_i_30__4_n_0,mem_reg_i_31__4_n_0,mem_reg_i_32__4_n_0,mem_reg_i_33__4_n_0,mem_reg_i_34__4_n_0,mem_reg_i_35__4_n_0,mem_reg_i_36__4_n_0,mem_reg_i_37__4_n_0,mem_reg_i_38__4_n_0,mem_reg_i_39__4_n_0,mem_reg_i_40__4_n_0,mem_reg_i_41__4_n_0,mem_reg_i_42__4_n_0,mem_reg_i_43__4_n_0,mem_reg_i_44__4_n_0}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0,1'b0,1'b0}),
        .DOADO(NLW_mem_reg_DOADO_UNCONNECTED[31:0]),
        .DOBDO(\br[3]__0 ),
        .DOPADOP(NLW_mem_reg_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(mem_reg_i_1__2_n_0),
        .ENBWREN(mem_reg_i_2__2_n_0),
        .INJECTDBITERR(NLW_mem_reg_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_SBITERR_UNCONNECTED),
        .WEA({mem_reg_i_45__4_n_0,mem_reg_i_46__4_n_0,mem_reg_i_47__4_n_0,mem_reg_i_48__4_n_0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    mem_reg_i_100__3
       (.I0(p_0_in116_in_repN_alias),
        .I1(rst_n),
        .I2(\req_bank_reg[3][1]_repN_3_alias ),
        .I3(\req_bank_reg[3][0]_repN_2_alias ),
        .I4(\banks[3].rr[3][1]_i_3_4 [2]),
        .O(\request[3]088_out ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    mem_reg_i_101__3
       (.I0(p_0_in114_in_repN_3_alias),
        .I1(rst_n),
        .I2(\banks[3].rr[3][1]_i_3_3 [1]),
        .I3(\banks[3].rr[3][1]_i_3_3 [0]),
        .I4(\banks[3].rr[3][1]_i_3_3 [2]),
        .O(\request[3]085_out ));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_10__4
       (.I0(mem_reg_i_59__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_7[2]),
        .O(mem_reg_i_10__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_11__4
       (.I0(mem_reg_i_60__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_7[1]),
        .O(mem_reg_i_11__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_12__4
       (.I0(mem_reg_i_61__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_7[0]),
        .O(mem_reg_i_12__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_13__4
       (.I0(mem_reg_i_62__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[31]),
        .O(mem_reg_i_13__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_14__4
       (.I0(mem_reg_i_63__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[30]),
        .O(mem_reg_i_14__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_15__4
       (.I0(mem_reg_i_64__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[29]),
        .O(mem_reg_i_15__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_16__4
       (.I0(mem_reg_i_65__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[28]),
        .O(mem_reg_i_16__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_17__4
       (.I0(mem_reg_i_66__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[27]),
        .O(mem_reg_i_17__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_18__4
       (.I0(mem_reg_i_67__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[26]),
        .O(mem_reg_i_18__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_19__4
       (.I0(mem_reg_i_68__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[25]),
        .O(mem_reg_i_19__4_n_0));
  LUT5 #(
    .INIT(32'h0ACC0A00)) 
    mem_reg_i_1__2
       (.I0(mem_reg_11[3]),
        .I1(mem_reg_i_49__4_n_0),
        .I2(mem_reg_12[3]),
        .I3(\banks[3].rr_reg[3]_0_sn_1 ),
        .I4(mem_reg_i_51__4_n_0),
        .O(mem_reg_i_1__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_20__4
       (.I0(mem_reg_i_69__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[24]),
        .O(mem_reg_i_20__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_21__4
       (.I0(mem_reg_i_70__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[23]),
        .O(mem_reg_i_21__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_22__4
       (.I0(mem_reg_i_71__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[22]),
        .O(mem_reg_i_22__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_23__4
       (.I0(mem_reg_i_72__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[21]),
        .O(mem_reg_i_23__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_24__4
       (.I0(mem_reg_i_73__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[20]),
        .O(mem_reg_i_24__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_25__4
       (.I0(mem_reg_i_74__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[19]),
        .O(mem_reg_i_25__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_26__4
       (.I0(mem_reg_i_75__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[18]),
        .O(mem_reg_i_26__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_27__4
       (.I0(mem_reg_i_76__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[17]),
        .O(mem_reg_i_27__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_28__4
       (.I0(mem_reg_i_77__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[16]),
        .O(mem_reg_i_28__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_29__4
       (.I0(mem_reg_i_78__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[15]),
        .O(mem_reg_i_29__4_n_0));
  LUT5 #(
    .INIT(32'h050005CC)) 
    mem_reg_i_2__2
       (.I0(mem_reg_12[3]),
        .I1(mem_reg_i_51__4_n_0),
        .I2(mem_reg_11[3]),
        .I3(\banks[3].rr_reg[3]_0_sn_1 ),
        .I4(mem_reg_i_49__4_n_0),
        .O(mem_reg_i_2__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_30__4
       (.I0(mem_reg_i_79__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[14]),
        .O(mem_reg_i_30__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_31__4
       (.I0(mem_reg_i_80__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[13]),
        .O(mem_reg_i_31__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_32__4
       (.I0(mem_reg_i_81__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[12]),
        .O(mem_reg_i_32__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_33__4
       (.I0(mem_reg_i_82__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[11]),
        .O(mem_reg_i_33__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_34__4
       (.I0(mem_reg_i_83__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[10]),
        .O(mem_reg_i_34__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_35__4
       (.I0(mem_reg_i_84__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[9]),
        .O(mem_reg_i_35__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_36__4
       (.I0(mem_reg_i_85__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[8]),
        .O(mem_reg_i_36__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_37__4
       (.I0(mem_reg_i_86__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[7]),
        .O(mem_reg_i_37__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_38__4
       (.I0(mem_reg_i_87__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[6]),
        .O(mem_reg_i_38__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_39__4
       (.I0(mem_reg_i_88__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[5]),
        .O(mem_reg_i_39__4_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_3__4
       (.I0(mem_reg_i_52__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_7[9]),
        .O(mem_reg_i_3__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_40__4
       (.I0(mem_reg_i_89__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[4]),
        .O(mem_reg_i_40__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_41__4
       (.I0(mem_reg_i_90__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[3]),
        .O(mem_reg_i_41__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_42__4
       (.I0(mem_reg_i_91__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[2]),
        .O(mem_reg_i_42__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_43__4
       (.I0(mem_reg_i_92__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[1]),
        .O(mem_reg_i_43__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_44__4
       (.I0(mem_reg_i_93__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_3[0]),
        .O(mem_reg_i_44__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_45__4
       (.I0(mem_reg_i_94__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(Q[3]),
        .O(mem_reg_i_45__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_46__4
       (.I0(mem_reg_i_95__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(Q[2]),
        .O(mem_reg_i_46__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_47__4
       (.I0(mem_reg_i_96__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(Q[1]),
        .O(mem_reg_i_47__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_48__4
       (.I0(mem_reg_i_97__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(Q[0]),
        .O(mem_reg_i_48__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_49__4
       (.I0(mem_reg_11[2]),
        .I1(mem_reg_11[0]),
        .I2(mem_reg_11[1]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_49__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_4__4
       (.I0(mem_reg_i_53__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_7[8]),
        .O(mem_reg_i_4__4_n_0));
  LUT6 #(
    .INIT(64'h88880000CCEF0000)) 
    mem_reg_i_50__4
       (.I0(\banks[3].rr_reg[3] [0]),
        .I1(\banks[3].rr_reg[3] [1]),
        .I2(\request[3]0 ),
        .I3(\request[3]082_out ),
        .I4(\request[3]088_out ),
        .I5(\request[3]085_out ),
        .O(\banks[3].rr_reg[3]_0_sn_1 ));
  LUT6 #(
    .INIT(64'h550F550F55335500)) 
    mem_reg_i_51__4
       (.I0(mem_reg_12[2]),
        .I1(mem_reg_12[0]),
        .I2(mem_reg_12[1]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_51__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_52__4
       (.I0(mem_reg_8[9]),
        .I1(mem_reg_9[9]),
        .I2(mem_reg_10[9]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_52__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_53__4
       (.I0(mem_reg_8[8]),
        .I1(mem_reg_9[8]),
        .I2(mem_reg_10[8]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_53__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_54__4
       (.I0(mem_reg_8[7]),
        .I1(mem_reg_9[7]),
        .I2(mem_reg_10[7]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_54__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_55__4
       (.I0(mem_reg_8[6]),
        .I1(mem_reg_9[6]),
        .I2(mem_reg_10[6]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_55__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_56__4
       (.I0(mem_reg_8[5]),
        .I1(mem_reg_9[5]),
        .I2(mem_reg_10[5]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_56__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_57__4
       (.I0(mem_reg_8[4]),
        .I1(mem_reg_9[4]),
        .I2(mem_reg_10[4]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_57__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_58__4
       (.I0(mem_reg_8[3]),
        .I1(mem_reg_9[3]),
        .I2(mem_reg_10[3]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_58__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_59__4
       (.I0(mem_reg_8[2]),
        .I1(mem_reg_9[2]),
        .I2(mem_reg_10[2]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_59__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_5__4
       (.I0(mem_reg_i_54__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_7[7]),
        .O(mem_reg_i_5__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_60__4
       (.I0(mem_reg_8[1]),
        .I1(mem_reg_9[1]),
        .I2(mem_reg_10[1]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_60__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_61__4
       (.I0(mem_reg_8[0]),
        .I1(mem_reg_9[0]),
        .I2(mem_reg_10[0]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_61__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_62__4
       (.I0(mem_reg_4[31]),
        .I1(mem_reg_5[31]),
        .I2(mem_reg_6[31]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_62__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_63__4
       (.I0(mem_reg_4[30]),
        .I1(mem_reg_5[30]),
        .I2(mem_reg_6[30]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_63__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_64__4
       (.I0(mem_reg_4[29]),
        .I1(mem_reg_5[29]),
        .I2(mem_reg_6[29]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_64__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_65__4
       (.I0(mem_reg_4[28]),
        .I1(mem_reg_5[28]),
        .I2(mem_reg_6[28]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_65__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_66__4
       (.I0(mem_reg_4[27]),
        .I1(mem_reg_5[27]),
        .I2(mem_reg_6[27]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_66__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_67__4
       (.I0(mem_reg_4[26]),
        .I1(mem_reg_5[26]),
        .I2(mem_reg_6[26]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_67__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_68__4
       (.I0(mem_reg_4[25]),
        .I1(mem_reg_5[25]),
        .I2(mem_reg_6[25]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_68__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_69__4
       (.I0(mem_reg_4[24]),
        .I1(mem_reg_5[24]),
        .I2(mem_reg_6[24]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_69__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_6__4
       (.I0(mem_reg_i_55__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_7[6]),
        .O(mem_reg_i_6__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_70__4
       (.I0(mem_reg_4[23]),
        .I1(mem_reg_5[23]),
        .I2(mem_reg_6[23]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_70__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_71__4
       (.I0(mem_reg_4[22]),
        .I1(mem_reg_5[22]),
        .I2(mem_reg_6[22]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_71__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_72__4
       (.I0(mem_reg_4[21]),
        .I1(mem_reg_5[21]),
        .I2(mem_reg_6[21]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_72__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_73__4
       (.I0(mem_reg_4[20]),
        .I1(mem_reg_5[20]),
        .I2(mem_reg_6[20]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_73__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_74__4
       (.I0(mem_reg_4[19]),
        .I1(mem_reg_5[19]),
        .I2(mem_reg_6[19]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_74__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_75__4
       (.I0(mem_reg_4[18]),
        .I1(mem_reg_5[18]),
        .I2(mem_reg_6[18]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_75__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_76__4
       (.I0(mem_reg_4[17]),
        .I1(mem_reg_5[17]),
        .I2(mem_reg_6[17]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_76__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_77__4
       (.I0(mem_reg_4[16]),
        .I1(mem_reg_5[16]),
        .I2(mem_reg_6[16]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_77__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_78__4
       (.I0(mem_reg_4[15]),
        .I1(mem_reg_5[15]),
        .I2(mem_reg_6[15]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_78__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_79__4
       (.I0(mem_reg_4[14]),
        .I1(mem_reg_5[14]),
        .I2(mem_reg_6[14]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_79__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_7__4
       (.I0(mem_reg_i_56__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_7[5]),
        .O(mem_reg_i_7__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_80__4
       (.I0(mem_reg_4[13]),
        .I1(mem_reg_5[13]),
        .I2(mem_reg_6[13]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_80__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_81__4
       (.I0(mem_reg_4[12]),
        .I1(mem_reg_5[12]),
        .I2(mem_reg_6[12]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_81__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_82__4
       (.I0(mem_reg_4[11]),
        .I1(mem_reg_5[11]),
        .I2(mem_reg_6[11]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_82__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_83__4
       (.I0(mem_reg_4[10]),
        .I1(mem_reg_5[10]),
        .I2(mem_reg_6[10]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_83__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_84__4
       (.I0(mem_reg_4[9]),
        .I1(mem_reg_5[9]),
        .I2(mem_reg_6[9]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_84__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_85__4
       (.I0(mem_reg_4[8]),
        .I1(mem_reg_5[8]),
        .I2(mem_reg_6[8]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_85__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_86__4
       (.I0(mem_reg_4[7]),
        .I1(mem_reg_5[7]),
        .I2(mem_reg_6[7]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_86__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_87__4
       (.I0(mem_reg_4[6]),
        .I1(mem_reg_5[6]),
        .I2(mem_reg_6[6]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_87__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_88__4
       (.I0(mem_reg_4[5]),
        .I1(mem_reg_5[5]),
        .I2(mem_reg_6[5]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_88__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_89__4
       (.I0(mem_reg_4[4]),
        .I1(mem_reg_5[4]),
        .I2(mem_reg_6[4]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_89__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_8__4
       (.I0(mem_reg_i_57__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_7[4]),
        .O(mem_reg_i_8__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_90__4
       (.I0(mem_reg_4[3]),
        .I1(mem_reg_5[3]),
        .I2(mem_reg_6[3]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_90__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_91__4
       (.I0(mem_reg_4[2]),
        .I1(mem_reg_5[2]),
        .I2(mem_reg_6[2]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_91__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_92__4
       (.I0(mem_reg_4[1]),
        .I1(mem_reg_5[1]),
        .I2(mem_reg_6[1]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_92__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_93__4
       (.I0(mem_reg_4[0]),
        .I1(mem_reg_5[0]),
        .I2(mem_reg_6[0]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_93__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_94__4
       (.I0(mem_reg_0[3]),
        .I1(mem_reg_1[3]),
        .I2(mem_reg_2[3]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_94__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_95__4
       (.I0(mem_reg_0[2]),
        .I1(mem_reg_1[2]),
        .I2(mem_reg_2[2]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_95__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_96__4
       (.I0(mem_reg_0[1]),
        .I1(mem_reg_1[1]),
        .I2(mem_reg_2[1]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_96__4_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_97__4
       (.I0(mem_reg_0[0]),
        .I1(mem_reg_1[0]),
        .I2(mem_reg_2[0]),
        .I3(\banks[3].rr_reg[3][0]_0 ),
        .I4(\banks[3].rr_reg[3][0]_1 ),
        .I5(\banks[3].rr_reg[3][0]_2 ),
        .O(mem_reg_i_97__4_n_0));
  LUT5 #(
    .INIT(32'h00008000)) 
    mem_reg_i_98__4
       (.I0(\queued_reg_n_0_[0]_repN_1_alias ),
        .I1(rst_n),
        .I2(\banks[3].rr[3][1]_i_3_1 [1]),
        .I3(\banks[3].rr[3][1]_i_3_1 [0]),
        .I4(\banks[3].rr[3][1]_i_3_1 [2]),
        .O(\request[3]0 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    mem_reg_i_99__4
       (.I0(p_0_in112_in_repN_alias),
        .I1(rst_n),
        .I2(\banks[3].rr[3][1]_i_3_2 [1]),
        .I3(\banks[3].rr[3][1]_i_3_2 [0]),
        .I4(\banks[3].rr[3][1]_i_3_2 [2]),
        .O(\request[3]082_out ));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_9__4
       (.I0(mem_reg_i_58__4_n_0),
        .I1(\banks[3].rr_reg[3]_0_sn_1 ),
        .I2(mem_reg_7[3]),
        .O(mem_reg_i_9__4_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][0]_i_2 
       (.I0(\br[3]__0 [0]),
        .I1(rdata[0]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [0]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [0]),
        .O(\rdata[0][0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][10]_i_2 
       (.I0(\br[3]__0 [10]),
        .I1(rdata[10]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [10]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [10]),
        .O(\rdata[0][10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][11]_i_2 
       (.I0(\br[3]__0 [11]),
        .I1(rdata[11]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [11]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [11]),
        .O(\rdata[0][11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][12]_i_2 
       (.I0(\br[3]__0 [12]),
        .I1(rdata[12]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [12]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [12]),
        .O(\rdata[0][12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][13]_i_2 
       (.I0(\br[3]__0 [13]),
        .I1(rdata[13]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [13]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [13]),
        .O(\rdata[0][13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][14]_i_2 
       (.I0(\br[3]__0 [14]),
        .I1(rdata[14]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [14]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [14]),
        .O(\rdata[0][14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][15]_i_2 
       (.I0(\br[3]__0 [15]),
        .I1(rdata[15]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [15]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [15]),
        .O(\rdata[0][15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][16]_i_2 
       (.I0(\br[3]__0 [16]),
        .I1(rdata[16]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [16]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [16]),
        .O(\rdata[0][16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][17]_i_2 
       (.I0(\br[3]__0 [17]),
        .I1(rdata[17]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [17]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [17]),
        .O(\rdata[0][17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][18]_i_2 
       (.I0(\br[3]__0 [18]),
        .I1(rdata[18]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [18]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [18]),
        .O(\rdata[0][18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][19]_i_2 
       (.I0(\br[3]__0 [19]),
        .I1(rdata[19]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [19]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [19]),
        .O(\rdata[0][19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][1]_i_2 
       (.I0(\br[3]__0 [1]),
        .I1(rdata[1]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [1]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [1]),
        .O(\rdata[0][1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][20]_i_2 
       (.I0(\br[3]__0 [20]),
        .I1(rdata[20]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [20]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [20]),
        .O(\rdata[0][20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][21]_i_2 
       (.I0(\br[3]__0 [21]),
        .I1(rdata[21]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [21]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [21]),
        .O(\rdata[0][21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][22]_i_2 
       (.I0(\br[3]__0 [22]),
        .I1(rdata[22]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [22]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [22]),
        .O(\rdata[0][22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][23]_i_2 
       (.I0(\br[3]__0 [23]),
        .I1(rdata[23]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [23]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [23]),
        .O(\rdata[0][23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][24]_i_2 
       (.I0(\br[3]__0 [24]),
        .I1(rdata[24]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [24]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [24]),
        .O(\rdata[0][24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][25]_i_2 
       (.I0(\br[3]__0 [25]),
        .I1(rdata[25]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [25]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [25]),
        .O(\rdata[0][25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][26]_i_2 
       (.I0(\br[3]__0 [26]),
        .I1(rdata[26]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [26]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [26]),
        .O(\rdata[0][26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][27]_i_2 
       (.I0(\br[3]__0 [27]),
        .I1(rdata[27]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [27]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [27]),
        .O(\rdata[0][27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][28]_i_2 
       (.I0(\br[3]__0 [28]),
        .I1(rdata[28]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [28]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [28]),
        .O(\rdata[0][28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][29]_i_2 
       (.I0(\br[3]__0 [29]),
        .I1(rdata[29]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [29]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [29]),
        .O(\rdata[0][29]_i_2_n_0 ));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][2]_i_2 
       (.I0(\br[3]__0 [2]),
        .I1(rdata[2]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [2]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [2]),
        .O(\rdata[0][2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][30]_i_2 
       (.I0(\br[3]__0 [30]),
        .I1(rdata[30]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [30]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [30]),
        .O(\rdata[0][30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][31]_i_3 
       (.I0(\br[3]__0 [31]),
        .I1(rdata[31]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [31]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [31]),
        .O(\rdata[0][31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][3]_i_2 
       (.I0(\br[3]__0 [3]),
        .I1(rdata[3]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [3]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [3]),
        .O(\rdata[0][3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][4]_i_2 
       (.I0(\br[3]__0 [4]),
        .I1(rdata[4]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [4]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [4]),
        .O(\rdata[0][4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][5]_i_2 
       (.I0(\br[3]__0 [5]),
        .I1(rdata[5]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [5]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [5]),
        .O(\rdata[0][5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][6]_i_2 
       (.I0(\br[3]__0 [6]),
        .I1(rdata[6]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [6]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [6]),
        .O(\rdata[0][6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][7]_i_2 
       (.I0(\br[3]__0 [7]),
        .I1(rdata[7]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [7]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [7]),
        .O(\rdata[0][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][8]_i_2 
       (.I0(\br[3]__0 [8]),
        .I1(rdata[8]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [8]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [8]),
        .O(\rdata[0][8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][9]_i_2 
       (.I0(\br[3]__0 [9]),
        .I1(rdata[9]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [9]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [9]),
        .O(\rdata[0][9]_i_2_n_0 ));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][0]_i_2 
       (.I0(\br[3]__0 [0]),
        .I1(rdata[0]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [0]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [0]),
        .O(\rdata[1][0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][10]_i_2 
       (.I0(\br[3]__0 [10]),
        .I1(rdata[10]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [10]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [10]),
        .O(\rdata[1][10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][11]_i_2 
       (.I0(\br[3]__0 [11]),
        .I1(rdata[11]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [11]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [11]),
        .O(\rdata[1][11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][12]_i_2 
       (.I0(\br[3]__0 [12]),
        .I1(rdata[12]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [12]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [12]),
        .O(\rdata[1][12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][13]_i_2 
       (.I0(\br[3]__0 [13]),
        .I1(rdata[13]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [13]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [13]),
        .O(\rdata[1][13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][14]_i_2 
       (.I0(\br[3]__0 [14]),
        .I1(rdata[14]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [14]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [14]),
        .O(\rdata[1][14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][15]_i_2 
       (.I0(\br[3]__0 [15]),
        .I1(rdata[15]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [15]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [15]),
        .O(\rdata[1][15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][16]_i_2 
       (.I0(\br[3]__0 [16]),
        .I1(rdata[16]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [16]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [16]),
        .O(\rdata[1][16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][17]_i_2 
       (.I0(\br[3]__0 [17]),
        .I1(rdata[17]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [17]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [17]),
        .O(\rdata[1][17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][18]_i_2 
       (.I0(\br[3]__0 [18]),
        .I1(rdata[18]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [18]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [18]),
        .O(\rdata[1][18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][19]_i_2 
       (.I0(\br[3]__0 [19]),
        .I1(rdata[19]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [19]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [19]),
        .O(\rdata[1][19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][1]_i_2 
       (.I0(\br[3]__0 [1]),
        .I1(rdata[1]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [1]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [1]),
        .O(\rdata[1][1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][20]_i_2 
       (.I0(\br[3]__0 [20]),
        .I1(rdata[20]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [20]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [20]),
        .O(\rdata[1][20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][21]_i_2 
       (.I0(\br[3]__0 [21]),
        .I1(rdata[21]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [21]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [21]),
        .O(\rdata[1][21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][22]_i_2 
       (.I0(\br[3]__0 [22]),
        .I1(rdata[22]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [22]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [22]),
        .O(\rdata[1][22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][23]_i_2 
       (.I0(\br[3]__0 [23]),
        .I1(rdata[23]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [23]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [23]),
        .O(\rdata[1][23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][24]_i_2 
       (.I0(\br[3]__0 [24]),
        .I1(rdata[24]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [24]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [24]),
        .O(\rdata[1][24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][25]_i_2 
       (.I0(\br[3]__0 [25]),
        .I1(rdata[25]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [25]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [25]),
        .O(\rdata[1][25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][26]_i_2 
       (.I0(\br[3]__0 [26]),
        .I1(rdata[26]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [26]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [26]),
        .O(\rdata[1][26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][27]_i_2 
       (.I0(\br[3]__0 [27]),
        .I1(rdata[27]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [27]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [27]),
        .O(\rdata[1][27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][28]_i_2 
       (.I0(\br[3]__0 [28]),
        .I1(rdata[28]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [28]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [28]),
        .O(\rdata[1][28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][29]_i_2 
       (.I0(\br[3]__0 [29]),
        .I1(rdata[29]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [29]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [29]),
        .O(\rdata[1][29]_i_2_n_0 ));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][2]_i_2 
       (.I0(\br[3]__0 [2]),
        .I1(rdata[2]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [2]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [2]),
        .O(\rdata[1][2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][30]_i_2 
       (.I0(\br[3]__0 [30]),
        .I1(rdata[30]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [30]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [30]),
        .O(\rdata[1][30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][31]_i_3 
       (.I0(\br[3]__0 [31]),
        .I1(rdata[31]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [31]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [31]),
        .O(\rdata[1][31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][3]_i_2 
       (.I0(\br[3]__0 [3]),
        .I1(rdata[3]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [3]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [3]),
        .O(\rdata[1][3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][4]_i_2 
       (.I0(\br[3]__0 [4]),
        .I1(rdata[4]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [4]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [4]),
        .O(\rdata[1][4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][5]_i_2 
       (.I0(\br[3]__0 [5]),
        .I1(rdata[5]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [5]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [5]),
        .O(\rdata[1][5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][6]_i_2 
       (.I0(\br[3]__0 [6]),
        .I1(rdata[6]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [6]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [6]),
        .O(\rdata[1][6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][7]_i_2 
       (.I0(\br[3]__0 [7]),
        .I1(rdata[7]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [7]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [7]),
        .O(\rdata[1][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][8]_i_2 
       (.I0(\br[3]__0 [8]),
        .I1(rdata[8]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [8]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [8]),
        .O(\rdata[1][8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][9]_i_2 
       (.I0(\br[3]__0 [9]),
        .I1(rdata[9]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [9]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [9]),
        .O(\rdata[1][9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][0]_i_2 
       (.I0(\br[3]__0 [0]),
        .I1(rdata[0]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [0]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [0]),
        .O(\rdata[2][0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][10]_i_2 
       (.I0(\br[3]__0 [10]),
        .I1(rdata[10]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [10]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [10]),
        .O(\rdata[2][10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][11]_i_2 
       (.I0(\br[3]__0 [11]),
        .I1(rdata[11]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [11]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [11]),
        .O(\rdata[2][11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][12]_i_2 
       (.I0(\br[3]__0 [12]),
        .I1(rdata[12]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [12]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [12]),
        .O(\rdata[2][12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][13]_i_2 
       (.I0(\br[3]__0 [13]),
        .I1(rdata[13]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [13]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [13]),
        .O(\rdata[2][13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][14]_i_2 
       (.I0(\br[3]__0 [14]),
        .I1(rdata[14]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [14]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [14]),
        .O(\rdata[2][14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][15]_i_2 
       (.I0(\br[3]__0 [15]),
        .I1(rdata[15]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [15]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [15]),
        .O(\rdata[2][15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][16]_i_2 
       (.I0(\br[3]__0 [16]),
        .I1(rdata[16]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [16]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [16]),
        .O(\rdata[2][16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][17]_i_2 
       (.I0(\br[3]__0 [17]),
        .I1(rdata[17]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [17]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [17]),
        .O(\rdata[2][17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][18]_i_2 
       (.I0(\br[3]__0 [18]),
        .I1(rdata[18]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [18]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [18]),
        .O(\rdata[2][18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][19]_i_2 
       (.I0(\br[3]__0 [19]),
        .I1(rdata[19]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [19]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [19]),
        .O(\rdata[2][19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][1]_i_2 
       (.I0(\br[3]__0 [1]),
        .I1(rdata[1]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [1]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [1]),
        .O(\rdata[2][1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][20]_i_2 
       (.I0(\br[3]__0 [20]),
        .I1(rdata[20]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [20]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [20]),
        .O(\rdata[2][20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][21]_i_2 
       (.I0(\br[3]__0 [21]),
        .I1(rdata[21]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [21]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [21]),
        .O(\rdata[2][21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][22]_i_2 
       (.I0(\br[3]__0 [22]),
        .I1(rdata[22]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [22]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [22]),
        .O(\rdata[2][22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][23]_i_2 
       (.I0(\br[3]__0 [23]),
        .I1(rdata[23]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [23]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [23]),
        .O(\rdata[2][23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][24]_i_2 
       (.I0(\br[3]__0 [24]),
        .I1(rdata[24]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [24]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [24]),
        .O(\rdata[2][24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][25]_i_2 
       (.I0(\br[3]__0 [25]),
        .I1(rdata[25]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [25]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [25]),
        .O(\rdata[2][25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][26]_i_2 
       (.I0(\br[3]__0 [26]),
        .I1(rdata[26]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [26]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [26]),
        .O(\rdata[2][26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][27]_i_2 
       (.I0(\br[3]__0 [27]),
        .I1(rdata[27]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [27]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [27]),
        .O(\rdata[2][27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][28]_i_2 
       (.I0(\br[3]__0 [28]),
        .I1(rdata[28]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [28]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [28]),
        .O(\rdata[2][28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][29]_i_2 
       (.I0(\br[3]__0 [29]),
        .I1(rdata[29]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [29]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [29]),
        .O(\rdata[2][29]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][2]_i_2 
       (.I0(\br[3]__0 [2]),
        .I1(rdata[2]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [2]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [2]),
        .O(\rdata[2][2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][30]_i_2 
       (.I0(\br[3]__0 [30]),
        .I1(rdata[30]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [30]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [30]),
        .O(\rdata[2][30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][31]_i_3 
       (.I0(\br[3]__0 [31]),
        .I1(rdata[31]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [31]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [31]),
        .O(\rdata[2][31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][3]_i_2 
       (.I0(\br[3]__0 [3]),
        .I1(rdata[3]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [3]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [3]),
        .O(\rdata[2][3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][4]_i_2 
       (.I0(\br[3]__0 [4]),
        .I1(rdata[4]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [4]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [4]),
        .O(\rdata[2][4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][5]_i_2 
       (.I0(\br[3]__0 [5]),
        .I1(rdata[5]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [5]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [5]),
        .O(\rdata[2][5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][6]_i_2 
       (.I0(\br[3]__0 [6]),
        .I1(rdata[6]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [6]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [6]),
        .O(\rdata[2][6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][7]_i_2 
       (.I0(\br[3]__0 [7]),
        .I1(rdata[7]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [7]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [7]),
        .O(\rdata[2][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][8]_i_2 
       (.I0(\br[3]__0 [8]),
        .I1(rdata[8]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [8]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [8]),
        .O(\rdata[2][8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][9]_i_2 
       (.I0(\br[3]__0 [9]),
        .I1(rdata[9]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [9]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [9]),
        .O(\rdata[2][9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][0]_i_2 
       (.I0(\br[3]__0 [0]),
        .I1(rdata[0]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [0]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [0]),
        .O(\rdata[3][0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][10]_i_2 
       (.I0(\br[3]__0 [10]),
        .I1(rdata[10]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [10]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [10]),
        .O(\rdata[3][10]_i_2_n_0 ));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][11]_i_2 
       (.I0(\br[3]__0 [11]),
        .I1(rdata[11]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [11]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [11]),
        .O(\rdata[3][11]_i_2_n_0 ));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][12]_i_2 
       (.I0(\br[3]__0 [12]),
        .I1(rdata[12]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [12]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [12]),
        .O(\rdata[3][12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][13]_i_2 
       (.I0(\br[3]__0 [13]),
        .I1(rdata[13]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [13]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [13]),
        .O(\rdata[3][13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][14]_i_2 
       (.I0(\br[3]__0 [14]),
        .I1(rdata[14]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [14]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [14]),
        .O(\rdata[3][14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][15]_i_2 
       (.I0(\br[3]__0 [15]),
        .I1(rdata[15]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [15]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [15]),
        .O(\rdata[3][15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][16]_i_2 
       (.I0(\br[3]__0 [16]),
        .I1(rdata[16]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [16]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [16]),
        .O(\rdata[3][16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][17]_i_2 
       (.I0(\br[3]__0 [17]),
        .I1(rdata[17]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [17]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [17]),
        .O(\rdata[3][17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][18]_i_2 
       (.I0(\br[3]__0 [18]),
        .I1(rdata[18]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [18]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [18]),
        .O(\rdata[3][18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][19]_i_2 
       (.I0(\br[3]__0 [19]),
        .I1(rdata[19]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [19]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [19]),
        .O(\rdata[3][19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][1]_i_2 
       (.I0(\br[3]__0 [1]),
        .I1(rdata[1]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [1]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [1]),
        .O(\rdata[3][1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][20]_i_2 
       (.I0(\br[3]__0 [20]),
        .I1(rdata[20]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [20]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [20]),
        .O(\rdata[3][20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][21]_i_2 
       (.I0(\br[3]__0 [21]),
        .I1(rdata[21]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [21]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [21]),
        .O(\rdata[3][21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][22]_i_2 
       (.I0(\br[3]__0 [22]),
        .I1(rdata[22]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [22]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [22]),
        .O(\rdata[3][22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][23]_i_2 
       (.I0(\br[3]__0 [23]),
        .I1(rdata[23]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [23]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [23]),
        .O(\rdata[3][23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][24]_i_2 
       (.I0(\br[3]__0 [24]),
        .I1(rdata[24]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [24]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [24]),
        .O(\rdata[3][24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][25]_i_2 
       (.I0(\br[3]__0 [25]),
        .I1(rdata[25]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [25]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [25]),
        .O(\rdata[3][25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][26]_i_2 
       (.I0(\br[3]__0 [26]),
        .I1(rdata[26]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [26]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [26]),
        .O(\rdata[3][26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][27]_i_2 
       (.I0(\br[3]__0 [27]),
        .I1(rdata[27]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [27]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [27]),
        .O(\rdata[3][27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][28]_i_2 
       (.I0(\br[3]__0 [28]),
        .I1(rdata[28]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [28]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [28]),
        .O(\rdata[3][28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][29]_i_2 
       (.I0(\br[3]__0 [29]),
        .I1(rdata[29]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [29]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [29]),
        .O(\rdata[3][29]_i_2_n_0 ));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][2]_i_2 
       (.I0(\br[3]__0 [2]),
        .I1(rdata[2]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [2]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [2]),
        .O(\rdata[3][2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][30]_i_2 
       (.I0(\br[3]__0 [30]),
        .I1(rdata[30]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [30]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [30]),
        .O(\rdata[3][30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][31]_i_3 
       (.I0(\br[3]__0 [31]),
        .I1(rdata[31]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [31]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [31]),
        .O(\rdata[3][31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][3]_i_2 
       (.I0(\br[3]__0 [3]),
        .I1(rdata[3]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [3]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [3]),
        .O(\rdata[3][3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][4]_i_2 
       (.I0(\br[3]__0 [4]),
        .I1(rdata[4]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [4]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [4]),
        .O(\rdata[3][4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][5]_i_2 
       (.I0(\br[3]__0 [5]),
        .I1(rdata[5]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [5]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [5]),
        .O(\rdata[3][5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][6]_i_2 
       (.I0(\br[3]__0 [6]),
        .I1(rdata[6]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [6]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [6]),
        .O(\rdata[3][6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][7]_i_2 
       (.I0(\br[3]__0 [7]),
        .I1(rdata[7]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [7]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [7]),
        .O(\rdata[3][7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][8]_i_2 
       (.I0(\br[3]__0 [8]),
        .I1(rdata[8]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [8]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [8]),
        .O(\rdata[3][8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][9]_i_2 
       (.I0(\br[3]__0 [9]),
        .I1(rdata[9]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [9]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [9]),
        .O(\rdata[3][9]_i_2_n_0 ));
  MUXF7 \rdata_reg[0][0]_i_1 
       (.I0(\rdata[0][0]_i_2_n_0 ),
        .I1(\rdata_reg[0][0]_0 ),
        .O(\pending_bank_reg[0][2] [0]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][10]_i_1 
       (.I0(\rdata[0][10]_i_2_n_0 ),
        .I1(\rdata_reg[0][10] ),
        .O(\pending_bank_reg[0][2] [10]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][11]_i_1 
       (.I0(\rdata[0][11]_i_2_n_0 ),
        .I1(\rdata_reg[0][11] ),
        .O(\pending_bank_reg[0][2] [11]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][12]_i_1 
       (.I0(\rdata[0][12]_i_2_n_0 ),
        .I1(\rdata_reg[0][12] ),
        .O(\pending_bank_reg[0][2] [12]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][13]_i_1 
       (.I0(\rdata[0][13]_i_2_n_0 ),
        .I1(\rdata_reg[0][13] ),
        .O(\pending_bank_reg[0][2] [13]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][14]_i_1 
       (.I0(\rdata[0][14]_i_2_n_0 ),
        .I1(\rdata_reg[0][14] ),
        .O(\pending_bank_reg[0][2] [14]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][15]_i_1 
       (.I0(\rdata[0][15]_i_2_n_0 ),
        .I1(\rdata_reg[0][15] ),
        .O(\pending_bank_reg[0][2] [15]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][16]_i_1 
       (.I0(\rdata[0][16]_i_2_n_0 ),
        .I1(\rdata_reg[0][16] ),
        .O(\pending_bank_reg[0][2] [16]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][17]_i_1 
       (.I0(\rdata[0][17]_i_2_n_0 ),
        .I1(\rdata_reg[0][17] ),
        .O(\pending_bank_reg[0][2] [17]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][18]_i_1 
       (.I0(\rdata[0][18]_i_2_n_0 ),
        .I1(\rdata_reg[0][18] ),
        .O(\pending_bank_reg[0][2] [18]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][19]_i_1 
       (.I0(\rdata[0][19]_i_2_n_0 ),
        .I1(\rdata_reg[0][19] ),
        .O(\pending_bank_reg[0][2] [19]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][1]_i_1 
       (.I0(\rdata[0][1]_i_2_n_0 ),
        .I1(\rdata_reg[0][1] ),
        .O(\pending_bank_reg[0][2] [1]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][20]_i_1 
       (.I0(\rdata[0][20]_i_2_n_0 ),
        .I1(\rdata_reg[0][20] ),
        .O(\pending_bank_reg[0][2] [20]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][21]_i_1 
       (.I0(\rdata[0][21]_i_2_n_0 ),
        .I1(\rdata_reg[0][21] ),
        .O(\pending_bank_reg[0][2] [21]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][22]_i_1 
       (.I0(\rdata[0][22]_i_2_n_0 ),
        .I1(\rdata_reg[0][22] ),
        .O(\pending_bank_reg[0][2] [22]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][23]_i_1 
       (.I0(\rdata[0][23]_i_2_n_0 ),
        .I1(\rdata_reg[0][23] ),
        .O(\pending_bank_reg[0][2] [23]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][24]_i_1 
       (.I0(\rdata[0][24]_i_2_n_0 ),
        .I1(\rdata_reg[0][24] ),
        .O(\pending_bank_reg[0][2] [24]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][25]_i_1 
       (.I0(\rdata[0][25]_i_2_n_0 ),
        .I1(\rdata_reg[0][25] ),
        .O(\pending_bank_reg[0][2] [25]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][26]_i_1 
       (.I0(\rdata[0][26]_i_2_n_0 ),
        .I1(\rdata_reg[0][26] ),
        .O(\pending_bank_reg[0][2] [26]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][27]_i_1 
       (.I0(\rdata[0][27]_i_2_n_0 ),
        .I1(\rdata_reg[0][27] ),
        .O(\pending_bank_reg[0][2] [27]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][28]_i_1 
       (.I0(\rdata[0][28]_i_2_n_0 ),
        .I1(\rdata_reg[0][28] ),
        .O(\pending_bank_reg[0][2] [28]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][29]_i_1 
       (.I0(\rdata[0][29]_i_2_n_0 ),
        .I1(\rdata_reg[0][29] ),
        .O(\pending_bank_reg[0][2] [29]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][2]_i_1 
       (.I0(\rdata[0][2]_i_2_n_0 ),
        .I1(\rdata_reg[0][2] ),
        .O(\pending_bank_reg[0][2] [2]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][30]_i_1 
       (.I0(\rdata[0][30]_i_2_n_0 ),
        .I1(\rdata_reg[0][30] ),
        .O(\pending_bank_reg[0][2] [30]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][31]_i_2 
       (.I0(\rdata[0][31]_i_3_n_0 ),
        .I1(\rdata_reg[0][31] ),
        .O(\pending_bank_reg[0][2] [31]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][3]_i_1 
       (.I0(\rdata[0][3]_i_2_n_0 ),
        .I1(\rdata_reg[0][3] ),
        .O(\pending_bank_reg[0][2] [3]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][4]_i_1 
       (.I0(\rdata[0][4]_i_2_n_0 ),
        .I1(\rdata_reg[0][4] ),
        .O(\pending_bank_reg[0][2] [4]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][5]_i_1 
       (.I0(\rdata[0][5]_i_2_n_0 ),
        .I1(\rdata_reg[0][5] ),
        .O(\pending_bank_reg[0][2] [5]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][6]_i_1 
       (.I0(\rdata[0][6]_i_2_n_0 ),
        .I1(\rdata_reg[0][6] ),
        .O(\pending_bank_reg[0][2] [6]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][7]_i_1 
       (.I0(\rdata[0][7]_i_2_n_0 ),
        .I1(\rdata_reg[0][7] ),
        .O(\pending_bank_reg[0][2] [7]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][8]_i_1 
       (.I0(\rdata[0][8]_i_2_n_0 ),
        .I1(\rdata_reg[0][8] ),
        .O(\pending_bank_reg[0][2] [8]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[0][9]_i_1 
       (.I0(\rdata[0][9]_i_2_n_0 ),
        .I1(\rdata_reg[0][9] ),
        .O(\pending_bank_reg[0][2] [9]),
        .S(\rdata_reg[0][0] [2]));
  MUXF7 \rdata_reg[1][0]_i_1 
       (.I0(\rdata[1][0]_i_2_n_0 ),
        .I1(\rdata_reg[1][0]_0 ),
        .O(\pending_bank_reg[1][2] [0]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][10]_i_1 
       (.I0(\rdata[1][10]_i_2_n_0 ),
        .I1(\rdata_reg[1][10] ),
        .O(\pending_bank_reg[1][2] [10]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][11]_i_1 
       (.I0(\rdata[1][11]_i_2_n_0 ),
        .I1(\rdata_reg[1][11] ),
        .O(\pending_bank_reg[1][2] [11]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][12]_i_1 
       (.I0(\rdata[1][12]_i_2_n_0 ),
        .I1(\rdata_reg[1][12] ),
        .O(\pending_bank_reg[1][2] [12]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][13]_i_1 
       (.I0(\rdata[1][13]_i_2_n_0 ),
        .I1(\rdata_reg[1][13] ),
        .O(\pending_bank_reg[1][2] [13]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][14]_i_1 
       (.I0(\rdata[1][14]_i_2_n_0 ),
        .I1(\rdata_reg[1][14] ),
        .O(\pending_bank_reg[1][2] [14]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][15]_i_1 
       (.I0(\rdata[1][15]_i_2_n_0 ),
        .I1(\rdata_reg[1][15] ),
        .O(\pending_bank_reg[1][2] [15]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][16]_i_1 
       (.I0(\rdata[1][16]_i_2_n_0 ),
        .I1(\rdata_reg[1][16] ),
        .O(\pending_bank_reg[1][2] [16]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][17]_i_1 
       (.I0(\rdata[1][17]_i_2_n_0 ),
        .I1(\rdata_reg[1][17] ),
        .O(\pending_bank_reg[1][2] [17]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][18]_i_1 
       (.I0(\rdata[1][18]_i_2_n_0 ),
        .I1(\rdata_reg[1][18] ),
        .O(\pending_bank_reg[1][2] [18]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][19]_i_1 
       (.I0(\rdata[1][19]_i_2_n_0 ),
        .I1(\rdata_reg[1][19] ),
        .O(\pending_bank_reg[1][2] [19]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][1]_i_1 
       (.I0(\rdata[1][1]_i_2_n_0 ),
        .I1(\rdata_reg[1][1] ),
        .O(\pending_bank_reg[1][2] [1]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][20]_i_1 
       (.I0(\rdata[1][20]_i_2_n_0 ),
        .I1(\rdata_reg[1][20] ),
        .O(\pending_bank_reg[1][2] [20]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][21]_i_1 
       (.I0(\rdata[1][21]_i_2_n_0 ),
        .I1(\rdata_reg[1][21] ),
        .O(\pending_bank_reg[1][2] [21]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][22]_i_1 
       (.I0(\rdata[1][22]_i_2_n_0 ),
        .I1(\rdata_reg[1][22] ),
        .O(\pending_bank_reg[1][2] [22]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][23]_i_1 
       (.I0(\rdata[1][23]_i_2_n_0 ),
        .I1(\rdata_reg[1][23] ),
        .O(\pending_bank_reg[1][2] [23]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][24]_i_1 
       (.I0(\rdata[1][24]_i_2_n_0 ),
        .I1(\rdata_reg[1][24] ),
        .O(\pending_bank_reg[1][2] [24]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][25]_i_1 
       (.I0(\rdata[1][25]_i_2_n_0 ),
        .I1(\rdata_reg[1][25] ),
        .O(\pending_bank_reg[1][2] [25]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][26]_i_1 
       (.I0(\rdata[1][26]_i_2_n_0 ),
        .I1(\rdata_reg[1][26] ),
        .O(\pending_bank_reg[1][2] [26]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][27]_i_1 
       (.I0(\rdata[1][27]_i_2_n_0 ),
        .I1(\rdata_reg[1][27] ),
        .O(\pending_bank_reg[1][2] [27]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][28]_i_1 
       (.I0(\rdata[1][28]_i_2_n_0 ),
        .I1(\rdata_reg[1][28] ),
        .O(\pending_bank_reg[1][2] [28]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][29]_i_1 
       (.I0(\rdata[1][29]_i_2_n_0 ),
        .I1(\rdata_reg[1][29] ),
        .O(\pending_bank_reg[1][2] [29]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][2]_i_1 
       (.I0(\rdata[1][2]_i_2_n_0 ),
        .I1(\rdata_reg[1][2] ),
        .O(\pending_bank_reg[1][2] [2]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][30]_i_1 
       (.I0(\rdata[1][30]_i_2_n_0 ),
        .I1(\rdata_reg[1][30] ),
        .O(\pending_bank_reg[1][2] [30]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][31]_i_2 
       (.I0(\rdata[1][31]_i_3_n_0 ),
        .I1(\rdata_reg[1][31] ),
        .O(\pending_bank_reg[1][2] [31]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][3]_i_1 
       (.I0(\rdata[1][3]_i_2_n_0 ),
        .I1(\rdata_reg[1][3] ),
        .O(\pending_bank_reg[1][2] [3]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][4]_i_1 
       (.I0(\rdata[1][4]_i_2_n_0 ),
        .I1(\rdata_reg[1][4] ),
        .O(\pending_bank_reg[1][2] [4]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][5]_i_1 
       (.I0(\rdata[1][5]_i_2_n_0 ),
        .I1(\rdata_reg[1][5] ),
        .O(\pending_bank_reg[1][2] [5]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][6]_i_1 
       (.I0(\rdata[1][6]_i_2_n_0 ),
        .I1(\rdata_reg[1][6] ),
        .O(\pending_bank_reg[1][2] [6]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][7]_i_1 
       (.I0(\rdata[1][7]_i_2_n_0 ),
        .I1(\rdata_reg[1][7] ),
        .O(\pending_bank_reg[1][2] [7]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][8]_i_1 
       (.I0(\rdata[1][8]_i_2_n_0 ),
        .I1(\rdata_reg[1][8] ),
        .O(\pending_bank_reg[1][2] [8]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[1][9]_i_1 
       (.I0(\rdata[1][9]_i_2_n_0 ),
        .I1(\rdata_reg[1][9] ),
        .O(\pending_bank_reg[1][2] [9]),
        .S(\rdata_reg[1][0] [2]));
  MUXF7 \rdata_reg[2][0]_i_1 
       (.I0(\rdata[2][0]_i_2_n_0 ),
        .I1(\rdata_reg[2][0]_0 ),
        .O(\pending_bank_reg[2][2] [0]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][10]_i_1 
       (.I0(\rdata[2][10]_i_2_n_0 ),
        .I1(\rdata_reg[2][10] ),
        .O(\pending_bank_reg[2][2] [10]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][11]_i_1 
       (.I0(\rdata[2][11]_i_2_n_0 ),
        .I1(\rdata_reg[2][11] ),
        .O(\pending_bank_reg[2][2] [11]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][12]_i_1 
       (.I0(\rdata[2][12]_i_2_n_0 ),
        .I1(\rdata_reg[2][12] ),
        .O(\pending_bank_reg[2][2] [12]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][13]_i_1 
       (.I0(\rdata[2][13]_i_2_n_0 ),
        .I1(\rdata_reg[2][13] ),
        .O(\pending_bank_reg[2][2] [13]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][14]_i_1 
       (.I0(\rdata[2][14]_i_2_n_0 ),
        .I1(\rdata_reg[2][14] ),
        .O(\pending_bank_reg[2][2] [14]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][15]_i_1 
       (.I0(\rdata[2][15]_i_2_n_0 ),
        .I1(\rdata_reg[2][15] ),
        .O(\pending_bank_reg[2][2] [15]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][16]_i_1 
       (.I0(\rdata[2][16]_i_2_n_0 ),
        .I1(\rdata_reg[2][16] ),
        .O(\pending_bank_reg[2][2] [16]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][17]_i_1 
       (.I0(\rdata[2][17]_i_2_n_0 ),
        .I1(\rdata_reg[2][17] ),
        .O(\pending_bank_reg[2][2] [17]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][18]_i_1 
       (.I0(\rdata[2][18]_i_2_n_0 ),
        .I1(\rdata_reg[2][18] ),
        .O(\pending_bank_reg[2][2] [18]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][19]_i_1 
       (.I0(\rdata[2][19]_i_2_n_0 ),
        .I1(\rdata_reg[2][19] ),
        .O(\pending_bank_reg[2][2] [19]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][1]_i_1 
       (.I0(\rdata[2][1]_i_2_n_0 ),
        .I1(\rdata_reg[2][1] ),
        .O(\pending_bank_reg[2][2] [1]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][20]_i_1 
       (.I0(\rdata[2][20]_i_2_n_0 ),
        .I1(\rdata_reg[2][20] ),
        .O(\pending_bank_reg[2][2] [20]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][21]_i_1 
       (.I0(\rdata[2][21]_i_2_n_0 ),
        .I1(\rdata_reg[2][21] ),
        .O(\pending_bank_reg[2][2] [21]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][22]_i_1 
       (.I0(\rdata[2][22]_i_2_n_0 ),
        .I1(\rdata_reg[2][22] ),
        .O(\pending_bank_reg[2][2] [22]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][23]_i_1 
       (.I0(\rdata[2][23]_i_2_n_0 ),
        .I1(\rdata_reg[2][23] ),
        .O(\pending_bank_reg[2][2] [23]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][24]_i_1 
       (.I0(\rdata[2][24]_i_2_n_0 ),
        .I1(\rdata_reg[2][24] ),
        .O(\pending_bank_reg[2][2] [24]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][25]_i_1 
       (.I0(\rdata[2][25]_i_2_n_0 ),
        .I1(\rdata_reg[2][25] ),
        .O(\pending_bank_reg[2][2] [25]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][26]_i_1 
       (.I0(\rdata[2][26]_i_2_n_0 ),
        .I1(\rdata_reg[2][26] ),
        .O(\pending_bank_reg[2][2] [26]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][27]_i_1 
       (.I0(\rdata[2][27]_i_2_n_0 ),
        .I1(\rdata_reg[2][27] ),
        .O(\pending_bank_reg[2][2] [27]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][28]_i_1 
       (.I0(\rdata[2][28]_i_2_n_0 ),
        .I1(\rdata_reg[2][28] ),
        .O(\pending_bank_reg[2][2] [28]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][29]_i_1 
       (.I0(\rdata[2][29]_i_2_n_0 ),
        .I1(\rdata_reg[2][29] ),
        .O(\pending_bank_reg[2][2] [29]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][2]_i_1 
       (.I0(\rdata[2][2]_i_2_n_0 ),
        .I1(\rdata_reg[2][2] ),
        .O(\pending_bank_reg[2][2] [2]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][30]_i_1 
       (.I0(\rdata[2][30]_i_2_n_0 ),
        .I1(\rdata_reg[2][30] ),
        .O(\pending_bank_reg[2][2] [30]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][31]_i_2 
       (.I0(\rdata[2][31]_i_3_n_0 ),
        .I1(\rdata_reg[2][31] ),
        .O(\pending_bank_reg[2][2] [31]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][3]_i_1 
       (.I0(\rdata[2][3]_i_2_n_0 ),
        .I1(\rdata_reg[2][3] ),
        .O(\pending_bank_reg[2][2] [3]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][4]_i_1 
       (.I0(\rdata[2][4]_i_2_n_0 ),
        .I1(\rdata_reg[2][4] ),
        .O(\pending_bank_reg[2][2] [4]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][5]_i_1 
       (.I0(\rdata[2][5]_i_2_n_0 ),
        .I1(\rdata_reg[2][5] ),
        .O(\pending_bank_reg[2][2] [5]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][6]_i_1 
       (.I0(\rdata[2][6]_i_2_n_0 ),
        .I1(\rdata_reg[2][6] ),
        .O(\pending_bank_reg[2][2] [6]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][7]_i_1 
       (.I0(\rdata[2][7]_i_2_n_0 ),
        .I1(\rdata_reg[2][7] ),
        .O(\pending_bank_reg[2][2] [7]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][8]_i_1 
       (.I0(\rdata[2][8]_i_2_n_0 ),
        .I1(\rdata_reg[2][8] ),
        .O(\pending_bank_reg[2][2] [8]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[2][9]_i_1 
       (.I0(\rdata[2][9]_i_2_n_0 ),
        .I1(\rdata_reg[2][9] ),
        .O(\pending_bank_reg[2][2] [9]),
        .S(\rdata_reg[2][0] [2]));
  MUXF7 \rdata_reg[3][0]_i_1 
       (.I0(\rdata[3][0]_i_2_n_0 ),
        .I1(\rdata_reg[3][0]_0 ),
        .O(D[0]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][10]_i_1 
       (.I0(\rdata[3][10]_i_2_n_0 ),
        .I1(\rdata_reg[3][10] ),
        .O(D[10]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][11]_i_1 
       (.I0(\rdata[3][11]_i_2_n_0 ),
        .I1(\rdata_reg[3][11] ),
        .O(D[11]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][12]_i_1 
       (.I0(\rdata[3][12]_i_2_n_0 ),
        .I1(\rdata_reg[3][12] ),
        .O(D[12]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][13]_i_1 
       (.I0(\rdata[3][13]_i_2_n_0 ),
        .I1(\rdata_reg[3][13] ),
        .O(D[13]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][14]_i_1 
       (.I0(\rdata[3][14]_i_2_n_0 ),
        .I1(\rdata_reg[3][14] ),
        .O(D[14]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][15]_i_1 
       (.I0(\rdata[3][15]_i_2_n_0 ),
        .I1(\rdata_reg[3][15] ),
        .O(D[15]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][16]_i_1 
       (.I0(\rdata[3][16]_i_2_n_0 ),
        .I1(\rdata_reg[3][16] ),
        .O(D[16]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][17]_i_1 
       (.I0(\rdata[3][17]_i_2_n_0 ),
        .I1(\rdata_reg[3][17] ),
        .O(D[17]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][18]_i_1 
       (.I0(\rdata[3][18]_i_2_n_0 ),
        .I1(\rdata_reg[3][18] ),
        .O(D[18]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][19]_i_1 
       (.I0(\rdata[3][19]_i_2_n_0 ),
        .I1(\rdata_reg[3][19] ),
        .O(D[19]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][1]_i_1 
       (.I0(\rdata[3][1]_i_2_n_0 ),
        .I1(\rdata_reg[3][1] ),
        .O(D[1]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][20]_i_1 
       (.I0(\rdata[3][20]_i_2_n_0 ),
        .I1(\rdata_reg[3][20] ),
        .O(D[20]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][21]_i_1 
       (.I0(\rdata[3][21]_i_2_n_0 ),
        .I1(\rdata_reg[3][21] ),
        .O(D[21]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][22]_i_1 
       (.I0(\rdata[3][22]_i_2_n_0 ),
        .I1(\rdata_reg[3][22] ),
        .O(D[22]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][23]_i_1 
       (.I0(\rdata[3][23]_i_2_n_0 ),
        .I1(\rdata_reg[3][23] ),
        .O(D[23]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][24]_i_1 
       (.I0(\rdata[3][24]_i_2_n_0 ),
        .I1(\rdata_reg[3][24] ),
        .O(D[24]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][25]_i_1 
       (.I0(\rdata[3][25]_i_2_n_0 ),
        .I1(\rdata_reg[3][25] ),
        .O(D[25]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][26]_i_1 
       (.I0(\rdata[3][26]_i_2_n_0 ),
        .I1(\rdata_reg[3][26] ),
        .O(D[26]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][27]_i_1 
       (.I0(\rdata[3][27]_i_2_n_0 ),
        .I1(\rdata_reg[3][27] ),
        .O(D[27]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][28]_i_1 
       (.I0(\rdata[3][28]_i_2_n_0 ),
        .I1(\rdata_reg[3][28] ),
        .O(D[28]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][29]_i_1 
       (.I0(\rdata[3][29]_i_2_n_0 ),
        .I1(\rdata_reg[3][29] ),
        .O(D[29]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][2]_i_1 
       (.I0(\rdata[3][2]_i_2_n_0 ),
        .I1(\rdata_reg[3][2] ),
        .O(D[2]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][30]_i_1 
       (.I0(\rdata[3][30]_i_2_n_0 ),
        .I1(\rdata_reg[3][30] ),
        .O(D[30]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][31]_i_2 
       (.I0(\rdata[3][31]_i_3_n_0 ),
        .I1(\rdata_reg[3][31]_1 ),
        .O(D[31]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][3]_i_1 
       (.I0(\rdata[3][3]_i_2_n_0 ),
        .I1(\rdata_reg[3][3] ),
        .O(D[3]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][4]_i_1 
       (.I0(\rdata[3][4]_i_2_n_0 ),
        .I1(\rdata_reg[3][4] ),
        .O(D[4]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][5]_i_1 
       (.I0(\rdata[3][5]_i_2_n_0 ),
        .I1(\rdata_reg[3][5] ),
        .O(D[5]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][6]_i_1 
       (.I0(\rdata[3][6]_i_2_n_0 ),
        .I1(\rdata_reg[3][6] ),
        .O(D[6]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][7]_i_1 
       (.I0(\rdata[3][7]_i_2_n_0 ),
        .I1(\rdata_reg[3][7] ),
        .O(D[7]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][8]_i_1 
       (.I0(\rdata[3][8]_i_2_n_0 ),
        .I1(\rdata_reg[3][8] ),
        .O(D[8]),
        .S(\rdata_reg[3][0] [2]));
  MUXF7 \rdata_reg[3][9]_i_1 
       (.I0(\rdata[3][9]_i_2_n_0 ),
        .I1(\rdata_reg[3][9] ),
        .O(D[9]),
        .S(\rdata_reg[3][0] [2]));
endmodule

(* ORIG_REF_NAME = "memory_bank" *) 
module memory_bank_3
   (\banks[4].rr_reg[4]_0_sp_1 ,
    \banks[4].rr_reg[4][0]_0 ,
    \banks[4].rr_reg[4][0]_1 ,
    \banks[4].rr_reg[4][0]_2 ,
    rdata,
    Q,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    mem_reg_5,
    mem_reg_6,
    mem_reg_7,
    mem_reg_8,
    mem_reg_9,
    mem_reg_10,
    mem_reg_11,
    mem_reg_12,
    \banks[4].rr_reg[4] ,
    \banks[4].rr[4][1]_i_3_0 ,
    rst_n,
    \banks[4].rr[4][1]_i_3_1 ,
    p_0_in112_in,
    \banks[4].rr[4][1]_i_3_2 ,
    p_0_in114_in,
    \banks[4].rr[4][1]_i_3_3 ,
    p_0_in116_in,
    \banks[4].rr[4][1]_i_3_4 ,
    clk,
    p_0_in114_in_repN_3_alias,
    p_0_in112_in_repN_alias,
    \req_bank_reg[3][0]_repN_alias ,
    \req_bank_reg[3][1]_repN_alias ,
    p_0_in116_in_repN_6_alias);
  output \banks[4].rr_reg[4]_0_sp_1 ;
  output \banks[4].rr_reg[4][0]_0 ;
  output \banks[4].rr_reg[4][0]_1 ;
  output \banks[4].rr_reg[4][0]_2 ;
  output [31:0]rdata;
  input [3:0]Q;
  input [3:0]mem_reg_0;
  input [3:0]mem_reg_1;
  input [3:0]mem_reg_2;
  input [31:0]mem_reg_3;
  input [31:0]mem_reg_4;
  input [31:0]mem_reg_5;
  input [31:0]mem_reg_6;
  input [9:0]mem_reg_7;
  input [9:0]mem_reg_8;
  input [9:0]mem_reg_9;
  input [9:0]mem_reg_10;
  input [3:0]mem_reg_11;
  input [3:0]mem_reg_12;
  input [1:0]\banks[4].rr_reg[4] ;
  input \banks[4].rr[4][1]_i_3_0 ;
  input rst_n;
  input [2:0]\banks[4].rr[4][1]_i_3_1 ;
  input p_0_in112_in;
  input [2:0]\banks[4].rr[4][1]_i_3_2 ;
  input p_0_in114_in;
  input [2:0]\banks[4].rr[4][1]_i_3_3 ;
  input p_0_in116_in;
  input [2:0]\banks[4].rr[4][1]_i_3_4 ;
  input clk;
  input p_0_in114_in_repN_3_alias;
  input p_0_in112_in_repN_alias;
  input \req_bank_reg[3][0]_repN_alias ;
  input \req_bank_reg[3][1]_repN_alias ;
  input p_0_in116_in_repN_6_alias;

  wire [3:0]Q;
  wire \banks[4].rr[4][1]_i_3_0 ;
  wire [2:0]\banks[4].rr[4][1]_i_3_1 ;
  wire [2:0]\banks[4].rr[4][1]_i_3_2 ;
  wire [2:0]\banks[4].rr[4][1]_i_3_3 ;
  wire [2:0]\banks[4].rr[4][1]_i_3_4 ;
  wire [1:0]\banks[4].rr_reg[4] ;
  wire \banks[4].rr_reg[4][0]_0 ;
  wire \banks[4].rr_reg[4][0]_1 ;
  wire \banks[4].rr_reg[4][0]_2 ;
  wire \banks[4].rr_reg[4]_0_sn_1 ;
  wire clk;
  wire [3:0]mem_reg_0;
  wire [3:0]mem_reg_1;
  wire [9:0]mem_reg_10;
  wire [3:0]mem_reg_11;
  wire [3:0]mem_reg_12;
  wire [3:0]mem_reg_2;
  wire [31:0]mem_reg_3;
  wire [31:0]mem_reg_4;
  wire [31:0]mem_reg_5;
  wire [31:0]mem_reg_6;
  wire [9:0]mem_reg_7;
  wire [9:0]mem_reg_8;
  wire [9:0]mem_reg_9;
  wire mem_reg_i_10__3_n_0;
  wire mem_reg_i_11__3_n_0;
  wire mem_reg_i_12__3_n_0;
  wire mem_reg_i_13__3_n_0;
  wire mem_reg_i_14__3_n_0;
  wire mem_reg_i_15__3_n_0;
  wire mem_reg_i_16__3_n_0;
  wire mem_reg_i_17__3_n_0;
  wire mem_reg_i_18__3_n_0;
  wire mem_reg_i_19__3_n_0;
  wire mem_reg_i_1__3_n_0;
  wire mem_reg_i_20__3_n_0;
  wire mem_reg_i_21__3_n_0;
  wire mem_reg_i_22__3_n_0;
  wire mem_reg_i_23__3_n_0;
  wire mem_reg_i_24__3_n_0;
  wire mem_reg_i_25__3_n_0;
  wire mem_reg_i_26__3_n_0;
  wire mem_reg_i_27__3_n_0;
  wire mem_reg_i_28__3_n_0;
  wire mem_reg_i_29__3_n_0;
  wire mem_reg_i_2__3_n_0;
  wire mem_reg_i_30__3_n_0;
  wire mem_reg_i_31__3_n_0;
  wire mem_reg_i_32__3_n_0;
  wire mem_reg_i_33__3_n_0;
  wire mem_reg_i_34__3_n_0;
  wire mem_reg_i_35__3_n_0;
  wire mem_reg_i_36__3_n_0;
  wire mem_reg_i_37__3_n_0;
  wire mem_reg_i_38__3_n_0;
  wire mem_reg_i_39__3_n_0;
  wire mem_reg_i_3__3_n_0;
  wire mem_reg_i_40__3_n_0;
  wire mem_reg_i_41__3_n_0;
  wire mem_reg_i_42__3_n_0;
  wire mem_reg_i_43__3_n_0;
  wire mem_reg_i_44__3_n_0;
  wire mem_reg_i_45__3_n_0;
  wire mem_reg_i_46__3_n_0;
  wire mem_reg_i_47__3_n_0;
  wire mem_reg_i_48__3_n_0;
  wire mem_reg_i_49__3_n_0;
  wire mem_reg_i_4__3_n_0;
  wire mem_reg_i_51__3_n_0;
  wire mem_reg_i_52__3_n_0;
  wire mem_reg_i_53__3_n_0;
  wire mem_reg_i_54__3_n_0;
  wire mem_reg_i_55__3_n_0;
  wire mem_reg_i_56__3_n_0;
  wire mem_reg_i_57__3_n_0;
  wire mem_reg_i_58__3_n_0;
  wire mem_reg_i_59__3_n_0;
  wire mem_reg_i_5__3_n_0;
  wire mem_reg_i_60__3_n_0;
  wire mem_reg_i_61__3_n_0;
  wire mem_reg_i_62__3_n_0;
  wire mem_reg_i_63__3_n_0;
  wire mem_reg_i_64__3_n_0;
  wire mem_reg_i_65__3_n_0;
  wire mem_reg_i_66__3_n_0;
  wire mem_reg_i_67__3_n_0;
  wire mem_reg_i_68__3_n_0;
  wire mem_reg_i_69__3_n_0;
  wire mem_reg_i_6__3_n_0;
  wire mem_reg_i_70__3_n_0;
  wire mem_reg_i_71__3_n_0;
  wire mem_reg_i_72__3_n_0;
  wire mem_reg_i_73__3_n_0;
  wire mem_reg_i_74__3_n_0;
  wire mem_reg_i_75__3_n_0;
  wire mem_reg_i_76__3_n_0;
  wire mem_reg_i_77__3_n_0;
  wire mem_reg_i_78__3_n_0;
  wire mem_reg_i_79__3_n_0;
  wire mem_reg_i_7__3_n_0;
  wire mem_reg_i_80__3_n_0;
  wire mem_reg_i_81__3_n_0;
  wire mem_reg_i_82__3_n_0;
  wire mem_reg_i_83__3_n_0;
  wire mem_reg_i_84__3_n_0;
  wire mem_reg_i_85__3_n_0;
  wire mem_reg_i_86__3_n_0;
  wire mem_reg_i_87__3_n_0;
  wire mem_reg_i_88__3_n_0;
  wire mem_reg_i_89__3_n_0;
  wire mem_reg_i_8__3_n_0;
  wire mem_reg_i_90__3_n_0;
  wire mem_reg_i_91__3_n_0;
  wire mem_reg_i_92__3_n_0;
  wire mem_reg_i_93__3_n_0;
  wire mem_reg_i_94__3_n_0;
  wire mem_reg_i_95__3_n_0;
  wire mem_reg_i_96__3_n_0;
  wire mem_reg_i_97__3_n_0;
  wire mem_reg_i_9__3_n_0;
  wire p_0_in112_in;
  wire p_0_in112_in_repN_alias;
  wire p_0_in114_in;
  wire p_0_in114_in_repN_3_alias;
  wire p_0_in116_in;
  wire p_0_in116_in_repN_6_alias;
  wire [31:0]rdata;
  wire \req_bank_reg[3][0]_repN_alias ;
  wire \req_bank_reg[3][1]_repN_alias ;
  wire \request[4]0 ;
  wire \request[4]071_out ;
  wire \request[4]074_out ;
  wire \request[4]077_out ;
  wire \request[4]077_out_repN ;
  wire rst_n;
  wire NLW_mem_reg_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_DOADO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_RDADDRECC_UNCONNECTED;

  assign \banks[4].rr_reg[4]_0_sp_1  = \banks[4].rr_reg[4]_0_sn_1 ;
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h0C0F333700000000)) 
    \banks[4].rr[4][1]_i_2 
       (.I0(\request[4]071_out ),
        .I1(\banks[4].rr_reg[4] [0]),
        .I2(\request[4]077_out_repN ),
        .I3(\request[4]074_out ),
        .I4(\banks[4].rr_reg[4] [1]),
        .I5(\request[4]0 ),
        .O(\banks[4].rr_reg[4][0]_1 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT PLACEMENT_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h00AA00000BFF0000)) 
    \banks[4].rr[4][1]_i_3 
       (.I0(\banks[4].rr_reg[4] [0]),
        .I1(\request[4]074_out ),
        .I2(\request[4]077_out_repN ),
        .I3(\banks[4].rr_reg[4] [1]),
        .I4(\request[4]071_out ),
        .I5(\request[4]0 ),
        .O(\banks[4].rr_reg[4][0]_2 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT RESTRUCT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h300030003C007F00)) 
    \banks[4].rr[4][1]_i_4 
       (.I0(\request[4]077_out ),
        .I1(\banks[4].rr_reg[4] [0]),
        .I2(\banks[4].rr_reg[4] [1]),
        .I3(\request[4]074_out ),
        .I4(\request[4]0 ),
        .I5(\request[4]071_out ),
        .O(\banks[4].rr_reg[4][0]_0 ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "memory_bank/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(36),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(36)) 
    mem_reg
       (.ADDRARDADDR({1'b1,mem_reg_i_3__3_n_0,mem_reg_i_4__3_n_0,mem_reg_i_5__3_n_0,mem_reg_i_6__3_n_0,mem_reg_i_7__3_n_0,mem_reg_i_8__3_n_0,mem_reg_i_9__3_n_0,mem_reg_i_10__3_n_0,mem_reg_i_11__3_n_0,mem_reg_i_12__3_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({1'b1,mem_reg_i_3__3_n_0,mem_reg_i_4__3_n_0,mem_reg_i_5__3_n_0,mem_reg_i_6__3_n_0,mem_reg_i_7__3_n_0,mem_reg_i_8__3_n_0,mem_reg_i_9__3_n_0,mem_reg_i_10__3_n_0,mem_reg_i_11__3_n_0,mem_reg_i_12__3_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b1),
        .CASCADEOUTA(NLW_mem_reg_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DBITERR(NLW_mem_reg_DBITERR_UNCONNECTED),
        .DIADI({mem_reg_i_13__3_n_0,mem_reg_i_14__3_n_0,mem_reg_i_15__3_n_0,mem_reg_i_16__3_n_0,mem_reg_i_17__3_n_0,mem_reg_i_18__3_n_0,mem_reg_i_19__3_n_0,mem_reg_i_20__3_n_0,mem_reg_i_21__3_n_0,mem_reg_i_22__3_n_0,mem_reg_i_23__3_n_0,mem_reg_i_24__3_n_0,mem_reg_i_25__3_n_0,mem_reg_i_26__3_n_0,mem_reg_i_27__3_n_0,mem_reg_i_28__3_n_0,mem_reg_i_29__3_n_0,mem_reg_i_30__3_n_0,mem_reg_i_31__3_n_0,mem_reg_i_32__3_n_0,mem_reg_i_33__3_n_0,mem_reg_i_34__3_n_0,mem_reg_i_35__3_n_0,mem_reg_i_36__3_n_0,mem_reg_i_37__3_n_0,mem_reg_i_38__3_n_0,mem_reg_i_39__3_n_0,mem_reg_i_40__3_n_0,mem_reg_i_41__3_n_0,mem_reg_i_42__3_n_0,mem_reg_i_43__3_n_0,mem_reg_i_44__3_n_0}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0,1'b0,1'b0}),
        .DOADO(NLW_mem_reg_DOADO_UNCONNECTED[31:0]),
        .DOBDO(rdata),
        .DOPADOP(NLW_mem_reg_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(mem_reg_i_1__3_n_0),
        .ENBWREN(mem_reg_i_2__3_n_0),
        .INJECTDBITERR(NLW_mem_reg_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_SBITERR_UNCONNECTED),
        .WEA({mem_reg_i_45__3_n_0,mem_reg_i_46__3_n_0,mem_reg_i_47__3_n_0,mem_reg_i_48__3_n_0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00080000)) 
    mem_reg_i_100__2
       (.I0(p_0_in116_in),
        .I1(rst_n),
        .I2(\req_bank_reg[3][1]_repN_alias ),
        .I3(\req_bank_reg[3][0]_repN_alias ),
        .I4(\banks[4].rr[4][1]_i_3_4 [2]),
        .O(\request[4]077_out ));
  (* ORIG_CELL_NAME = "mem_reg_i_100__2" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00080000)) 
    mem_reg_i_100__2_replica
       (.I0(p_0_in116_in_repN_6_alias),
        .I1(rst_n),
        .I2(\req_bank_reg[3][1]_repN_alias ),
        .I3(\req_bank_reg[3][0]_repN_alias ),
        .I4(\banks[4].rr[4][1]_i_3_4 [2]),
        .O(\request[4]077_out_repN ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00080000)) 
    mem_reg_i_101__2
       (.I0(p_0_in114_in_repN_3_alias),
        .I1(rst_n),
        .I2(\banks[4].rr[4][1]_i_3_3 [1]),
        .I3(\banks[4].rr[4][1]_i_3_3 [0]),
        .I4(\banks[4].rr[4][1]_i_3_3 [2]),
        .O(\request[4]074_out ));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'hCACACFC0)) 
    mem_reg_i_10__3_comp
       (.I0(mem_reg_8[2]),
        .I1(mem_reg_7[2]),
        .I2(\banks[4].rr_reg[4]_0_sn_1 ),
        .I3(mem_reg_i_59__3_n_0),
        .I4(\banks[4].rr_reg[4][0]_0 ),
        .O(mem_reg_i_10__3_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'hACACAFA0)) 
    mem_reg_i_11__3_comp
       (.I0(mem_reg_7[1]),
        .I1(mem_reg_8[1]),
        .I2(\banks[4].rr_reg[4]_0_sn_1 ),
        .I3(mem_reg_i_60__3_n_0),
        .I4(\banks[4].rr_reg[4][0]_0 ),
        .O(mem_reg_i_11__3_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'hCACACFC0)) 
    mem_reg_i_12__3_comp
       (.I0(mem_reg_8[0]),
        .I1(mem_reg_7[0]),
        .I2(\banks[4].rr_reg[4]_0_sn_1 ),
        .I3(mem_reg_i_61__3_n_0),
        .I4(\banks[4].rr_reg[4][0]_0 ),
        .O(mem_reg_i_12__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_13__3
       (.I0(mem_reg_i_62__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[31]),
        .O(mem_reg_i_13__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_14__3
       (.I0(mem_reg_i_63__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[30]),
        .O(mem_reg_i_14__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_15__3
       (.I0(mem_reg_i_64__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[29]),
        .O(mem_reg_i_15__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_16__3
       (.I0(mem_reg_i_65__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[28]),
        .O(mem_reg_i_16__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_17__3
       (.I0(mem_reg_i_66__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[27]),
        .O(mem_reg_i_17__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_18__3
       (.I0(mem_reg_i_67__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[26]),
        .O(mem_reg_i_18__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_19__3
       (.I0(mem_reg_i_68__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[25]),
        .O(mem_reg_i_19__3_n_0));
  LUT5 #(
    .INIT(32'h0ACC0A00)) 
    mem_reg_i_1__3
       (.I0(mem_reg_11[3]),
        .I1(mem_reg_i_49__3_n_0),
        .I2(mem_reg_12[3]),
        .I3(\banks[4].rr_reg[4]_0_sn_1 ),
        .I4(mem_reg_i_51__3_n_0),
        .O(mem_reg_i_1__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_20__3
       (.I0(mem_reg_i_69__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[24]),
        .O(mem_reg_i_20__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_21__3
       (.I0(mem_reg_i_70__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[23]),
        .O(mem_reg_i_21__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_22__3
       (.I0(mem_reg_i_71__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[22]),
        .O(mem_reg_i_22__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_23__3
       (.I0(mem_reg_i_72__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[21]),
        .O(mem_reg_i_23__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_24__3
       (.I0(mem_reg_i_73__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[20]),
        .O(mem_reg_i_24__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_25__3
       (.I0(mem_reg_i_74__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[19]),
        .O(mem_reg_i_25__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_26__3
       (.I0(mem_reg_i_75__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[18]),
        .O(mem_reg_i_26__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_27__3
       (.I0(mem_reg_i_76__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[17]),
        .O(mem_reg_i_27__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_28__3
       (.I0(mem_reg_i_77__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[16]),
        .O(mem_reg_i_28__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_29__3
       (.I0(mem_reg_i_78__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[15]),
        .O(mem_reg_i_29__3_n_0));
  LUT5 #(
    .INIT(32'h050005CC)) 
    mem_reg_i_2__3
       (.I0(mem_reg_12[3]),
        .I1(mem_reg_i_51__3_n_0),
        .I2(mem_reg_11[3]),
        .I3(\banks[4].rr_reg[4]_0_sn_1 ),
        .I4(mem_reg_i_49__3_n_0),
        .O(mem_reg_i_2__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_30__3
       (.I0(mem_reg_i_79__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[14]),
        .O(mem_reg_i_30__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_31__3
       (.I0(mem_reg_i_80__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[13]),
        .O(mem_reg_i_31__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_32__3
       (.I0(mem_reg_i_81__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[12]),
        .O(mem_reg_i_32__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_33__3
       (.I0(mem_reg_i_82__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[11]),
        .O(mem_reg_i_33__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_34__3
       (.I0(mem_reg_i_83__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[10]),
        .O(mem_reg_i_34__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_35__3
       (.I0(mem_reg_i_84__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[9]),
        .O(mem_reg_i_35__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_36__3
       (.I0(mem_reg_i_85__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[8]),
        .O(mem_reg_i_36__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_37__3
       (.I0(mem_reg_i_86__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[7]),
        .O(mem_reg_i_37__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_38__3
       (.I0(mem_reg_i_87__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[6]),
        .O(mem_reg_i_38__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_39__3
       (.I0(mem_reg_i_88__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[5]),
        .O(mem_reg_i_39__3_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'hACACAFA0)) 
    mem_reg_i_3__3_comp
       (.I0(mem_reg_7[9]),
        .I1(mem_reg_8[9]),
        .I2(\banks[4].rr_reg[4]_0_sn_1 ),
        .I3(mem_reg_i_52__3_n_0),
        .I4(\banks[4].rr_reg[4][0]_0 ),
        .O(mem_reg_i_3__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_40__3
       (.I0(mem_reg_i_89__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[4]),
        .O(mem_reg_i_40__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_41__3
       (.I0(mem_reg_i_90__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[3]),
        .O(mem_reg_i_41__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_42__3
       (.I0(mem_reg_i_91__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[2]),
        .O(mem_reg_i_42__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_43__3
       (.I0(mem_reg_i_92__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[1]),
        .O(mem_reg_i_43__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_44__3
       (.I0(mem_reg_i_93__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_3[0]),
        .O(mem_reg_i_44__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_45__3
       (.I0(mem_reg_i_94__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(Q[3]),
        .O(mem_reg_i_45__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_46__3
       (.I0(mem_reg_i_95__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(Q[2]),
        .O(mem_reg_i_46__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_47__3
       (.I0(mem_reg_i_96__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(Q[1]),
        .O(mem_reg_i_47__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_48__3
       (.I0(mem_reg_i_97__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(Q[0]),
        .O(mem_reg_i_48__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_49__3
       (.I0(mem_reg_11[2]),
        .I1(mem_reg_11[0]),
        .I2(mem_reg_11[1]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_49__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_4__3
       (.I0(mem_reg_i_53__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_7[8]),
        .O(mem_reg_i_4__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h88880000CCEF0000)) 
    mem_reg_i_50__3
       (.I0(\banks[4].rr_reg[4] [0]),
        .I1(\banks[4].rr_reg[4] [1]),
        .I2(\request[4]0 ),
        .I3(\request[4]071_out ),
        .I4(\request[4]077_out_repN ),
        .I5(\request[4]074_out ),
        .O(\banks[4].rr_reg[4]_0_sn_1 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h550F550F55335500)) 
    mem_reg_i_51__3
       (.I0(mem_reg_12[2]),
        .I1(mem_reg_12[0]),
        .I2(mem_reg_12[1]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_51__3_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT4 #(
    .INIT(16'hACA0)) 
    mem_reg_i_52__3_comp
       (.I0(mem_reg_10[9]),
        .I1(mem_reg_9[9]),
        .I2(\banks[4].rr_reg[4][0]_2 ),
        .I3(\banks[4].rr_reg[4][0]_1 ),
        .O(mem_reg_i_52__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_53__3
       (.I0(mem_reg_8[8]),
        .I1(mem_reg_9[8]),
        .I2(mem_reg_10[8]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_53__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_54__3
       (.I0(mem_reg_8[7]),
        .I1(mem_reg_9[7]),
        .I2(mem_reg_10[7]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_54__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_55__3
       (.I0(mem_reg_8[6]),
        .I1(mem_reg_9[6]),
        .I2(mem_reg_10[6]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_55__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_56__3
       (.I0(mem_reg_8[5]),
        .I1(mem_reg_9[5]),
        .I2(mem_reg_10[5]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_56__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_57__3
       (.I0(mem_reg_8[4]),
        .I1(mem_reg_9[4]),
        .I2(mem_reg_10[4]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_57__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_58__3
       (.I0(mem_reg_8[3]),
        .I1(mem_reg_9[3]),
        .I2(mem_reg_10[3]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_58__3_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT4 #(
    .INIT(16'hAAC0)) 
    mem_reg_i_59__3_comp
       (.I0(mem_reg_10[2]),
        .I1(mem_reg_9[2]),
        .I2(\banks[4].rr_reg[4][0]_1 ),
        .I3(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_59__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_5__3
       (.I0(mem_reg_i_54__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_7[7]),
        .O(mem_reg_i_5__3_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT4 #(
    .INIT(16'hAAC0)) 
    mem_reg_i_60__3_comp
       (.I0(mem_reg_10[1]),
        .I1(mem_reg_9[1]),
        .I2(\banks[4].rr_reg[4][0]_1 ),
        .I3(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_60__3_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT4 #(
    .INIT(16'hAAC0)) 
    mem_reg_i_61__3_comp
       (.I0(mem_reg_10[0]),
        .I1(mem_reg_9[0]),
        .I2(\banks[4].rr_reg[4][0]_1 ),
        .I3(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_61__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_62__3
       (.I0(mem_reg_4[31]),
        .I1(mem_reg_5[31]),
        .I2(mem_reg_6[31]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_62__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_63__3
       (.I0(mem_reg_4[30]),
        .I1(mem_reg_5[30]),
        .I2(mem_reg_6[30]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_63__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_64__3
       (.I0(mem_reg_4[29]),
        .I1(mem_reg_5[29]),
        .I2(mem_reg_6[29]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_64__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_65__3
       (.I0(mem_reg_4[28]),
        .I1(mem_reg_5[28]),
        .I2(mem_reg_6[28]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_65__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_66__3
       (.I0(mem_reg_4[27]),
        .I1(mem_reg_5[27]),
        .I2(mem_reg_6[27]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_66__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_67__3
       (.I0(mem_reg_4[26]),
        .I1(mem_reg_5[26]),
        .I2(mem_reg_6[26]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_67__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_68__3
       (.I0(mem_reg_4[25]),
        .I1(mem_reg_5[25]),
        .I2(mem_reg_6[25]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_68__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_69__3
       (.I0(mem_reg_4[24]),
        .I1(mem_reg_5[24]),
        .I2(mem_reg_6[24]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_69__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_6__3
       (.I0(mem_reg_i_55__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_7[6]),
        .O(mem_reg_i_6__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_70__3
       (.I0(mem_reg_4[23]),
        .I1(mem_reg_5[23]),
        .I2(mem_reg_6[23]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_70__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_71__3
       (.I0(mem_reg_4[22]),
        .I1(mem_reg_5[22]),
        .I2(mem_reg_6[22]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_71__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_72__3
       (.I0(mem_reg_4[21]),
        .I1(mem_reg_5[21]),
        .I2(mem_reg_6[21]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_72__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_73__3
       (.I0(mem_reg_4[20]),
        .I1(mem_reg_5[20]),
        .I2(mem_reg_6[20]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_73__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_74__3
       (.I0(mem_reg_4[19]),
        .I1(mem_reg_5[19]),
        .I2(mem_reg_6[19]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_74__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_75__3
       (.I0(mem_reg_4[18]),
        .I1(mem_reg_5[18]),
        .I2(mem_reg_6[18]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_75__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_76__3
       (.I0(mem_reg_4[17]),
        .I1(mem_reg_5[17]),
        .I2(mem_reg_6[17]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_76__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_77__3
       (.I0(mem_reg_4[16]),
        .I1(mem_reg_5[16]),
        .I2(mem_reg_6[16]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_77__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_78__3
       (.I0(mem_reg_4[15]),
        .I1(mem_reg_5[15]),
        .I2(mem_reg_6[15]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_78__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_79__3
       (.I0(mem_reg_4[14]),
        .I1(mem_reg_5[14]),
        .I2(mem_reg_6[14]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_79__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_7__3
       (.I0(mem_reg_i_56__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_7[5]),
        .O(mem_reg_i_7__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_80__3
       (.I0(mem_reg_4[13]),
        .I1(mem_reg_5[13]),
        .I2(mem_reg_6[13]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_80__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_81__3
       (.I0(mem_reg_4[12]),
        .I1(mem_reg_5[12]),
        .I2(mem_reg_6[12]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_81__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_82__3
       (.I0(mem_reg_4[11]),
        .I1(mem_reg_5[11]),
        .I2(mem_reg_6[11]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_82__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_83__3
       (.I0(mem_reg_4[10]),
        .I1(mem_reg_5[10]),
        .I2(mem_reg_6[10]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_83__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_84__3
       (.I0(mem_reg_4[9]),
        .I1(mem_reg_5[9]),
        .I2(mem_reg_6[9]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_84__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_85__3
       (.I0(mem_reg_4[8]),
        .I1(mem_reg_5[8]),
        .I2(mem_reg_6[8]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_85__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_86__3
       (.I0(mem_reg_4[7]),
        .I1(mem_reg_5[7]),
        .I2(mem_reg_6[7]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_86__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_87__3
       (.I0(mem_reg_4[6]),
        .I1(mem_reg_5[6]),
        .I2(mem_reg_6[6]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_87__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_88__3
       (.I0(mem_reg_4[5]),
        .I1(mem_reg_5[5]),
        .I2(mem_reg_6[5]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_88__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_89__3
       (.I0(mem_reg_4[4]),
        .I1(mem_reg_5[4]),
        .I2(mem_reg_6[4]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_89__3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_8__3
       (.I0(mem_reg_i_57__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_7[4]),
        .O(mem_reg_i_8__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_90__3
       (.I0(mem_reg_4[3]),
        .I1(mem_reg_5[3]),
        .I2(mem_reg_6[3]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_90__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_91__3
       (.I0(mem_reg_4[2]),
        .I1(mem_reg_5[2]),
        .I2(mem_reg_6[2]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_91__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_92__3
       (.I0(mem_reg_4[1]),
        .I1(mem_reg_5[1]),
        .I2(mem_reg_6[1]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_92__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_93__3
       (.I0(mem_reg_4[0]),
        .I1(mem_reg_5[0]),
        .I2(mem_reg_6[0]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_93__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_94__3
       (.I0(mem_reg_0[3]),
        .I1(mem_reg_1[3]),
        .I2(mem_reg_2[3]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_94__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_95__3
       (.I0(mem_reg_0[2]),
        .I1(mem_reg_1[2]),
        .I2(mem_reg_2[2]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_95__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_96__3
       (.I0(mem_reg_0[1]),
        .I1(mem_reg_1[1]),
        .I2(mem_reg_2[1]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_96__3_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_97__3
       (.I0(mem_reg_0[0]),
        .I1(mem_reg_1[0]),
        .I2(mem_reg_2[0]),
        .I3(\banks[4].rr_reg[4][0]_0 ),
        .I4(\banks[4].rr_reg[4][0]_1 ),
        .I5(\banks[4].rr_reg[4][0]_2 ),
        .O(mem_reg_i_97__3_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h00080000)) 
    mem_reg_i_98__3
       (.I0(\banks[4].rr[4][1]_i_3_0 ),
        .I1(rst_n),
        .I2(\banks[4].rr[4][1]_i_3_1 [1]),
        .I3(\banks[4].rr[4][1]_i_3_1 [0]),
        .I4(\banks[4].rr[4][1]_i_3_1 [2]),
        .O(\request[4]0 ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00080000)) 
    mem_reg_i_99__3
       (.I0(p_0_in112_in_repN_alias),
        .I1(rst_n),
        .I2(\banks[4].rr[4][1]_i_3_2 [1]),
        .I3(\banks[4].rr[4][1]_i_3_2 [0]),
        .I4(\banks[4].rr[4][1]_i_3_2 [2]),
        .O(\request[4]071_out ));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_9__3
       (.I0(mem_reg_i_58__3_n_0),
        .I1(\banks[4].rr_reg[4]_0_sn_1 ),
        .I2(mem_reg_7[3]),
        .O(mem_reg_i_9__3_n_0));
endmodule

(* ORIG_REF_NAME = "memory_bank" *) 
module memory_bank_4
   (\banks[5].rr_reg[5]_0_sp_1 ,
    \banks[5].rr_reg[5][0]_0 ,
    \banks[5].rr_reg[5][0]_1 ,
    \banks[5].rr_reg[5][0]_2 ,
    rdata,
    Q,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    mem_reg_5,
    mem_reg_6,
    mem_reg_7,
    mem_reg_8,
    mem_reg_9,
    mem_reg_10,
    mem_reg_11,
    mem_reg_12,
    \banks[5].rr_reg[5] ,
    \banks[5].rr[5][1]_i_3_0 ,
    rst_n,
    \banks[5].rr[5][1]_i_3_1 ,
    p_0_in112_in,
    \banks[5].rr[5][1]_i_3_2 ,
    p_0_in114_in,
    \banks[5].rr[5][1]_i_3_3 ,
    p_0_in116_in,
    \banks[5].rr[5][1]_i_3_4 ,
    clk,
    p_0_in114_in_repN_1_alias,
    p_0_in116_in_repN_3_alias,
    p_0_in116_in_repN_5_alias,
    \req_bank_reg[3][0]_repN_1_alias ,
    \req_bank_reg[3][1]_repN_2_alias );
  output \banks[5].rr_reg[5]_0_sp_1 ;
  output \banks[5].rr_reg[5][0]_0 ;
  output \banks[5].rr_reg[5][0]_1 ;
  output \banks[5].rr_reg[5][0]_2 ;
  output [31:0]rdata;
  input [3:0]Q;
  input [3:0]mem_reg_0;
  input [3:0]mem_reg_1;
  input [3:0]mem_reg_2;
  input [31:0]mem_reg_3;
  input [31:0]mem_reg_4;
  input [31:0]mem_reg_5;
  input [31:0]mem_reg_6;
  input [9:0]mem_reg_7;
  input [9:0]mem_reg_8;
  input [9:0]mem_reg_9;
  input [9:0]mem_reg_10;
  input [3:0]mem_reg_11;
  input [3:0]mem_reg_12;
  input [1:0]\banks[5].rr_reg[5] ;
  input \banks[5].rr[5][1]_i_3_0 ;
  input rst_n;
  input [2:0]\banks[5].rr[5][1]_i_3_1 ;
  input p_0_in112_in;
  input [2:0]\banks[5].rr[5][1]_i_3_2 ;
  input p_0_in114_in;
  input [2:0]\banks[5].rr[5][1]_i_3_3 ;
  input p_0_in116_in;
  input [2:0]\banks[5].rr[5][1]_i_3_4 ;
  input clk;
  input p_0_in114_in_repN_1_alias;
  input p_0_in116_in_repN_3_alias;
  input p_0_in116_in_repN_5_alias;
  input \req_bank_reg[3][0]_repN_1_alias ;
  input \req_bank_reg[3][1]_repN_2_alias ;

  wire [3:0]Q;
  wire \banks[5].rr[5][1]_i_3_0 ;
  wire [2:0]\banks[5].rr[5][1]_i_3_1 ;
  wire [2:0]\banks[5].rr[5][1]_i_3_2 ;
  wire [2:0]\banks[5].rr[5][1]_i_3_3 ;
  wire [2:0]\banks[5].rr[5][1]_i_3_4 ;
  wire [1:0]\banks[5].rr_reg[5] ;
  wire \banks[5].rr_reg[5][0]_0 ;
  wire \banks[5].rr_reg[5][0]_1 ;
  wire \banks[5].rr_reg[5][0]_2 ;
  wire \banks[5].rr_reg[5]_0_sn_1 ;
  wire clk;
  wire [3:0]mem_reg_0;
  wire [3:0]mem_reg_1;
  wire [9:0]mem_reg_10;
  wire [3:0]mem_reg_11;
  wire [3:0]mem_reg_12;
  wire [3:0]mem_reg_2;
  wire [31:0]mem_reg_3;
  wire [31:0]mem_reg_4;
  wire [31:0]mem_reg_5;
  wire [31:0]mem_reg_6;
  wire [9:0]mem_reg_7;
  wire [9:0]mem_reg_8;
  wire [9:0]mem_reg_9;
  wire mem_reg_i_10__2_n_0;
  wire mem_reg_i_11__2_n_0;
  wire mem_reg_i_12__2_n_0;
  wire mem_reg_i_13__2_n_0;
  wire mem_reg_i_14__2_n_0;
  wire mem_reg_i_15__2_n_0;
  wire mem_reg_i_16__2_n_0;
  wire mem_reg_i_17__2_n_0;
  wire mem_reg_i_18__2_n_0;
  wire mem_reg_i_19__2_n_0;
  wire mem_reg_i_1__4_n_0;
  wire mem_reg_i_20__2_n_0;
  wire mem_reg_i_21__2_n_0;
  wire mem_reg_i_22__2_n_0;
  wire mem_reg_i_23__2_n_0;
  wire mem_reg_i_24__2_n_0;
  wire mem_reg_i_25__2_n_0;
  wire mem_reg_i_26__2_n_0;
  wire mem_reg_i_27__2_n_0;
  wire mem_reg_i_28__2_n_0;
  wire mem_reg_i_29__2_n_0;
  wire mem_reg_i_2__4_n_0;
  wire mem_reg_i_30__2_n_0;
  wire mem_reg_i_31__2_n_0;
  wire mem_reg_i_32__2_n_0;
  wire mem_reg_i_33__2_n_0;
  wire mem_reg_i_34__2_n_0;
  wire mem_reg_i_35__2_n_0;
  wire mem_reg_i_36__2_n_0;
  wire mem_reg_i_37__2_n_0;
  wire mem_reg_i_38__2_n_0;
  wire mem_reg_i_39__2_n_0;
  wire mem_reg_i_3__2_n_0;
  wire mem_reg_i_40__2_n_0;
  wire mem_reg_i_41__2_n_0;
  wire mem_reg_i_42__2_n_0;
  wire mem_reg_i_43__2_n_0;
  wire mem_reg_i_44__2_n_0;
  wire mem_reg_i_45__2_n_0;
  wire mem_reg_i_46__2_n_0;
  wire mem_reg_i_47__2_n_0;
  wire mem_reg_i_48__2_n_0;
  wire mem_reg_i_49__2_n_0;
  wire mem_reg_i_4__2_n_0;
  wire mem_reg_i_51__2_n_0;
  wire mem_reg_i_52__2_n_0;
  wire mem_reg_i_53__2_n_0;
  wire mem_reg_i_54__2_n_0;
  wire mem_reg_i_55__2_n_0;
  wire mem_reg_i_56__2_n_0;
  wire mem_reg_i_57__2_n_0;
  wire mem_reg_i_58__2_n_0;
  wire mem_reg_i_59__2_n_0;
  wire mem_reg_i_5__2_n_0;
  wire mem_reg_i_60__2_n_0;
  wire mem_reg_i_61__2_n_0;
  wire mem_reg_i_62__2_n_0;
  wire mem_reg_i_63__2_n_0;
  wire mem_reg_i_64__2_n_0;
  wire mem_reg_i_65__2_n_0;
  wire mem_reg_i_66__2_n_0;
  wire mem_reg_i_67__2_n_0;
  wire mem_reg_i_68__2_n_0;
  wire mem_reg_i_69__2_n_0;
  wire mem_reg_i_6__2_n_0;
  wire mem_reg_i_70__2_n_0;
  wire mem_reg_i_71__2_n_0;
  wire mem_reg_i_72__2_n_0;
  wire mem_reg_i_73__2_n_0;
  wire mem_reg_i_74__2_n_0;
  wire mem_reg_i_75__2_n_0;
  wire mem_reg_i_76__2_n_0;
  wire mem_reg_i_77__2_n_0;
  wire mem_reg_i_78__2_n_0;
  wire mem_reg_i_79__2_n_0;
  wire mem_reg_i_7__2_n_0;
  wire mem_reg_i_80__2_n_0;
  wire mem_reg_i_81__2_n_0;
  wire mem_reg_i_82__2_n_0;
  wire mem_reg_i_83__2_n_0;
  wire mem_reg_i_84__2_n_0;
  wire mem_reg_i_85__2_n_0;
  wire mem_reg_i_86__2_n_0;
  wire mem_reg_i_87__2_n_0;
  wire mem_reg_i_88__2_n_0;
  wire mem_reg_i_89__2_n_0;
  wire mem_reg_i_8__2_n_0;
  wire mem_reg_i_90__2_n_0;
  wire mem_reg_i_91__2_n_0;
  wire mem_reg_i_92__2_n_0;
  wire mem_reg_i_93__2_n_0;
  wire mem_reg_i_94__2_n_0;
  wire mem_reg_i_95__2_n_0;
  wire mem_reg_i_96__2_n_0;
  wire mem_reg_i_97__2_n_0;
  wire mem_reg_i_9__2_n_0;
  wire p_0_in112_in;
  wire p_0_in114_in;
  wire p_0_in114_in_repN_1_alias;
  wire p_0_in116_in;
  wire p_0_in116_in_repN_3_alias;
  wire p_0_in116_in_repN_5_alias;
  wire [31:0]rdata;
  wire \req_bank_reg[3][0]_repN_1_alias ;
  wire \req_bank_reg[3][1]_repN_2_alias ;
  wire \request[5]0 ;
  wire \request[5]060_out ;
  wire \request[5]063_out ;
  wire \request[5]066_out ;
  wire rst_n;
  wire NLW_mem_reg_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_DOADO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_RDADDRECC_UNCONNECTED;

  assign \banks[5].rr_reg[5]_0_sp_1  = \banks[5].rr_reg[5]_0_sn_1 ;
  LUT6 #(
    .INIT(64'h0C0F333700000000)) 
    \banks[5].rr[5][1]_i_2 
       (.I0(\request[5]060_out ),
        .I1(\banks[5].rr_reg[5] [0]),
        .I2(\request[5]066_out ),
        .I3(\request[5]063_out ),
        .I4(\banks[5].rr_reg[5] [1]),
        .I5(\request[5]0 ),
        .O(\banks[5].rr_reg[5][0]_1 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT PLACEMENT_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h00AA00000BFF0000)) 
    \banks[5].rr[5][1]_i_3 
       (.I0(\banks[5].rr_reg[5] [0]),
        .I1(\request[5]063_out ),
        .I2(\request[5]066_out ),
        .I3(\banks[5].rr_reg[5] [1]),
        .I4(\request[5]060_out ),
        .I5(\request[5]0 ),
        .O(\banks[5].rr_reg[5][0]_2 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h300030003C007F00)) 
    \banks[5].rr[5][1]_i_4 
       (.I0(\request[5]066_out ),
        .I1(\banks[5].rr_reg[5] [0]),
        .I2(\banks[5].rr_reg[5] [1]),
        .I3(\request[5]063_out ),
        .I4(\request[5]0 ),
        .I5(\request[5]060_out ),
        .O(\banks[5].rr_reg[5][0]_0 ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "memory_bank/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(36),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(36)) 
    mem_reg
       (.ADDRARDADDR({1'b1,mem_reg_i_3__2_n_0,mem_reg_i_4__2_n_0,mem_reg_i_5__2_n_0,mem_reg_i_6__2_n_0,mem_reg_i_7__2_n_0,mem_reg_i_8__2_n_0,mem_reg_i_9__2_n_0,mem_reg_i_10__2_n_0,mem_reg_i_11__2_n_0,mem_reg_i_12__2_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({1'b1,mem_reg_i_3__2_n_0,mem_reg_i_4__2_n_0,mem_reg_i_5__2_n_0,mem_reg_i_6__2_n_0,mem_reg_i_7__2_n_0,mem_reg_i_8__2_n_0,mem_reg_i_9__2_n_0,mem_reg_i_10__2_n_0,mem_reg_i_11__2_n_0,mem_reg_i_12__2_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b1),
        .CASCADEOUTA(NLW_mem_reg_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DBITERR(NLW_mem_reg_DBITERR_UNCONNECTED),
        .DIADI({mem_reg_i_13__2_n_0,mem_reg_i_14__2_n_0,mem_reg_i_15__2_n_0,mem_reg_i_16__2_n_0,mem_reg_i_17__2_n_0,mem_reg_i_18__2_n_0,mem_reg_i_19__2_n_0,mem_reg_i_20__2_n_0,mem_reg_i_21__2_n_0,mem_reg_i_22__2_n_0,mem_reg_i_23__2_n_0,mem_reg_i_24__2_n_0,mem_reg_i_25__2_n_0,mem_reg_i_26__2_n_0,mem_reg_i_27__2_n_0,mem_reg_i_28__2_n_0,mem_reg_i_29__2_n_0,mem_reg_i_30__2_n_0,mem_reg_i_31__2_n_0,mem_reg_i_32__2_n_0,mem_reg_i_33__2_n_0,mem_reg_i_34__2_n_0,mem_reg_i_35__2_n_0,mem_reg_i_36__2_n_0,mem_reg_i_37__2_n_0,mem_reg_i_38__2_n_0,mem_reg_i_39__2_n_0,mem_reg_i_40__2_n_0,mem_reg_i_41__2_n_0,mem_reg_i_42__2_n_0,mem_reg_i_43__2_n_0,mem_reg_i_44__2_n_0}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0,1'b0,1'b0}),
        .DOADO(NLW_mem_reg_DOADO_UNCONNECTED[31:0]),
        .DOBDO(rdata),
        .DOPADOP(NLW_mem_reg_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(mem_reg_i_1__4_n_0),
        .ENBWREN(mem_reg_i_2__4_n_0),
        .INJECTDBITERR(NLW_mem_reg_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_SBITERR_UNCONNECTED),
        .WEA({mem_reg_i_45__2_n_0,mem_reg_i_46__2_n_0,mem_reg_i_47__2_n_0,mem_reg_i_48__2_n_0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h08000000)) 
    mem_reg_i_100__1
       (.I0(p_0_in116_in_repN_5_alias),
        .I1(rst_n),
        .I2(\req_bank_reg[3][1]_repN_2_alias ),
        .I3(\req_bank_reg[3][0]_repN_1_alias ),
        .I4(\banks[5].rr[5][1]_i_3_4 [2]),
        .O(\request[5]066_out ));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h08000000)) 
    mem_reg_i_101__1
       (.I0(p_0_in114_in_repN_1_alias),
        .I1(rst_n),
        .I2(\banks[5].rr[5][1]_i_3_3 [1]),
        .I3(\banks[5].rr[5][1]_i_3_3 [0]),
        .I4(\banks[5].rr[5][1]_i_3_3 [2]),
        .O(\request[5]063_out ));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_10__2
       (.I0(mem_reg_i_59__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_7[2]),
        .O(mem_reg_i_10__2_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT6 #(
    .INIT(64'hBBBB8888BBB88888)) 
    mem_reg_i_11__2_comp
       (.I0(mem_reg_7[1]),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(\banks[5].rr_reg[5][0]_2 ),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(mem_reg_i_60__2_n_0),
        .I5(\banks[5].rr_reg[5][0]_1 ),
        .O(mem_reg_i_11__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_12__2
       (.I0(mem_reg_i_61__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_7[0]),
        .O(mem_reg_i_12__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_13__2
       (.I0(mem_reg_i_62__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[31]),
        .O(mem_reg_i_13__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_14__2
       (.I0(mem_reg_i_63__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[30]),
        .O(mem_reg_i_14__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_15__2
       (.I0(mem_reg_i_64__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[29]),
        .O(mem_reg_i_15__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_16__2
       (.I0(mem_reg_i_65__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[28]),
        .O(mem_reg_i_16__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_17__2
       (.I0(mem_reg_i_66__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[27]),
        .O(mem_reg_i_17__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_18__2
       (.I0(mem_reg_i_67__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[26]),
        .O(mem_reg_i_18__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_19__2
       (.I0(mem_reg_i_68__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[25]),
        .O(mem_reg_i_19__2_n_0));
  LUT5 #(
    .INIT(32'h0ACC0A00)) 
    mem_reg_i_1__4
       (.I0(mem_reg_11[3]),
        .I1(mem_reg_i_49__2_n_0),
        .I2(mem_reg_12[3]),
        .I3(\banks[5].rr_reg[5]_0_sn_1 ),
        .I4(mem_reg_i_51__2_n_0),
        .O(mem_reg_i_1__4_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_20__2
       (.I0(mem_reg_i_69__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[24]),
        .O(mem_reg_i_20__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_21__2
       (.I0(mem_reg_i_70__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[23]),
        .O(mem_reg_i_21__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_22__2
       (.I0(mem_reg_i_71__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[22]),
        .O(mem_reg_i_22__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_23__2
       (.I0(mem_reg_i_72__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[21]),
        .O(mem_reg_i_23__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_24__2
       (.I0(mem_reg_i_73__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[20]),
        .O(mem_reg_i_24__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_25__2
       (.I0(mem_reg_i_74__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[19]),
        .O(mem_reg_i_25__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_26__2
       (.I0(mem_reg_i_75__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[18]),
        .O(mem_reg_i_26__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_27__2
       (.I0(mem_reg_i_76__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[17]),
        .O(mem_reg_i_27__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_28__2
       (.I0(mem_reg_i_77__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[16]),
        .O(mem_reg_i_28__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_29__2
       (.I0(mem_reg_i_78__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[15]),
        .O(mem_reg_i_29__2_n_0));
  LUT5 #(
    .INIT(32'h050005CC)) 
    mem_reg_i_2__4
       (.I0(mem_reg_12[3]),
        .I1(mem_reg_i_51__2_n_0),
        .I2(mem_reg_11[3]),
        .I3(\banks[5].rr_reg[5]_0_sn_1 ),
        .I4(mem_reg_i_49__2_n_0),
        .O(mem_reg_i_2__4_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_30__2
       (.I0(mem_reg_i_79__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[14]),
        .O(mem_reg_i_30__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_31__2
       (.I0(mem_reg_i_80__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[13]),
        .O(mem_reg_i_31__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_32__2
       (.I0(mem_reg_i_81__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[12]),
        .O(mem_reg_i_32__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_33__2
       (.I0(mem_reg_i_82__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[11]),
        .O(mem_reg_i_33__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_34__2
       (.I0(mem_reg_i_83__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[10]),
        .O(mem_reg_i_34__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_35__2
       (.I0(mem_reg_i_84__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[9]),
        .O(mem_reg_i_35__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_36__2
       (.I0(mem_reg_i_85__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[8]),
        .O(mem_reg_i_36__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_37__2
       (.I0(mem_reg_i_86__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[7]),
        .O(mem_reg_i_37__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_38__2
       (.I0(mem_reg_i_87__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[6]),
        .O(mem_reg_i_38__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_39__2
       (.I0(mem_reg_i_88__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[5]),
        .O(mem_reg_i_39__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_3__2
       (.I0(mem_reg_i_52__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_7[9]),
        .O(mem_reg_i_3__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_40__2
       (.I0(mem_reg_i_89__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[4]),
        .O(mem_reg_i_40__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_41__2
       (.I0(mem_reg_i_90__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[3]),
        .O(mem_reg_i_41__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_42__2
       (.I0(mem_reg_i_91__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[2]),
        .O(mem_reg_i_42__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_43__2
       (.I0(mem_reg_i_92__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[1]),
        .O(mem_reg_i_43__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_44__2
       (.I0(mem_reg_i_93__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_3[0]),
        .O(mem_reg_i_44__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_45__2
       (.I0(mem_reg_i_94__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(Q[3]),
        .O(mem_reg_i_45__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_46__2
       (.I0(mem_reg_i_95__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(Q[2]),
        .O(mem_reg_i_46__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_47__2
       (.I0(mem_reg_i_96__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(Q[1]),
        .O(mem_reg_i_47__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_48__2
       (.I0(mem_reg_i_97__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(Q[0]),
        .O(mem_reg_i_48__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_49__2
       (.I0(mem_reg_11[2]),
        .I1(mem_reg_11[0]),
        .I2(mem_reg_11[1]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_49__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_4__2
       (.I0(mem_reg_i_53__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_7[8]),
        .O(mem_reg_i_4__2_n_0));
  LUT6 #(
    .INIT(64'h88880000CCEF0000)) 
    mem_reg_i_50__2
       (.I0(\banks[5].rr_reg[5] [0]),
        .I1(\banks[5].rr_reg[5] [1]),
        .I2(\request[5]0 ),
        .I3(\request[5]060_out ),
        .I4(\request[5]066_out ),
        .I5(\request[5]063_out ),
        .O(\banks[5].rr_reg[5]_0_sn_1 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h550F550F55335500)) 
    mem_reg_i_51__2
       (.I0(mem_reg_12[2]),
        .I1(mem_reg_12[0]),
        .I2(mem_reg_12[1]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_51__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_52__2
       (.I0(mem_reg_8[9]),
        .I1(mem_reg_9[9]),
        .I2(mem_reg_10[9]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_52__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_53__2
       (.I0(mem_reg_8[8]),
        .I1(mem_reg_9[8]),
        .I2(mem_reg_10[8]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_53__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_54__2
       (.I0(mem_reg_8[7]),
        .I1(mem_reg_9[7]),
        .I2(mem_reg_10[7]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_54__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_55__2
       (.I0(mem_reg_8[6]),
        .I1(mem_reg_9[6]),
        .I2(mem_reg_10[6]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_55__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_56__2
       (.I0(mem_reg_8[5]),
        .I1(mem_reg_9[5]),
        .I2(mem_reg_10[5]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_56__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_57__2
       (.I0(mem_reg_8[4]),
        .I1(mem_reg_9[4]),
        .I2(mem_reg_10[4]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_57__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_58__2
       (.I0(mem_reg_8[3]),
        .I1(mem_reg_9[3]),
        .I2(mem_reg_10[3]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_58__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_59__2
       (.I0(mem_reg_8[2]),
        .I1(mem_reg_9[2]),
        .I2(mem_reg_10[2]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_59__2_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_5__2
       (.I0(mem_reg_i_54__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_7[7]),
        .O(mem_reg_i_5__2_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'hCCCCAAF0)) 
    mem_reg_i_60__2_comp
       (.I0(mem_reg_10[1]),
        .I1(mem_reg_8[1]),
        .I2(mem_reg_9[1]),
        .I3(\banks[5].rr_reg[5][0]_2 ),
        .I4(\banks[5].rr_reg[5][0]_0 ),
        .O(mem_reg_i_60__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_61__2
       (.I0(mem_reg_8[0]),
        .I1(mem_reg_9[0]),
        .I2(mem_reg_10[0]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_61__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_62__2
       (.I0(mem_reg_4[31]),
        .I1(mem_reg_5[31]),
        .I2(mem_reg_6[31]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_62__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_63__2
       (.I0(mem_reg_4[30]),
        .I1(mem_reg_5[30]),
        .I2(mem_reg_6[30]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_63__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_64__2
       (.I0(mem_reg_4[29]),
        .I1(mem_reg_5[29]),
        .I2(mem_reg_6[29]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_64__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_65__2
       (.I0(mem_reg_4[28]),
        .I1(mem_reg_5[28]),
        .I2(mem_reg_6[28]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_65__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_66__2
       (.I0(mem_reg_4[27]),
        .I1(mem_reg_5[27]),
        .I2(mem_reg_6[27]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_66__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_67__2
       (.I0(mem_reg_4[26]),
        .I1(mem_reg_5[26]),
        .I2(mem_reg_6[26]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_67__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_68__2
       (.I0(mem_reg_4[25]),
        .I1(mem_reg_5[25]),
        .I2(mem_reg_6[25]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_68__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_69__2
       (.I0(mem_reg_4[24]),
        .I1(mem_reg_5[24]),
        .I2(mem_reg_6[24]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_69__2_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT PLACEMENT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_6__2
       (.I0(mem_reg_i_55__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_7[6]),
        .O(mem_reg_i_6__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_70__2
       (.I0(mem_reg_4[23]),
        .I1(mem_reg_5[23]),
        .I2(mem_reg_6[23]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_70__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_71__2
       (.I0(mem_reg_4[22]),
        .I1(mem_reg_5[22]),
        .I2(mem_reg_6[22]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_71__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_72__2
       (.I0(mem_reg_4[21]),
        .I1(mem_reg_5[21]),
        .I2(mem_reg_6[21]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_72__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_73__2
       (.I0(mem_reg_4[20]),
        .I1(mem_reg_5[20]),
        .I2(mem_reg_6[20]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_73__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_74__2
       (.I0(mem_reg_4[19]),
        .I1(mem_reg_5[19]),
        .I2(mem_reg_6[19]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_74__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_75__2
       (.I0(mem_reg_4[18]),
        .I1(mem_reg_5[18]),
        .I2(mem_reg_6[18]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_75__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_76__2
       (.I0(mem_reg_4[17]),
        .I1(mem_reg_5[17]),
        .I2(mem_reg_6[17]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_76__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_77__2
       (.I0(mem_reg_4[16]),
        .I1(mem_reg_5[16]),
        .I2(mem_reg_6[16]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_77__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_78__2
       (.I0(mem_reg_4[15]),
        .I1(mem_reg_5[15]),
        .I2(mem_reg_6[15]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_78__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_79__2
       (.I0(mem_reg_4[14]),
        .I1(mem_reg_5[14]),
        .I2(mem_reg_6[14]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_79__2_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_7__2
       (.I0(mem_reg_i_56__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_7[5]),
        .O(mem_reg_i_7__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_80__2
       (.I0(mem_reg_4[13]),
        .I1(mem_reg_5[13]),
        .I2(mem_reg_6[13]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_80__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_81__2
       (.I0(mem_reg_4[12]),
        .I1(mem_reg_5[12]),
        .I2(mem_reg_6[12]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_81__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_82__2
       (.I0(mem_reg_4[11]),
        .I1(mem_reg_5[11]),
        .I2(mem_reg_6[11]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_82__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_83__2
       (.I0(mem_reg_4[10]),
        .I1(mem_reg_5[10]),
        .I2(mem_reg_6[10]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_83__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_84__2
       (.I0(mem_reg_4[9]),
        .I1(mem_reg_5[9]),
        .I2(mem_reg_6[9]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_84__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_85__2
       (.I0(mem_reg_4[8]),
        .I1(mem_reg_5[8]),
        .I2(mem_reg_6[8]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_85__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_86__2
       (.I0(mem_reg_4[7]),
        .I1(mem_reg_5[7]),
        .I2(mem_reg_6[7]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_86__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_87__2
       (.I0(mem_reg_4[6]),
        .I1(mem_reg_5[6]),
        .I2(mem_reg_6[6]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_87__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_88__2
       (.I0(mem_reg_4[5]),
        .I1(mem_reg_5[5]),
        .I2(mem_reg_6[5]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_88__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_89__2
       (.I0(mem_reg_4[4]),
        .I1(mem_reg_5[4]),
        .I2(mem_reg_6[4]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_89__2_n_0));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_8__2
       (.I0(mem_reg_i_57__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_7[4]),
        .O(mem_reg_i_8__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_90__2
       (.I0(mem_reg_4[3]),
        .I1(mem_reg_5[3]),
        .I2(mem_reg_6[3]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_90__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_91__2
       (.I0(mem_reg_4[2]),
        .I1(mem_reg_5[2]),
        .I2(mem_reg_6[2]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_91__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_92__2
       (.I0(mem_reg_4[1]),
        .I1(mem_reg_5[1]),
        .I2(mem_reg_6[1]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_92__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_93__2
       (.I0(mem_reg_4[0]),
        .I1(mem_reg_5[0]),
        .I2(mem_reg_6[0]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_93__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_94__2
       (.I0(mem_reg_0[3]),
        .I1(mem_reg_1[3]),
        .I2(mem_reg_2[3]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_94__2_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_95__2
       (.I0(mem_reg_0[2]),
        .I1(mem_reg_1[2]),
        .I2(mem_reg_2[2]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_95__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_96__2
       (.I0(mem_reg_0[1]),
        .I1(mem_reg_1[1]),
        .I2(mem_reg_2[1]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_96__2_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_97__2
       (.I0(mem_reg_0[0]),
        .I1(mem_reg_1[0]),
        .I2(mem_reg_2[0]),
        .I3(\banks[5].rr_reg[5][0]_0 ),
        .I4(\banks[5].rr_reg[5][0]_1 ),
        .I5(\banks[5].rr_reg[5][0]_2 ),
        .O(mem_reg_i_97__2_n_0));
  LUT5 #(
    .INIT(32'h08000000)) 
    mem_reg_i_98__2
       (.I0(\banks[5].rr[5][1]_i_3_0 ),
        .I1(rst_n),
        .I2(\banks[5].rr[5][1]_i_3_1 [1]),
        .I3(\banks[5].rr[5][1]_i_3_1 [0]),
        .I4(\banks[5].rr[5][1]_i_3_1 [2]),
        .O(\request[5]0 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h08000000)) 
    mem_reg_i_99__2
       (.I0(p_0_in112_in),
        .I1(rst_n),
        .I2(\banks[5].rr[5][1]_i_3_2 [1]),
        .I3(\banks[5].rr[5][1]_i_3_2 [0]),
        .I4(\banks[5].rr[5][1]_i_3_2 [2]),
        .O(\request[5]060_out ));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_9__2
       (.I0(mem_reg_i_58__2_n_0),
        .I1(\banks[5].rr_reg[5]_0_sn_1 ),
        .I2(mem_reg_7[3]),
        .O(mem_reg_i_9__2_n_0));
endmodule

(* ORIG_REF_NAME = "memory_bank" *) 
module memory_bank_5
   (\banks[6].rr_reg[6]_0_sp_1 ,
    \banks[6].rr_reg[6][0]_0 ,
    \banks[6].rr_reg[6][0]_1 ,
    \banks[6].rr_reg[6][0]_2 ,
    rdata,
    Q,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    mem_reg_5,
    mem_reg_6,
    mem_reg_7,
    mem_reg_8,
    mem_reg_9,
    mem_reg_10,
    mem_reg_11,
    mem_reg_12,
    \banks[6].rr_reg[6] ,
    \banks[6].rr[6][1]_i_3_0 ,
    rst_n,
    \banks[6].rr[6][1]_i_3_1 ,
    p_0_in112_in,
    \banks[6].rr[6][1]_i_3_2 ,
    p_0_in114_in,
    \banks[6].rr[6][1]_i_3_3 ,
    p_0_in116_in,
    \banks[6].rr[6][1]_i_3_4 ,
    clk,
    p_0_in116_in_repN_1_alias,
    p_0_in114_in_repN_1_alias,
    \req_bank_reg[3][0]_repN_1_alias ,
    \req_bank_reg[3][1]_repN_2_alias );
  output \banks[6].rr_reg[6]_0_sp_1 ;
  output \banks[6].rr_reg[6][0]_0 ;
  output \banks[6].rr_reg[6][0]_1 ;
  output \banks[6].rr_reg[6][0]_2 ;
  output [31:0]rdata;
  input [3:0]Q;
  input [3:0]mem_reg_0;
  input [3:0]mem_reg_1;
  input [3:0]mem_reg_2;
  input [31:0]mem_reg_3;
  input [31:0]mem_reg_4;
  input [31:0]mem_reg_5;
  input [31:0]mem_reg_6;
  input [9:0]mem_reg_7;
  input [9:0]mem_reg_8;
  input [9:0]mem_reg_9;
  input [9:0]mem_reg_10;
  input [3:0]mem_reg_11;
  input [3:0]mem_reg_12;
  input [1:0]\banks[6].rr_reg[6] ;
  input \banks[6].rr[6][1]_i_3_0 ;
  input rst_n;
  input [2:0]\banks[6].rr[6][1]_i_3_1 ;
  input p_0_in112_in;
  input [2:0]\banks[6].rr[6][1]_i_3_2 ;
  input p_0_in114_in;
  input [2:0]\banks[6].rr[6][1]_i_3_3 ;
  input p_0_in116_in;
  input [2:0]\banks[6].rr[6][1]_i_3_4 ;
  input clk;
  input p_0_in116_in_repN_1_alias;
  input p_0_in114_in_repN_1_alias;
  input \req_bank_reg[3][0]_repN_1_alias ;
  input \req_bank_reg[3][1]_repN_2_alias ;

  wire [3:0]Q;
  wire \banks[6].rr[6][1]_i_3_0 ;
  wire [2:0]\banks[6].rr[6][1]_i_3_1 ;
  wire [2:0]\banks[6].rr[6][1]_i_3_2 ;
  wire [2:0]\banks[6].rr[6][1]_i_3_3 ;
  wire [2:0]\banks[6].rr[6][1]_i_3_4 ;
  wire [1:0]\banks[6].rr_reg[6] ;
  wire \banks[6].rr_reg[6][0]_0 ;
  wire \banks[6].rr_reg[6][0]_1 ;
  wire \banks[6].rr_reg[6][0]_2 ;
  wire \banks[6].rr_reg[6]_0_sn_1 ;
  wire clk;
  wire [3:0]mem_reg_0;
  wire [3:0]mem_reg_1;
  wire [9:0]mem_reg_10;
  wire [3:0]mem_reg_11;
  wire [3:0]mem_reg_12;
  wire [3:0]mem_reg_2;
  wire [31:0]mem_reg_3;
  wire [31:0]mem_reg_4;
  wire [31:0]mem_reg_5;
  wire [31:0]mem_reg_6;
  wire [9:0]mem_reg_7;
  wire [9:0]mem_reg_8;
  wire [9:0]mem_reg_9;
  wire mem_reg_i_10__1_n_0;
  wire mem_reg_i_11__1_n_0;
  wire mem_reg_i_12__1_n_0;
  wire mem_reg_i_13__1_n_0;
  wire mem_reg_i_14__1_n_0;
  wire mem_reg_i_15__1_n_0;
  wire mem_reg_i_16__1_n_0;
  wire mem_reg_i_17__1_n_0;
  wire mem_reg_i_18__1_n_0;
  wire mem_reg_i_19__1_n_0;
  wire mem_reg_i_1__5_n_0;
  wire mem_reg_i_20__1_n_0;
  wire mem_reg_i_21__1_n_0;
  wire mem_reg_i_22__1_n_0;
  wire mem_reg_i_23__1_n_0;
  wire mem_reg_i_24__1_n_0;
  wire mem_reg_i_25__1_n_0;
  wire mem_reg_i_26__1_n_0;
  wire mem_reg_i_27__1_n_0;
  wire mem_reg_i_28__1_n_0;
  wire mem_reg_i_29__1_n_0;
  wire mem_reg_i_2__5_n_0;
  wire mem_reg_i_30__1_n_0;
  wire mem_reg_i_31__1_n_0;
  wire mem_reg_i_32__1_n_0;
  wire mem_reg_i_33__1_n_0;
  wire mem_reg_i_34__1_n_0;
  wire mem_reg_i_35__1_n_0;
  wire mem_reg_i_36__1_n_0;
  wire mem_reg_i_37__1_n_0;
  wire mem_reg_i_38__1_n_0;
  wire mem_reg_i_39__1_n_0;
  wire mem_reg_i_3__1_n_0;
  wire mem_reg_i_40__1_n_0;
  wire mem_reg_i_41__1_n_0;
  wire mem_reg_i_42__1_n_0;
  wire mem_reg_i_43__1_n_0;
  wire mem_reg_i_44__1_n_0;
  wire mem_reg_i_45__1_n_0;
  wire mem_reg_i_46__1_n_0;
  wire mem_reg_i_47__1_n_0;
  wire mem_reg_i_48__1_n_0;
  wire mem_reg_i_49__1_n_0;
  wire mem_reg_i_4__1_n_0;
  wire mem_reg_i_51__1_n_0;
  wire mem_reg_i_52__1_n_0;
  wire mem_reg_i_53__1_n_0;
  wire mem_reg_i_54__1_n_0;
  wire mem_reg_i_55__1_n_0;
  wire mem_reg_i_56__1_n_0;
  wire mem_reg_i_57__1_n_0;
  wire mem_reg_i_58__1_n_0;
  wire mem_reg_i_59__1_n_0;
  wire mem_reg_i_5__1_n_0;
  wire mem_reg_i_60__1_n_0;
  wire mem_reg_i_61__1_n_0;
  wire mem_reg_i_62__1_n_0;
  wire mem_reg_i_63__1_n_0;
  wire mem_reg_i_64__1_n_0;
  wire mem_reg_i_65__1_n_0;
  wire mem_reg_i_66__1_n_0;
  wire mem_reg_i_67__1_n_0;
  wire mem_reg_i_68__1_n_0;
  wire mem_reg_i_69__1_n_0;
  wire mem_reg_i_6__1_n_0;
  wire mem_reg_i_70__1_n_0;
  wire mem_reg_i_71__1_n_0;
  wire mem_reg_i_72__1_n_0;
  wire mem_reg_i_73__1_n_0;
  wire mem_reg_i_74__1_n_0;
  wire mem_reg_i_75__1_n_0;
  wire mem_reg_i_76__1_n_0;
  wire mem_reg_i_77__1_n_0;
  wire mem_reg_i_78__1_n_0;
  wire mem_reg_i_79__1_n_0;
  wire mem_reg_i_7__1_n_0;
  wire mem_reg_i_80__1_n_0;
  wire mem_reg_i_81__1_n_0;
  wire mem_reg_i_82__1_n_0;
  wire mem_reg_i_83__1_n_0;
  wire mem_reg_i_84__1_n_0;
  wire mem_reg_i_85__1_n_0;
  wire mem_reg_i_86__1_n_0;
  wire mem_reg_i_87__1_n_0;
  wire mem_reg_i_88__1_n_0;
  wire mem_reg_i_89__1_n_0;
  wire mem_reg_i_8__1_n_0;
  wire mem_reg_i_90__1_n_0;
  wire mem_reg_i_91__1_n_0;
  wire mem_reg_i_92__1_n_0;
  wire mem_reg_i_93__1_n_0;
  wire mem_reg_i_94__1_n_0;
  wire mem_reg_i_95__1_n_0;
  wire mem_reg_i_96__1_n_0;
  wire mem_reg_i_97__1_n_0;
  wire mem_reg_i_9__1_n_0;
  wire p_0_in112_in;
  wire p_0_in114_in;
  wire p_0_in114_in_repN_1_alias;
  wire p_0_in116_in;
  wire p_0_in116_in_repN_1_alias;
  wire [31:0]rdata;
  wire \req_bank_reg[3][0]_repN_1_alias ;
  wire \req_bank_reg[3][1]_repN_2_alias ;
  wire \request[6]0 ;
  wire \request[6]049_out ;
  wire \request[6]052_out ;
  wire \request[6]055_out ;
  wire rst_n;
  wire NLW_mem_reg_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_DOADO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_RDADDRECC_UNCONNECTED;

  assign \banks[6].rr_reg[6]_0_sp_1  = \banks[6].rr_reg[6]_0_sn_1 ;
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h0C0F333700000000)) 
    \banks[6].rr[6][1]_i_2 
       (.I0(\request[6]049_out ),
        .I1(\banks[6].rr_reg[6] [0]),
        .I2(\request[6]055_out ),
        .I3(\request[6]052_out ),
        .I4(\banks[6].rr_reg[6] [1]),
        .I5(\request[6]0 ),
        .O(\banks[6].rr_reg[6][0]_1 ));
  LUT6 #(
    .INIT(64'h00AA00000BFF0000)) 
    \banks[6].rr[6][1]_i_3 
       (.I0(\banks[6].rr_reg[6] [0]),
        .I1(\request[6]052_out ),
        .I2(\request[6]055_out ),
        .I3(\banks[6].rr_reg[6] [1]),
        .I4(\request[6]049_out ),
        .I5(\request[6]0 ),
        .O(\banks[6].rr_reg[6][0]_2 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h300030003C007F00)) 
    \banks[6].rr[6][1]_i_4 
       (.I0(\request[6]055_out ),
        .I1(\banks[6].rr_reg[6] [0]),
        .I2(\banks[6].rr_reg[6] [1]),
        .I3(\request[6]052_out ),
        .I4(\request[6]0 ),
        .I5(\request[6]049_out ),
        .O(\banks[6].rr_reg[6][0]_0 ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "memory_bank/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(36),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(36)) 
    mem_reg
       (.ADDRARDADDR({1'b1,mem_reg_i_3__1_n_0,mem_reg_i_4__1_n_0,mem_reg_i_5__1_n_0,mem_reg_i_6__1_n_0,mem_reg_i_7__1_n_0,mem_reg_i_8__1_n_0,mem_reg_i_9__1_n_0,mem_reg_i_10__1_n_0,mem_reg_i_11__1_n_0,mem_reg_i_12__1_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({1'b1,mem_reg_i_3__1_n_0,mem_reg_i_4__1_n_0,mem_reg_i_5__1_n_0,mem_reg_i_6__1_n_0,mem_reg_i_7__1_n_0,mem_reg_i_8__1_n_0,mem_reg_i_9__1_n_0,mem_reg_i_10__1_n_0,mem_reg_i_11__1_n_0,mem_reg_i_12__1_n_0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b1),
        .CASCADEOUTA(NLW_mem_reg_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DBITERR(NLW_mem_reg_DBITERR_UNCONNECTED),
        .DIADI({mem_reg_i_13__1_n_0,mem_reg_i_14__1_n_0,mem_reg_i_15__1_n_0,mem_reg_i_16__1_n_0,mem_reg_i_17__1_n_0,mem_reg_i_18__1_n_0,mem_reg_i_19__1_n_0,mem_reg_i_20__1_n_0,mem_reg_i_21__1_n_0,mem_reg_i_22__1_n_0,mem_reg_i_23__1_n_0,mem_reg_i_24__1_n_0,mem_reg_i_25__1_n_0,mem_reg_i_26__1_n_0,mem_reg_i_27__1_n_0,mem_reg_i_28__1_n_0,mem_reg_i_29__1_n_0,mem_reg_i_30__1_n_0,mem_reg_i_31__1_n_0,mem_reg_i_32__1_n_0,mem_reg_i_33__1_n_0,mem_reg_i_34__1_n_0,mem_reg_i_35__1_n_0,mem_reg_i_36__1_n_0,mem_reg_i_37__1_n_0,mem_reg_i_38__1_n_0,mem_reg_i_39__1_n_0,mem_reg_i_40__1_n_0,mem_reg_i_41__1_n_0,mem_reg_i_42__1_n_0,mem_reg_i_43__1_n_0,mem_reg_i_44__1_n_0}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0,1'b0,1'b0}),
        .DOADO(NLW_mem_reg_DOADO_UNCONNECTED[31:0]),
        .DOBDO(rdata),
        .DOPADOP(NLW_mem_reg_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(mem_reg_i_1__5_n_0),
        .ENBWREN(mem_reg_i_2__5_n_0),
        .INJECTDBITERR(NLW_mem_reg_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_SBITERR_UNCONNECTED),
        .WEA({mem_reg_i_45__1_n_0,mem_reg_i_46__1_n_0,mem_reg_i_47__1_n_0,mem_reg_i_48__1_n_0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  LUT5 #(
    .INIT(32'h08000000)) 
    mem_reg_i_100__0
       (.I0(p_0_in116_in_repN_1_alias),
        .I1(rst_n),
        .I2(\req_bank_reg[3][0]_repN_1_alias ),
        .I3(\req_bank_reg[3][1]_repN_2_alias ),
        .I4(\banks[6].rr[6][1]_i_3_4 [2]),
        .O(\request[6]055_out ));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT5 #(
    .INIT(32'h08000000)) 
    mem_reg_i_101__0
       (.I0(p_0_in114_in_repN_1_alias),
        .I1(rst_n),
        .I2(\banks[6].rr[6][1]_i_3_3 [0]),
        .I3(\banks[6].rr[6][1]_i_3_3 [1]),
        .I4(\banks[6].rr[6][1]_i_3_3 [2]),
        .O(\request[6]052_out ));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_10__1
       (.I0(mem_reg_i_59__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_7[2]),
        .O(mem_reg_i_10__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_11__1
       (.I0(mem_reg_i_60__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_7[1]),
        .O(mem_reg_i_11__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_12__1
       (.I0(mem_reg_i_61__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_7[0]),
        .O(mem_reg_i_12__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_13__1
       (.I0(mem_reg_i_62__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[31]),
        .O(mem_reg_i_13__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_14__1
       (.I0(mem_reg_i_63__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[30]),
        .O(mem_reg_i_14__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_15__1
       (.I0(mem_reg_i_64__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[29]),
        .O(mem_reg_i_15__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_16__1
       (.I0(mem_reg_i_65__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[28]),
        .O(mem_reg_i_16__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_17__1
       (.I0(mem_reg_i_66__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[27]),
        .O(mem_reg_i_17__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_18__1
       (.I0(mem_reg_i_67__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[26]),
        .O(mem_reg_i_18__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_19__1
       (.I0(mem_reg_i_68__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[25]),
        .O(mem_reg_i_19__1_n_0));
  LUT5 #(
    .INIT(32'h0ACC0A00)) 
    mem_reg_i_1__5
       (.I0(mem_reg_11[3]),
        .I1(mem_reg_i_49__1_n_0),
        .I2(mem_reg_12[3]),
        .I3(\banks[6].rr_reg[6]_0_sn_1 ),
        .I4(mem_reg_i_51__1_n_0),
        .O(mem_reg_i_1__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_20__1
       (.I0(mem_reg_i_69__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[24]),
        .O(mem_reg_i_20__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_21__1
       (.I0(mem_reg_i_70__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[23]),
        .O(mem_reg_i_21__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_22__1
       (.I0(mem_reg_i_71__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[22]),
        .O(mem_reg_i_22__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_23__1
       (.I0(mem_reg_i_72__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[21]),
        .O(mem_reg_i_23__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_24__1
       (.I0(mem_reg_i_73__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[20]),
        .O(mem_reg_i_24__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_25__1
       (.I0(mem_reg_i_74__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[19]),
        .O(mem_reg_i_25__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_26__1
       (.I0(mem_reg_i_75__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[18]),
        .O(mem_reg_i_26__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_27__1
       (.I0(mem_reg_i_76__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[17]),
        .O(mem_reg_i_27__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_28__1
       (.I0(mem_reg_i_77__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[16]),
        .O(mem_reg_i_28__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_29__1
       (.I0(mem_reg_i_78__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[15]),
        .O(mem_reg_i_29__1_n_0));
  LUT5 #(
    .INIT(32'h050005CC)) 
    mem_reg_i_2__5
       (.I0(mem_reg_12[3]),
        .I1(mem_reg_i_51__1_n_0),
        .I2(mem_reg_11[3]),
        .I3(\banks[6].rr_reg[6]_0_sn_1 ),
        .I4(mem_reg_i_49__1_n_0),
        .O(mem_reg_i_2__5_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_30__1
       (.I0(mem_reg_i_79__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[14]),
        .O(mem_reg_i_30__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_31__1
       (.I0(mem_reg_i_80__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[13]),
        .O(mem_reg_i_31__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_32__1
       (.I0(mem_reg_i_81__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[12]),
        .O(mem_reg_i_32__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_33__1
       (.I0(mem_reg_i_82__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[11]),
        .O(mem_reg_i_33__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_34__1
       (.I0(mem_reg_i_83__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[10]),
        .O(mem_reg_i_34__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_35__1
       (.I0(mem_reg_i_84__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[9]),
        .O(mem_reg_i_35__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_36__1
       (.I0(mem_reg_i_85__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[8]),
        .O(mem_reg_i_36__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_37__1
       (.I0(mem_reg_i_86__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[7]),
        .O(mem_reg_i_37__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_38__1
       (.I0(mem_reg_i_87__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[6]),
        .O(mem_reg_i_38__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_39__1
       (.I0(mem_reg_i_88__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[5]),
        .O(mem_reg_i_39__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_3__1
       (.I0(mem_reg_i_52__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_7[9]),
        .O(mem_reg_i_3__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_40__1
       (.I0(mem_reg_i_89__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[4]),
        .O(mem_reg_i_40__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_41__1
       (.I0(mem_reg_i_90__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[3]),
        .O(mem_reg_i_41__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_42__1
       (.I0(mem_reg_i_91__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[2]),
        .O(mem_reg_i_42__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_43__1
       (.I0(mem_reg_i_92__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[1]),
        .O(mem_reg_i_43__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_44__1
       (.I0(mem_reg_i_93__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_3[0]),
        .O(mem_reg_i_44__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_45__1
       (.I0(mem_reg_i_94__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(Q[3]),
        .O(mem_reg_i_45__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_46__1
       (.I0(mem_reg_i_95__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(Q[2]),
        .O(mem_reg_i_46__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_47__1
       (.I0(mem_reg_i_96__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(Q[1]),
        .O(mem_reg_i_47__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_48__1
       (.I0(mem_reg_i_97__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(Q[0]),
        .O(mem_reg_i_48__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_49__1
       (.I0(mem_reg_11[2]),
        .I1(mem_reg_11[0]),
        .I2(mem_reg_11[1]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_49__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_4__1
       (.I0(mem_reg_i_53__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_7[8]),
        .O(mem_reg_i_4__1_n_0));
  LUT6 #(
    .INIT(64'h88880000CCEF0000)) 
    mem_reg_i_50__1
       (.I0(\banks[6].rr_reg[6] [0]),
        .I1(\banks[6].rr_reg[6] [1]),
        .I2(\request[6]0 ),
        .I3(\request[6]049_out ),
        .I4(\request[6]055_out ),
        .I5(\request[6]052_out ),
        .O(\banks[6].rr_reg[6]_0_sn_1 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h550F550F55335500)) 
    mem_reg_i_51__1
       (.I0(mem_reg_12[2]),
        .I1(mem_reg_12[0]),
        .I2(mem_reg_12[1]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_51__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_52__1
       (.I0(mem_reg_8[9]),
        .I1(mem_reg_9[9]),
        .I2(mem_reg_10[9]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_52__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_53__1
       (.I0(mem_reg_8[8]),
        .I1(mem_reg_9[8]),
        .I2(mem_reg_10[8]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_53__1_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'hF0F0AACC)) 
    mem_reg_i_54__1_comp
       (.I0(mem_reg_10[7]),
        .I1(mem_reg_9[7]),
        .I2(mem_reg_8[7]),
        .I3(\banks[6].rr_reg[6][0]_2 ),
        .I4(\banks[6].rr_reg[6][0]_0 ),
        .O(mem_reg_i_54__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_55__1
       (.I0(mem_reg_8[6]),
        .I1(mem_reg_9[6]),
        .I2(mem_reg_10[6]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_55__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_56__1
       (.I0(mem_reg_8[5]),
        .I1(mem_reg_9[5]),
        .I2(mem_reg_10[5]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_56__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_57__1
       (.I0(mem_reg_8[4]),
        .I1(mem_reg_9[4]),
        .I2(mem_reg_10[4]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_57__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_58__1
       (.I0(mem_reg_8[3]),
        .I1(mem_reg_9[3]),
        .I2(mem_reg_10[3]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_58__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_59__1
       (.I0(mem_reg_8[2]),
        .I1(mem_reg_9[2]),
        .I2(mem_reg_10[2]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_59__1_n_0));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT6 #(
    .INIT(64'hBBBB8888BBB88888)) 
    mem_reg_i_5__1_comp
       (.I0(mem_reg_7[7]),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(\banks[6].rr_reg[6][0]_2 ),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(mem_reg_i_54__1_n_0),
        .I5(\banks[6].rr_reg[6][0]_1 ),
        .O(mem_reg_i_5__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_60__1
       (.I0(mem_reg_8[1]),
        .I1(mem_reg_9[1]),
        .I2(mem_reg_10[1]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_60__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_61__1
       (.I0(mem_reg_8[0]),
        .I1(mem_reg_9[0]),
        .I2(mem_reg_10[0]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_61__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_62__1
       (.I0(mem_reg_4[31]),
        .I1(mem_reg_5[31]),
        .I2(mem_reg_6[31]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_62__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_63__1
       (.I0(mem_reg_4[30]),
        .I1(mem_reg_5[30]),
        .I2(mem_reg_6[30]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_63__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_64__1
       (.I0(mem_reg_4[29]),
        .I1(mem_reg_5[29]),
        .I2(mem_reg_6[29]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_64__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_65__1
       (.I0(mem_reg_4[28]),
        .I1(mem_reg_5[28]),
        .I2(mem_reg_6[28]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_65__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_66__1
       (.I0(mem_reg_4[27]),
        .I1(mem_reg_5[27]),
        .I2(mem_reg_6[27]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_66__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_67__1
       (.I0(mem_reg_4[26]),
        .I1(mem_reg_5[26]),
        .I2(mem_reg_6[26]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_67__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_68__1
       (.I0(mem_reg_4[25]),
        .I1(mem_reg_5[25]),
        .I2(mem_reg_6[25]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_68__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_69__1
       (.I0(mem_reg_4[24]),
        .I1(mem_reg_5[24]),
        .I2(mem_reg_6[24]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_69__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_6__1
       (.I0(mem_reg_i_55__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_7[6]),
        .O(mem_reg_i_6__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_70__1
       (.I0(mem_reg_4[23]),
        .I1(mem_reg_5[23]),
        .I2(mem_reg_6[23]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_70__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_71__1
       (.I0(mem_reg_4[22]),
        .I1(mem_reg_5[22]),
        .I2(mem_reg_6[22]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_71__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_72__1
       (.I0(mem_reg_4[21]),
        .I1(mem_reg_5[21]),
        .I2(mem_reg_6[21]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_72__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_73__1
       (.I0(mem_reg_4[20]),
        .I1(mem_reg_5[20]),
        .I2(mem_reg_6[20]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_73__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_74__1
       (.I0(mem_reg_4[19]),
        .I1(mem_reg_5[19]),
        .I2(mem_reg_6[19]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_74__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_75__1
       (.I0(mem_reg_4[18]),
        .I1(mem_reg_5[18]),
        .I2(mem_reg_6[18]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_75__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_76__1
       (.I0(mem_reg_4[17]),
        .I1(mem_reg_5[17]),
        .I2(mem_reg_6[17]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_76__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_77__1
       (.I0(mem_reg_4[16]),
        .I1(mem_reg_5[16]),
        .I2(mem_reg_6[16]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_77__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_78__1
       (.I0(mem_reg_4[15]),
        .I1(mem_reg_5[15]),
        .I2(mem_reg_6[15]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_78__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_79__1
       (.I0(mem_reg_4[14]),
        .I1(mem_reg_5[14]),
        .I2(mem_reg_6[14]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_79__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_7__1
       (.I0(mem_reg_i_56__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_7[5]),
        .O(mem_reg_i_7__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_80__1
       (.I0(mem_reg_4[13]),
        .I1(mem_reg_5[13]),
        .I2(mem_reg_6[13]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_80__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_81__1
       (.I0(mem_reg_4[12]),
        .I1(mem_reg_5[12]),
        .I2(mem_reg_6[12]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_81__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_82__1
       (.I0(mem_reg_4[11]),
        .I1(mem_reg_5[11]),
        .I2(mem_reg_6[11]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_82__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_83__1
       (.I0(mem_reg_4[10]),
        .I1(mem_reg_5[10]),
        .I2(mem_reg_6[10]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_83__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_84__1
       (.I0(mem_reg_4[9]),
        .I1(mem_reg_5[9]),
        .I2(mem_reg_6[9]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_84__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_85__1
       (.I0(mem_reg_4[8]),
        .I1(mem_reg_5[8]),
        .I2(mem_reg_6[8]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_85__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_86__1
       (.I0(mem_reg_4[7]),
        .I1(mem_reg_5[7]),
        .I2(mem_reg_6[7]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_86__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_87__1
       (.I0(mem_reg_4[6]),
        .I1(mem_reg_5[6]),
        .I2(mem_reg_6[6]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_87__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_88__1
       (.I0(mem_reg_4[5]),
        .I1(mem_reg_5[5]),
        .I2(mem_reg_6[5]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_88__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_89__1
       (.I0(mem_reg_4[4]),
        .I1(mem_reg_5[4]),
        .I2(mem_reg_6[4]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_89__1_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_8__1
       (.I0(mem_reg_i_57__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_7[4]),
        .O(mem_reg_i_8__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_90__1
       (.I0(mem_reg_4[3]),
        .I1(mem_reg_5[3]),
        .I2(mem_reg_6[3]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_90__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_91__1
       (.I0(mem_reg_4[2]),
        .I1(mem_reg_5[2]),
        .I2(mem_reg_6[2]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_91__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_92__1
       (.I0(mem_reg_4[1]),
        .I1(mem_reg_5[1]),
        .I2(mem_reg_6[1]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_92__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_93__1
       (.I0(mem_reg_4[0]),
        .I1(mem_reg_5[0]),
        .I2(mem_reg_6[0]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_93__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_94__1
       (.I0(mem_reg_0[3]),
        .I1(mem_reg_1[3]),
        .I2(mem_reg_2[3]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_94__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_95__1
       (.I0(mem_reg_0[2]),
        .I1(mem_reg_1[2]),
        .I2(mem_reg_2[2]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_95__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_96__1
       (.I0(mem_reg_0[1]),
        .I1(mem_reg_1[1]),
        .I2(mem_reg_2[1]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_96__1_n_0));
  LUT6 #(
    .INIT(64'hAAF0AAF0AACCAA00)) 
    mem_reg_i_97__1
       (.I0(mem_reg_0[0]),
        .I1(mem_reg_1[0]),
        .I2(mem_reg_2[0]),
        .I3(\banks[6].rr_reg[6][0]_0 ),
        .I4(\banks[6].rr_reg[6][0]_1 ),
        .I5(\banks[6].rr_reg[6][0]_2 ),
        .O(mem_reg_i_97__1_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h08000000)) 
    mem_reg_i_98__1
       (.I0(\banks[6].rr[6][1]_i_3_0 ),
        .I1(rst_n),
        .I2(\banks[6].rr[6][1]_i_3_1 [0]),
        .I3(\banks[6].rr[6][1]_i_3_1 [1]),
        .I4(\banks[6].rr[6][1]_i_3_1 [2]),
        .O(\request[6]0 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h08000000)) 
    mem_reg_i_99__1
       (.I0(p_0_in112_in),
        .I1(rst_n),
        .I2(\banks[6].rr[6][1]_i_3_2 [0]),
        .I3(\banks[6].rr[6][1]_i_3_2 [1]),
        .I4(\banks[6].rr[6][1]_i_3_2 [2]),
        .O(\request[6]049_out ));
  LUT3 #(
    .INIT(8'hE2)) 
    mem_reg_i_9__1
       (.I0(mem_reg_i_58__1_n_0),
        .I1(\banks[6].rr_reg[6]_0_sn_1 ),
        .I2(mem_reg_7[3]),
        .O(mem_reg_i_9__1_n_0));
endmodule

(* ORIG_REF_NAME = "memory_bank" *) 
module memory_bank_6
   (\banks[7].rr_reg[7]_0_sp_1 ,
    \request[7]041_out ,
    \request[7]044_out ,
    \request[7]039_out ,
    \request[7]0 ,
    mem_reg_0,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    mem_reg_4,
    mem_reg_5,
    mem_reg_6,
    mem_reg_7,
    mem_reg_8,
    mem_reg_9,
    mem_reg_10,
    mem_reg_11,
    mem_reg_12,
    mem_reg_13,
    mem_reg_14,
    mem_reg_15,
    mem_reg_16,
    mem_reg_17,
    mem_reg_18,
    mem_reg_19,
    mem_reg_20,
    mem_reg_21,
    mem_reg_22,
    mem_reg_23,
    mem_reg_24,
    mem_reg_25,
    mem_reg_26,
    mem_reg_27,
    mem_reg_28,
    mem_reg_29,
    mem_reg_30,
    mem_reg_31,
    mem_reg_32,
    mem_reg_33,
    mem_reg_34,
    mem_reg_35,
    mem_reg_36,
    mem_reg_37,
    mem_reg_38,
    mem_reg_39,
    mem_reg_40,
    mem_reg_41,
    mem_reg_42,
    mem_reg_43,
    mem_reg_44,
    mem_reg_45,
    mem_reg_46,
    mem_reg_47,
    mem_reg_48,
    mem_reg_49,
    mem_reg_50,
    mem_reg_51,
    mem_reg_52,
    mem_reg_53,
    mem_reg_54,
    mem_reg_55,
    mem_reg_56,
    mem_reg_57,
    mem_reg_58,
    mem_reg_59,
    mem_reg_60,
    mem_reg_61,
    mem_reg_62,
    mem_reg_63,
    mem_reg_64,
    mem_reg_65,
    mem_reg_66,
    mem_reg_67,
    mem_reg_68,
    mem_reg_69,
    mem_reg_70,
    mem_reg_71,
    mem_reg_72,
    mem_reg_73,
    mem_reg_74,
    mem_reg_75,
    mem_reg_76,
    mem_reg_77,
    mem_reg_78,
    mem_reg_79,
    mem_reg_80,
    mem_reg_81,
    mem_reg_82,
    mem_reg_83,
    mem_reg_84,
    mem_reg_85,
    mem_reg_86,
    mem_reg_87,
    mem_reg_88,
    mem_reg_89,
    mem_reg_90,
    mem_reg_91,
    mem_reg_92,
    mem_reg_93,
    mem_reg_94,
    mem_reg_95,
    mem_reg_96,
    mem_reg_97,
    mem_reg_98,
    mem_reg_99,
    mem_reg_100,
    mem_reg_101,
    mem_reg_102,
    mem_reg_103,
    mem_reg_104,
    mem_reg_105,
    mem_reg_106,
    mem_reg_107,
    mem_reg_108,
    mem_reg_109,
    mem_reg_110,
    mem_reg_111,
    mem_reg_112,
    mem_reg_113,
    mem_reg_114,
    mem_reg_115,
    mem_reg_116,
    mem_reg_117,
    mem_reg_118,
    mem_reg_119,
    mem_reg_120,
    mem_reg_121,
    mem_reg_122,
    mem_reg_123,
    mem_reg_124,
    mem_reg_125,
    mem_reg_126,
    mem_reg_127,
    Q,
    mem_reg_128,
    mem_reg_129,
    mem_reg_130,
    mem_reg_131,
    mem_reg_132,
    mem_reg_133,
    mem_reg_134,
    mem_reg_135,
    mem_reg_136,
    mem_reg_137,
    mem_reg_138,
    mem_reg_139,
    mem_reg_140,
    \banks[7].rr_reg[7] ,
    \banks[7].rr_reg[7][0]_0 ,
    rst_n,
    \banks[7].rr_reg[7][0]_1 ,
    p_0_in112_in,
    \banks[7].rr_reg[7][0]_2 ,
    p_0_in114_in,
    \banks[7].rr_reg[7][0]_3 ,
    p_0_in116_in,
    \banks[7].rr_reg[7][0]_4 ,
    rdata,
    \rdata_reg[3][0] ,
    \rdata_reg[3][31] ,
    \rdata_reg[3][31]_0 ,
    \rdata_reg[2][0] ,
    \rdata_reg[1][0] ,
    \rdata_reg[0][0] ,
    clk,
    p_0_in116_in_repN_2_alias,
    \req_bank_reg[3][0]_repN_alias ,
    \req_bank_reg[3][1]_repN_alias ,
    \queued_reg_n_0_[0]_repN_1_alias );
  output \banks[7].rr_reg[7]_0_sp_1 ;
  output \request[7]041_out ;
  output \request[7]044_out ;
  output \request[7]039_out ;
  output \request[7]0 ;
  output mem_reg_0;
  output mem_reg_1;
  output mem_reg_2;
  output mem_reg_3;
  output mem_reg_4;
  output mem_reg_5;
  output mem_reg_6;
  output mem_reg_7;
  output mem_reg_8;
  output mem_reg_9;
  output mem_reg_10;
  output mem_reg_11;
  output mem_reg_12;
  output mem_reg_13;
  output mem_reg_14;
  output mem_reg_15;
  output mem_reg_16;
  output mem_reg_17;
  output mem_reg_18;
  output mem_reg_19;
  output mem_reg_20;
  output mem_reg_21;
  output mem_reg_22;
  output mem_reg_23;
  output mem_reg_24;
  output mem_reg_25;
  output mem_reg_26;
  output mem_reg_27;
  output mem_reg_28;
  output mem_reg_29;
  output mem_reg_30;
  output mem_reg_31;
  output mem_reg_32;
  output mem_reg_33;
  output mem_reg_34;
  output mem_reg_35;
  output mem_reg_36;
  output mem_reg_37;
  output mem_reg_38;
  output mem_reg_39;
  output mem_reg_40;
  output mem_reg_41;
  output mem_reg_42;
  output mem_reg_43;
  output mem_reg_44;
  output mem_reg_45;
  output mem_reg_46;
  output mem_reg_47;
  output mem_reg_48;
  output mem_reg_49;
  output mem_reg_50;
  output mem_reg_51;
  output mem_reg_52;
  output mem_reg_53;
  output mem_reg_54;
  output mem_reg_55;
  output mem_reg_56;
  output mem_reg_57;
  output mem_reg_58;
  output mem_reg_59;
  output mem_reg_60;
  output mem_reg_61;
  output mem_reg_62;
  output mem_reg_63;
  output mem_reg_64;
  output mem_reg_65;
  output mem_reg_66;
  output mem_reg_67;
  output mem_reg_68;
  output mem_reg_69;
  output mem_reg_70;
  output mem_reg_71;
  output mem_reg_72;
  output mem_reg_73;
  output mem_reg_74;
  output mem_reg_75;
  output mem_reg_76;
  output mem_reg_77;
  output mem_reg_78;
  output mem_reg_79;
  output mem_reg_80;
  output mem_reg_81;
  output mem_reg_82;
  output mem_reg_83;
  output mem_reg_84;
  output mem_reg_85;
  output mem_reg_86;
  output mem_reg_87;
  output mem_reg_88;
  output mem_reg_89;
  output mem_reg_90;
  output mem_reg_91;
  output mem_reg_92;
  output mem_reg_93;
  output mem_reg_94;
  output mem_reg_95;
  output mem_reg_96;
  output mem_reg_97;
  output mem_reg_98;
  output mem_reg_99;
  output mem_reg_100;
  output mem_reg_101;
  output mem_reg_102;
  output mem_reg_103;
  output mem_reg_104;
  output mem_reg_105;
  output mem_reg_106;
  output mem_reg_107;
  output mem_reg_108;
  output mem_reg_109;
  output mem_reg_110;
  output mem_reg_111;
  output mem_reg_112;
  output mem_reg_113;
  output mem_reg_114;
  output mem_reg_115;
  output mem_reg_116;
  output mem_reg_117;
  output mem_reg_118;
  output mem_reg_119;
  output mem_reg_120;
  output mem_reg_121;
  output mem_reg_122;
  output mem_reg_123;
  output mem_reg_124;
  output mem_reg_125;
  output mem_reg_126;
  output mem_reg_127;
  input [3:0]Q;
  input [3:0]mem_reg_128;
  input [3:0]mem_reg_129;
  input [3:0]mem_reg_130;
  input [3:0]mem_reg_131;
  input [9:0]mem_reg_132;
  input [9:0]mem_reg_133;
  input [9:0]mem_reg_134;
  input [9:0]mem_reg_135;
  input [3:0]mem_reg_136;
  input [31:0]mem_reg_137;
  input [31:0]mem_reg_138;
  input [31:0]mem_reg_139;
  input [31:0]mem_reg_140;
  input [1:0]\banks[7].rr_reg[7] ;
  input \banks[7].rr_reg[7][0]_0 ;
  input rst_n;
  input [2:0]\banks[7].rr_reg[7][0]_1 ;
  input p_0_in112_in;
  input [2:0]\banks[7].rr_reg[7][0]_2 ;
  input p_0_in114_in;
  input [2:0]\banks[7].rr_reg[7][0]_3 ;
  input p_0_in116_in;
  input [2:0]\banks[7].rr_reg[7][0]_4 ;
  input [31:0]rdata;
  input [1:0]\rdata_reg[3][0] ;
  input [31:0]\rdata_reg[3][31] ;
  input [31:0]\rdata_reg[3][31]_0 ;
  input [1:0]\rdata_reg[2][0] ;
  input [1:0]\rdata_reg[1][0] ;
  input [1:0]\rdata_reg[0][0] ;
  input clk;
  input p_0_in116_in_repN_2_alias;
  input \req_bank_reg[3][0]_repN_alias ;
  input \req_bank_reg[3][1]_repN_alias ;
  input \queued_reg_n_0_[0]_repN_1_alias ;

  wire [3:0]Q;
  wire [9:0]ba;
  wire [1:0]\banks[7].rr_reg[7] ;
  wire \banks[7].rr_reg[7][0]_0 ;
  wire [2:0]\banks[7].rr_reg[7][0]_1 ;
  wire [2:0]\banks[7].rr_reg[7][0]_2 ;
  wire [2:0]\banks[7].rr_reg[7][0]_3 ;
  wire [2:0]\banks[7].rr_reg[7][0]_4 ;
  wire \banks[7].rr_reg[7]_0_sn_1 ;
  wire [31:0]bd;
  wire [31:0]\br[7]__0 ;
  wire [3:0]bs;
  wire clk;
  wire mem_reg_0;
  wire mem_reg_1;
  wire mem_reg_10;
  wire mem_reg_100;
  wire mem_reg_101;
  wire mem_reg_102;
  wire mem_reg_103;
  wire mem_reg_104;
  wire mem_reg_105;
  wire mem_reg_106;
  wire mem_reg_107;
  wire mem_reg_108;
  wire mem_reg_109;
  wire mem_reg_11;
  wire mem_reg_110;
  wire mem_reg_111;
  wire mem_reg_112;
  wire mem_reg_113;
  wire mem_reg_114;
  wire mem_reg_115;
  wire mem_reg_116;
  wire mem_reg_117;
  wire mem_reg_118;
  wire mem_reg_119;
  wire mem_reg_12;
  wire mem_reg_120;
  wire mem_reg_121;
  wire mem_reg_122;
  wire mem_reg_123;
  wire mem_reg_124;
  wire mem_reg_125;
  wire mem_reg_126;
  wire mem_reg_127;
  wire [3:0]mem_reg_128;
  wire [3:0]mem_reg_129;
  wire mem_reg_13;
  wire [3:0]mem_reg_130;
  wire [3:0]mem_reg_131;
  wire [9:0]mem_reg_132;
  wire [9:0]mem_reg_133;
  wire [9:0]mem_reg_134;
  wire [9:0]mem_reg_135;
  wire [3:0]mem_reg_136;
  wire [31:0]mem_reg_137;
  wire [31:0]mem_reg_138;
  wire [31:0]mem_reg_139;
  wire mem_reg_14;
  wire [31:0]mem_reg_140;
  wire mem_reg_15;
  wire mem_reg_16;
  wire mem_reg_17;
  wire mem_reg_18;
  wire mem_reg_19;
  wire mem_reg_2;
  wire mem_reg_20;
  wire mem_reg_21;
  wire mem_reg_22;
  wire mem_reg_23;
  wire mem_reg_24;
  wire mem_reg_25;
  wire mem_reg_26;
  wire mem_reg_27;
  wire mem_reg_28;
  wire mem_reg_29;
  wire mem_reg_3;
  wire mem_reg_30;
  wire mem_reg_31;
  wire mem_reg_32;
  wire mem_reg_33;
  wire mem_reg_34;
  wire mem_reg_35;
  wire mem_reg_36;
  wire mem_reg_37;
  wire mem_reg_38;
  wire mem_reg_39;
  wire mem_reg_4;
  wire mem_reg_40;
  wire mem_reg_41;
  wire mem_reg_42;
  wire mem_reg_43;
  wire mem_reg_44;
  wire mem_reg_45;
  wire mem_reg_46;
  wire mem_reg_47;
  wire mem_reg_48;
  wire mem_reg_49;
  wire mem_reg_5;
  wire mem_reg_50;
  wire mem_reg_51;
  wire mem_reg_52;
  wire mem_reg_53;
  wire mem_reg_54;
  wire mem_reg_55;
  wire mem_reg_56;
  wire mem_reg_57;
  wire mem_reg_58;
  wire mem_reg_59;
  wire mem_reg_6;
  wire mem_reg_60;
  wire mem_reg_61;
  wire mem_reg_62;
  wire mem_reg_63;
  wire mem_reg_64;
  wire mem_reg_65;
  wire mem_reg_66;
  wire mem_reg_67;
  wire mem_reg_68;
  wire mem_reg_69;
  wire mem_reg_7;
  wire mem_reg_70;
  wire mem_reg_71;
  wire mem_reg_72;
  wire mem_reg_73;
  wire mem_reg_74;
  wire mem_reg_75;
  wire mem_reg_76;
  wire mem_reg_77;
  wire mem_reg_78;
  wire mem_reg_79;
  wire mem_reg_8;
  wire mem_reg_80;
  wire mem_reg_81;
  wire mem_reg_82;
  wire mem_reg_83;
  wire mem_reg_84;
  wire mem_reg_85;
  wire mem_reg_86;
  wire mem_reg_87;
  wire mem_reg_88;
  wire mem_reg_89;
  wire mem_reg_9;
  wire mem_reg_90;
  wire mem_reg_91;
  wire mem_reg_92;
  wire mem_reg_93;
  wire mem_reg_94;
  wire mem_reg_95;
  wire mem_reg_96;
  wire mem_reg_97;
  wire mem_reg_98;
  wire mem_reg_99;
  wire mem_reg_i_1__6_n_0;
  wire mem_reg_i_2__6_n_0;
  wire mem_reg_i_49__0_n_0;
  wire mem_reg_i_50__0_n_0;
  wire mem_reg_i_52__0_n_0;
  wire mem_reg_i_53__0_n_0;
  wire mem_reg_i_54__0_n_0;
  wire mem_reg_i_55__0_n_0;
  wire mem_reg_i_56__0_n_0;
  wire mem_reg_i_57__0_n_0;
  wire mem_reg_i_58__0_n_0;
  wire mem_reg_i_59__0_n_0;
  wire mem_reg_i_60__0_n_0;
  wire mem_reg_i_61__0_n_0;
  wire mem_reg_i_62__0_n_0;
  wire mem_reg_i_63__0_n_0;
  wire mem_reg_i_64__0_n_0;
  wire mem_reg_i_65__0_n_0;
  wire mem_reg_i_66__0_n_0;
  wire mem_reg_i_67__0_n_0;
  wire mem_reg_i_68__0_n_0;
  wire mem_reg_i_69__0_n_0;
  wire mem_reg_i_70__0_n_0;
  wire mem_reg_i_71__0_n_0;
  wire mem_reg_i_72__0_n_0;
  wire mem_reg_i_73__0_n_0;
  wire mem_reg_i_74__0_n_0;
  wire mem_reg_i_75__0_n_0;
  wire mem_reg_i_76__0_n_0;
  wire mem_reg_i_77__0_n_0;
  wire mem_reg_i_78__0_n_0;
  wire mem_reg_i_79__0_n_0;
  wire mem_reg_i_80__0_n_0;
  wire mem_reg_i_81__0_n_0;
  wire mem_reg_i_82__0_n_0;
  wire mem_reg_i_83__0_n_0;
  wire mem_reg_i_84__0_n_0;
  wire mem_reg_i_85__0_n_0;
  wire mem_reg_i_86__0_n_0;
  wire mem_reg_i_87__0_n_0;
  wire mem_reg_i_88__0_n_0;
  wire mem_reg_i_89__0_n_0;
  wire mem_reg_i_90__0_n_0;
  wire mem_reg_i_91__0_n_0;
  wire mem_reg_i_92__0_n_0;
  wire mem_reg_i_93__0_n_0;
  wire mem_reg_i_94__0_n_0;
  wire mem_reg_i_95__0_n_0;
  wire mem_reg_i_96__0_n_0;
  wire mem_reg_i_97__0_n_0;
  wire mem_reg_i_98__0_n_0;
  wire mem_reg_i_99_n_0;
  wire p_0_in112_in;
  wire p_0_in114_in;
  wire p_0_in116_in;
  wire p_0_in116_in_repN_2_alias;
  wire \queued_reg_n_0_[0]_repN_1_alias ;
  wire [31:0]rdata;
  wire [1:0]\rdata_reg[0][0] ;
  wire [1:0]\rdata_reg[1][0] ;
  wire [1:0]\rdata_reg[2][0] ;
  wire [1:0]\rdata_reg[3][0] ;
  wire [31:0]\rdata_reg[3][31] ;
  wire [31:0]\rdata_reg[3][31]_0 ;
  wire \req_bank_reg[3][0]_repN_alias ;
  wire \req_bank_reg[3][1]_repN_alias ;
  wire \request[7]0 ;
  wire \request[7]039_out ;
  wire \request[7]041_out ;
  wire \request[7]044_out ;
  wire rst_n;
  wire NLW_mem_reg_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_DOADO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_RDADDRECC_UNCONNECTED;

  assign \banks[7].rr_reg[7]_0_sp_1  = \banks[7].rr_reg[7]_0_sn_1 ;
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \banks[7].rr[7][1]_i_2 
       (.I0(p_0_in112_in),
        .I1(rst_n),
        .I2(\banks[7].rr_reg[7][0]_2 [1]),
        .I3(\banks[7].rr_reg[7][0]_2 [0]),
        .I4(\banks[7].rr_reg[7][0]_2 [2]),
        .O(\request[7]039_out ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \banks[7].rr[7][1]_i_3 
       (.I0(p_0_in116_in_repN_2_alias),
        .I1(rst_n),
        .I2(\req_bank_reg[3][1]_repN_alias ),
        .I3(\req_bank_reg[3][0]_repN_alias ),
        .I4(\banks[7].rr_reg[7][0]_4 [2]),
        .O(\request[7]044_out ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \banks[7].rr[7][1]_i_4 
       (.I0(p_0_in114_in),
        .I1(rst_n),
        .I2(\banks[7].rr_reg[7][0]_3 [1]),
        .I3(\banks[7].rr_reg[7][0]_3 [0]),
        .I4(\banks[7].rr_reg[7][0]_3 [2]),
        .O(\request[7]041_out ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \banks[7].rr[7][1]_i_5 
       (.I0(\queued_reg_n_0_[0]_repN_1_alias ),
        .I1(rst_n),
        .I2(\banks[7].rr_reg[7][0]_1 [1]),
        .I3(\banks[7].rr_reg[7][0]_1 [0]),
        .I4(\banks[7].rr_reg[7][0]_1 [2]),
        .O(\request[7]0 ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8_p0_d8_p0_d8_p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "memory_bank/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(36),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(36)) 
    mem_reg
       (.ADDRARDADDR({1'b1,ba,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({1'b1,ba,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b1),
        .CASCADEOUTA(NLW_mem_reg_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DBITERR(NLW_mem_reg_DBITERR_UNCONNECTED),
        .DIADI(bd),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b0,1'b0,1'b0,1'b0}),
        .DOADO(NLW_mem_reg_DOADO_UNCONNECTED[31:0]),
        .DOBDO(\br[7]__0 ),
        .DOPADOP(NLW_mem_reg_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(mem_reg_i_1__6_n_0),
        .ENBWREN(mem_reg_i_2__6_n_0),
        .INJECTDBITERR(NLW_mem_reg_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_SBITERR_UNCONNECTED),
        .WEA(bs),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_10__0
       (.I0(mem_reg_132[2]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_59__0_n_0),
        .O(ba[2]));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_11__0
       (.I0(mem_reg_132[1]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_60__0_n_0),
        .O(ba[1]));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_12__0
       (.I0(mem_reg_132[0]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_61__0_n_0),
        .O(ba[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_13__0
       (.I0(mem_reg_137[31]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_62__0_n_0),
        .O(bd[31]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_14__0
       (.I0(mem_reg_137[30]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_63__0_n_0),
        .O(bd[30]));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_15__0
       (.I0(mem_reg_137[29]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_64__0_n_0),
        .O(bd[29]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_16__0
       (.I0(mem_reg_137[28]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_65__0_n_0),
        .O(bd[28]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_17__0
       (.I0(mem_reg_137[27]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_66__0_n_0),
        .O(bd[27]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_18__0
       (.I0(mem_reg_137[26]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_67__0_n_0),
        .O(bd[26]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_19__0
       (.I0(mem_reg_137[25]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_68__0_n_0),
        .O(bd[25]));
  LUT5 #(
    .INIT(32'h00A0CCA0)) 
    mem_reg_i_1__6
       (.I0(mem_reg_i_49__0_n_0),
        .I1(mem_reg_136[3]),
        .I2(mem_reg_i_50__0_n_0),
        .I3(\banks[7].rr_reg[7]_0_sn_1 ),
        .I4(Q[3]),
        .O(mem_reg_i_1__6_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_20__0
       (.I0(mem_reg_137[24]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_69__0_n_0),
        .O(bd[24]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_21__0
       (.I0(mem_reg_137[23]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_70__0_n_0),
        .O(bd[23]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_22__0
       (.I0(mem_reg_137[22]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_71__0_n_0),
        .O(bd[22]));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_23__0
       (.I0(mem_reg_137[21]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_72__0_n_0),
        .O(bd[21]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_24__0
       (.I0(mem_reg_137[20]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_73__0_n_0),
        .O(bd[20]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_25__0
       (.I0(mem_reg_137[19]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_74__0_n_0),
        .O(bd[19]));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_26__0
       (.I0(mem_reg_137[18]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_75__0_n_0),
        .O(bd[18]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_27__0
       (.I0(mem_reg_137[17]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_76__0_n_0),
        .O(bd[17]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_28__0
       (.I0(mem_reg_137[16]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_77__0_n_0),
        .O(bd[16]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_29__0
       (.I0(mem_reg_137[15]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_78__0_n_0),
        .O(bd[15]));
  LUT5 #(
    .INIT(32'h000A330A)) 
    mem_reg_i_2__6
       (.I0(mem_reg_i_50__0_n_0),
        .I1(Q[3]),
        .I2(mem_reg_i_49__0_n_0),
        .I3(\banks[7].rr_reg[7]_0_sn_1 ),
        .I4(mem_reg_136[3]),
        .O(mem_reg_i_2__6_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_30__0
       (.I0(mem_reg_137[14]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_79__0_n_0),
        .O(bd[14]));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_31__0
       (.I0(mem_reg_137[13]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_80__0_n_0),
        .O(bd[13]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_32__0
       (.I0(mem_reg_137[12]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_81__0_n_0),
        .O(bd[12]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_33__0
       (.I0(mem_reg_137[11]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_82__0_n_0),
        .O(bd[11]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_34__0
       (.I0(mem_reg_137[10]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_83__0_n_0),
        .O(bd[10]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_35__0
       (.I0(mem_reg_137[9]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_84__0_n_0),
        .O(bd[9]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_36__0
       (.I0(mem_reg_137[8]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_85__0_n_0),
        .O(bd[8]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_37__0
       (.I0(mem_reg_137[7]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_86__0_n_0),
        .O(bd[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_38__0
       (.I0(mem_reg_137[6]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_87__0_n_0),
        .O(bd[6]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_39__0
       (.I0(mem_reg_137[5]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_88__0_n_0),
        .O(bd[5]));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_3__0
       (.I0(mem_reg_132[9]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_52__0_n_0),
        .O(ba[9]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_40__0
       (.I0(mem_reg_137[4]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_89__0_n_0),
        .O(bd[4]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_41__0
       (.I0(mem_reg_137[3]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_90__0_n_0),
        .O(bd[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_42__0
       (.I0(mem_reg_137[2]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_91__0_n_0),
        .O(bd[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_43__0
       (.I0(mem_reg_137[1]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_92__0_n_0),
        .O(bd[1]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_44__0
       (.I0(mem_reg_137[0]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_93__0_n_0),
        .O(bd[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_45__0
       (.I0(mem_reg_128[3]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_94__0_n_0),
        .O(bs[3]));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_46__0
       (.I0(mem_reg_128[2]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_95__0_n_0),
        .O(bs[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_47__0
       (.I0(mem_reg_128[1]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_96__0_n_0),
        .O(bs[1]));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_48__0
       (.I0(mem_reg_128[0]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_97__0_n_0),
        .O(bs[0]));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP PLACEMENT_OPT" *) 
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_49__0
       (.I0(mem_reg_136[2]),
        .I1(mem_reg_136[1]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_136[0]),
        .O(mem_reg_i_49__0_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_4__0
       (.I0(mem_reg_132[8]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_53__0_n_0),
        .O(ba[8]));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT5 #(
    .INIT(32'h50305F30)) 
    mem_reg_i_50__0
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(Q[0]),
        .O(mem_reg_i_50__0_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h88880000CCEF0000)) 
    mem_reg_i_51__0
       (.I0(\banks[7].rr_reg[7] [0]),
        .I1(\banks[7].rr_reg[7] [1]),
        .I2(\request[7]0 ),
        .I3(\request[7]039_out ),
        .I4(\request[7]044_out ),
        .I5(\request[7]041_out ),
        .O(\banks[7].rr_reg[7]_0_sn_1 ));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_52__0
       (.I0(mem_reg_133[9]),
        .I1(mem_reg_134[9]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_135[9]),
        .O(mem_reg_i_52__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_53__0
       (.I0(mem_reg_133[8]),
        .I1(mem_reg_134[8]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_135[8]),
        .O(mem_reg_i_53__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_54__0
       (.I0(mem_reg_133[7]),
        .I1(mem_reg_134[7]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_135[7]),
        .O(mem_reg_i_54__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_55__0
       (.I0(mem_reg_133[6]),
        .I1(mem_reg_134[6]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_135[6]),
        .O(mem_reg_i_55__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_56__0
       (.I0(mem_reg_133[5]),
        .I1(mem_reg_134[5]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_135[5]),
        .O(mem_reg_i_56__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_57__0
       (.I0(mem_reg_133[4]),
        .I1(mem_reg_134[4]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_135[4]),
        .O(mem_reg_i_57__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_58__0
       (.I0(mem_reg_133[3]),
        .I1(mem_reg_134[3]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_135[3]),
        .O(mem_reg_i_58__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_59__0
       (.I0(mem_reg_133[2]),
        .I1(mem_reg_134[2]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_135[2]),
        .O(mem_reg_i_59__0_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_5__0
       (.I0(mem_reg_132[7]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_54__0_n_0),
        .O(ba[7]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_60__0
       (.I0(mem_reg_133[1]),
        .I1(mem_reg_134[1]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_135[1]),
        .O(mem_reg_i_60__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_61__0
       (.I0(mem_reg_133[0]),
        .I1(mem_reg_134[0]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_135[0]),
        .O(mem_reg_i_61__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_62__0
       (.I0(mem_reg_138[31]),
        .I1(mem_reg_139[31]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[31]),
        .O(mem_reg_i_62__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_63__0
       (.I0(mem_reg_138[30]),
        .I1(mem_reg_139[30]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[30]),
        .O(mem_reg_i_63__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_64__0
       (.I0(mem_reg_138[29]),
        .I1(mem_reg_139[29]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[29]),
        .O(mem_reg_i_64__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_65__0
       (.I0(mem_reg_138[28]),
        .I1(mem_reg_139[28]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[28]),
        .O(mem_reg_i_65__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_66__0
       (.I0(mem_reg_138[27]),
        .I1(mem_reg_139[27]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[27]),
        .O(mem_reg_i_66__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_67__0
       (.I0(mem_reg_138[26]),
        .I1(mem_reg_139[26]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[26]),
        .O(mem_reg_i_67__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_68__0
       (.I0(mem_reg_138[25]),
        .I1(mem_reg_139[25]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[25]),
        .O(mem_reg_i_68__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_69__0
       (.I0(mem_reg_138[24]),
        .I1(mem_reg_139[24]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[24]),
        .O(mem_reg_i_69__0_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_6__0
       (.I0(mem_reg_132[6]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_55__0_n_0),
        .O(ba[6]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_70__0
       (.I0(mem_reg_138[23]),
        .I1(mem_reg_139[23]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[23]),
        .O(mem_reg_i_70__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_71__0
       (.I0(mem_reg_138[22]),
        .I1(mem_reg_139[22]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[22]),
        .O(mem_reg_i_71__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_72__0
       (.I0(mem_reg_138[21]),
        .I1(mem_reg_139[21]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[21]),
        .O(mem_reg_i_72__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_73__0
       (.I0(mem_reg_138[20]),
        .I1(mem_reg_139[20]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[20]),
        .O(mem_reg_i_73__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_74__0
       (.I0(mem_reg_138[19]),
        .I1(mem_reg_139[19]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[19]),
        .O(mem_reg_i_74__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_75__0
       (.I0(mem_reg_138[18]),
        .I1(mem_reg_139[18]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[18]),
        .O(mem_reg_i_75__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_76__0
       (.I0(mem_reg_138[17]),
        .I1(mem_reg_139[17]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[17]),
        .O(mem_reg_i_76__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_77__0
       (.I0(mem_reg_138[16]),
        .I1(mem_reg_139[16]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[16]),
        .O(mem_reg_i_77__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_78__0
       (.I0(mem_reg_138[15]),
        .I1(mem_reg_139[15]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[15]),
        .O(mem_reg_i_78__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_79__0
       (.I0(mem_reg_138[14]),
        .I1(mem_reg_139[14]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[14]),
        .O(mem_reg_i_79__0_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_7__0
       (.I0(mem_reg_132[5]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_56__0_n_0),
        .O(ba[5]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_80__0
       (.I0(mem_reg_138[13]),
        .I1(mem_reg_139[13]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[13]),
        .O(mem_reg_i_80__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_81__0
       (.I0(mem_reg_138[12]),
        .I1(mem_reg_139[12]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[12]),
        .O(mem_reg_i_81__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_82__0
       (.I0(mem_reg_138[11]),
        .I1(mem_reg_139[11]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[11]),
        .O(mem_reg_i_82__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_83__0
       (.I0(mem_reg_138[10]),
        .I1(mem_reg_139[10]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[10]),
        .O(mem_reg_i_83__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_84__0
       (.I0(mem_reg_138[9]),
        .I1(mem_reg_139[9]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[9]),
        .O(mem_reg_i_84__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_85__0
       (.I0(mem_reg_138[8]),
        .I1(mem_reg_139[8]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[8]),
        .O(mem_reg_i_85__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_86__0
       (.I0(mem_reg_138[7]),
        .I1(mem_reg_139[7]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[7]),
        .O(mem_reg_i_86__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_87__0
       (.I0(mem_reg_138[6]),
        .I1(mem_reg_139[6]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[6]),
        .O(mem_reg_i_87__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_88__0
       (.I0(mem_reg_138[5]),
        .I1(mem_reg_139[5]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[5]),
        .O(mem_reg_i_88__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_89__0
       (.I0(mem_reg_138[4]),
        .I1(mem_reg_139[4]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[4]),
        .O(mem_reg_i_89__0_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_8__0
       (.I0(mem_reg_132[4]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_57__0_n_0),
        .O(ba[4]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_90__0
       (.I0(mem_reg_138[3]),
        .I1(mem_reg_139[3]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[3]),
        .O(mem_reg_i_90__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_91__0
       (.I0(mem_reg_138[2]),
        .I1(mem_reg_139[2]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[2]),
        .O(mem_reg_i_91__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_92__0
       (.I0(mem_reg_138[1]),
        .I1(mem_reg_139[1]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[1]),
        .O(mem_reg_i_92__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_93__0
       (.I0(mem_reg_138[0]),
        .I1(mem_reg_139[0]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_140[0]),
        .O(mem_reg_i_93__0_n_0));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_94__0
       (.I0(mem_reg_129[3]),
        .I1(mem_reg_130[3]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_131[3]),
        .O(mem_reg_i_94__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_95__0
       (.I0(mem_reg_129[2]),
        .I1(mem_reg_130[2]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_131[2]),
        .O(mem_reg_i_95__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_96__0
       (.I0(mem_reg_129[1]),
        .I1(mem_reg_130[1]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_131[1]),
        .O(mem_reg_i_96__0_n_0));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    mem_reg_i_97__0
       (.I0(mem_reg_129[0]),
        .I1(mem_reg_130[0]),
        .I2(mem_reg_i_98__0_n_0),
        .I3(mem_reg_i_99_n_0),
        .I4(mem_reg_131[0]),
        .O(mem_reg_i_97__0_n_0));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h00FAF03232FAF232)) 
    mem_reg_i_98__0
       (.I0(\request[7]039_out ),
        .I1(\request[7]0 ),
        .I2(\request[7]041_out ),
        .I3(\banks[7].rr_reg[7] [1]),
        .I4(\banks[7].rr_reg[7] [0]),
        .I5(\request[7]044_out ),
        .O(mem_reg_i_98__0_n_0));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT6 #(
    .INIT(64'h4F554FDF44004CCC)) 
    mem_reg_i_99
       (.I0(\banks[7].rr_reg[7] [0]),
        .I1(\request[7]041_out ),
        .I2(\request[7]044_out ),
        .I3(\banks[7].rr_reg[7] [1]),
        .I4(\request[7]039_out ),
        .I5(\request[7]0 ),
        .O(mem_reg_i_99_n_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_9__0
       (.I0(mem_reg_132[3]),
        .I1(\banks[7].rr_reg[7]_0_sn_1 ),
        .I2(mem_reg_i_58__0_n_0),
        .O(ba[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][0]_i_3 
       (.I0(\br[7]__0 [0]),
        .I1(rdata[0]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [0]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [0]),
        .O(mem_reg_96));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][10]_i_3 
       (.I0(\br[7]__0 [10]),
        .I1(rdata[10]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [10]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [10]),
        .O(mem_reg_106));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][11]_i_3 
       (.I0(\br[7]__0 [11]),
        .I1(rdata[11]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [11]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [11]),
        .O(mem_reg_107));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][12]_i_3 
       (.I0(\br[7]__0 [12]),
        .I1(rdata[12]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [12]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [12]),
        .O(mem_reg_108));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][13]_i_3 
       (.I0(\br[7]__0 [13]),
        .I1(rdata[13]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [13]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [13]),
        .O(mem_reg_109));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][14]_i_3 
       (.I0(\br[7]__0 [14]),
        .I1(rdata[14]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [14]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [14]),
        .O(mem_reg_110));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][15]_i_3 
       (.I0(\br[7]__0 [15]),
        .I1(rdata[15]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [15]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [15]),
        .O(mem_reg_111));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][16]_i_3 
       (.I0(\br[7]__0 [16]),
        .I1(rdata[16]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [16]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [16]),
        .O(mem_reg_112));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][17]_i_3 
       (.I0(\br[7]__0 [17]),
        .I1(rdata[17]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [17]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [17]),
        .O(mem_reg_113));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][18]_i_3 
       (.I0(\br[7]__0 [18]),
        .I1(rdata[18]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [18]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [18]),
        .O(mem_reg_114));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][19]_i_3 
       (.I0(\br[7]__0 [19]),
        .I1(rdata[19]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [19]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [19]),
        .O(mem_reg_115));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][1]_i_3 
       (.I0(\br[7]__0 [1]),
        .I1(rdata[1]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [1]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [1]),
        .O(mem_reg_97));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][20]_i_3 
       (.I0(\br[7]__0 [20]),
        .I1(rdata[20]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [20]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [20]),
        .O(mem_reg_116));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][21]_i_3 
       (.I0(\br[7]__0 [21]),
        .I1(rdata[21]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [21]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [21]),
        .O(mem_reg_117));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][22]_i_3 
       (.I0(\br[7]__0 [22]),
        .I1(rdata[22]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [22]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [22]),
        .O(mem_reg_118));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][23]_i_3 
       (.I0(\br[7]__0 [23]),
        .I1(rdata[23]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [23]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [23]),
        .O(mem_reg_119));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][24]_i_3 
       (.I0(\br[7]__0 [24]),
        .I1(rdata[24]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [24]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [24]),
        .O(mem_reg_120));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][25]_i_3 
       (.I0(\br[7]__0 [25]),
        .I1(rdata[25]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [25]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [25]),
        .O(mem_reg_121));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][26]_i_3 
       (.I0(\br[7]__0 [26]),
        .I1(rdata[26]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [26]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [26]),
        .O(mem_reg_122));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][27]_i_3 
       (.I0(\br[7]__0 [27]),
        .I1(rdata[27]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [27]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [27]),
        .O(mem_reg_123));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][28]_i_3 
       (.I0(\br[7]__0 [28]),
        .I1(rdata[28]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [28]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [28]),
        .O(mem_reg_124));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][29]_i_3 
       (.I0(\br[7]__0 [29]),
        .I1(rdata[29]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [29]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [29]),
        .O(mem_reg_125));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][2]_i_3 
       (.I0(\br[7]__0 [2]),
        .I1(rdata[2]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [2]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [2]),
        .O(mem_reg_98));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][30]_i_3 
       (.I0(\br[7]__0 [30]),
        .I1(rdata[30]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [30]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [30]),
        .O(mem_reg_126));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][31]_i_4 
       (.I0(\br[7]__0 [31]),
        .I1(rdata[31]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [31]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [31]),
        .O(mem_reg_127));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][3]_i_3 
       (.I0(\br[7]__0 [3]),
        .I1(rdata[3]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [3]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [3]),
        .O(mem_reg_99));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][4]_i_3 
       (.I0(\br[7]__0 [4]),
        .I1(rdata[4]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [4]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [4]),
        .O(mem_reg_100));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][5]_i_3 
       (.I0(\br[7]__0 [5]),
        .I1(rdata[5]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [5]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [5]),
        .O(mem_reg_101));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][6]_i_3 
       (.I0(\br[7]__0 [6]),
        .I1(rdata[6]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [6]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [6]),
        .O(mem_reg_102));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][7]_i_3 
       (.I0(\br[7]__0 [7]),
        .I1(rdata[7]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [7]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [7]),
        .O(mem_reg_103));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][8]_i_3 
       (.I0(\br[7]__0 [8]),
        .I1(rdata[8]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [8]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [8]),
        .O(mem_reg_104));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0][9]_i_3 
       (.I0(\br[7]__0 [9]),
        .I1(rdata[9]),
        .I2(\rdata_reg[0][0] [1]),
        .I3(\rdata_reg[3][31] [9]),
        .I4(\rdata_reg[0][0] [0]),
        .I5(\rdata_reg[3][31]_0 [9]),
        .O(mem_reg_105));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][0]_i_3 
       (.I0(\br[7]__0 [0]),
        .I1(rdata[0]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [0]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [0]),
        .O(mem_reg_64));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][10]_i_3 
       (.I0(\br[7]__0 [10]),
        .I1(rdata[10]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [10]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [10]),
        .O(mem_reg_74));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][11]_i_3 
       (.I0(\br[7]__0 [11]),
        .I1(rdata[11]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [11]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [11]),
        .O(mem_reg_75));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][12]_i_3 
       (.I0(\br[7]__0 [12]),
        .I1(rdata[12]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [12]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [12]),
        .O(mem_reg_76));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][13]_i_3 
       (.I0(\br[7]__0 [13]),
        .I1(rdata[13]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [13]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [13]),
        .O(mem_reg_77));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][14]_i_3 
       (.I0(\br[7]__0 [14]),
        .I1(rdata[14]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [14]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [14]),
        .O(mem_reg_78));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][15]_i_3 
       (.I0(\br[7]__0 [15]),
        .I1(rdata[15]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [15]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [15]),
        .O(mem_reg_79));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][16]_i_3 
       (.I0(\br[7]__0 [16]),
        .I1(rdata[16]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [16]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [16]),
        .O(mem_reg_80));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][17]_i_3 
       (.I0(\br[7]__0 [17]),
        .I1(rdata[17]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [17]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [17]),
        .O(mem_reg_81));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][18]_i_3 
       (.I0(\br[7]__0 [18]),
        .I1(rdata[18]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [18]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [18]),
        .O(mem_reg_82));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][19]_i_3 
       (.I0(\br[7]__0 [19]),
        .I1(rdata[19]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [19]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [19]),
        .O(mem_reg_83));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][1]_i_3 
       (.I0(\br[7]__0 [1]),
        .I1(rdata[1]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [1]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [1]),
        .O(mem_reg_65));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][20]_i_3 
       (.I0(\br[7]__0 [20]),
        .I1(rdata[20]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [20]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [20]),
        .O(mem_reg_84));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][21]_i_3 
       (.I0(\br[7]__0 [21]),
        .I1(rdata[21]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [21]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [21]),
        .O(mem_reg_85));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][22]_i_3 
       (.I0(\br[7]__0 [22]),
        .I1(rdata[22]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [22]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [22]),
        .O(mem_reg_86));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][23]_i_3 
       (.I0(\br[7]__0 [23]),
        .I1(rdata[23]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [23]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [23]),
        .O(mem_reg_87));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][24]_i_3 
       (.I0(\br[7]__0 [24]),
        .I1(rdata[24]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [24]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [24]),
        .O(mem_reg_88));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][25]_i_3 
       (.I0(\br[7]__0 [25]),
        .I1(rdata[25]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [25]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [25]),
        .O(mem_reg_89));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][26]_i_3 
       (.I0(\br[7]__0 [26]),
        .I1(rdata[26]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [26]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [26]),
        .O(mem_reg_90));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][27]_i_3 
       (.I0(\br[7]__0 [27]),
        .I1(rdata[27]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [27]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [27]),
        .O(mem_reg_91));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][28]_i_3 
       (.I0(\br[7]__0 [28]),
        .I1(rdata[28]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [28]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [28]),
        .O(mem_reg_92));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][29]_i_3 
       (.I0(\br[7]__0 [29]),
        .I1(rdata[29]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [29]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [29]),
        .O(mem_reg_93));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][2]_i_3 
       (.I0(\br[7]__0 [2]),
        .I1(rdata[2]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [2]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [2]),
        .O(mem_reg_66));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][30]_i_3 
       (.I0(\br[7]__0 [30]),
        .I1(rdata[30]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [30]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [30]),
        .O(mem_reg_94));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][31]_i_4 
       (.I0(\br[7]__0 [31]),
        .I1(rdata[31]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [31]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [31]),
        .O(mem_reg_95));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][3]_i_3 
       (.I0(\br[7]__0 [3]),
        .I1(rdata[3]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [3]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [3]),
        .O(mem_reg_67));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][4]_i_3 
       (.I0(\br[7]__0 [4]),
        .I1(rdata[4]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [4]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [4]),
        .O(mem_reg_68));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][5]_i_3 
       (.I0(\br[7]__0 [5]),
        .I1(rdata[5]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [5]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [5]),
        .O(mem_reg_69));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][6]_i_3 
       (.I0(\br[7]__0 [6]),
        .I1(rdata[6]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [6]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [6]),
        .O(mem_reg_70));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][7]_i_3 
       (.I0(\br[7]__0 [7]),
        .I1(rdata[7]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [7]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [7]),
        .O(mem_reg_71));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][8]_i_3 
       (.I0(\br[7]__0 [8]),
        .I1(rdata[8]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [8]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [8]),
        .O(mem_reg_72));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[1][9]_i_3 
       (.I0(\br[7]__0 [9]),
        .I1(rdata[9]),
        .I2(\rdata_reg[1][0] [1]),
        .I3(\rdata_reg[3][31] [9]),
        .I4(\rdata_reg[1][0] [0]),
        .I5(\rdata_reg[3][31]_0 [9]),
        .O(mem_reg_73));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][0]_i_3 
       (.I0(\br[7]__0 [0]),
        .I1(rdata[0]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [0]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [0]),
        .O(mem_reg_32));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][10]_i_3 
       (.I0(\br[7]__0 [10]),
        .I1(rdata[10]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [10]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [10]),
        .O(mem_reg_42));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][11]_i_3 
       (.I0(\br[7]__0 [11]),
        .I1(rdata[11]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [11]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [11]),
        .O(mem_reg_43));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][12]_i_3 
       (.I0(\br[7]__0 [12]),
        .I1(rdata[12]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [12]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [12]),
        .O(mem_reg_44));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][13]_i_3 
       (.I0(\br[7]__0 [13]),
        .I1(rdata[13]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [13]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [13]),
        .O(mem_reg_45));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][14]_i_3 
       (.I0(\br[7]__0 [14]),
        .I1(rdata[14]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [14]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [14]),
        .O(mem_reg_46));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][15]_i_3 
       (.I0(\br[7]__0 [15]),
        .I1(rdata[15]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [15]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [15]),
        .O(mem_reg_47));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][16]_i_3 
       (.I0(\br[7]__0 [16]),
        .I1(rdata[16]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [16]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [16]),
        .O(mem_reg_48));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][17]_i_3 
       (.I0(\br[7]__0 [17]),
        .I1(rdata[17]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [17]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [17]),
        .O(mem_reg_49));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][18]_i_3 
       (.I0(\br[7]__0 [18]),
        .I1(rdata[18]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [18]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [18]),
        .O(mem_reg_50));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][19]_i_3 
       (.I0(\br[7]__0 [19]),
        .I1(rdata[19]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [19]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [19]),
        .O(mem_reg_51));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][1]_i_3 
       (.I0(\br[7]__0 [1]),
        .I1(rdata[1]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [1]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [1]),
        .O(mem_reg_33));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][20]_i_3 
       (.I0(\br[7]__0 [20]),
        .I1(rdata[20]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [20]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [20]),
        .O(mem_reg_52));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][21]_i_3 
       (.I0(\br[7]__0 [21]),
        .I1(rdata[21]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [21]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [21]),
        .O(mem_reg_53));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][22]_i_3 
       (.I0(\br[7]__0 [22]),
        .I1(rdata[22]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [22]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [22]),
        .O(mem_reg_54));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][23]_i_3 
       (.I0(\br[7]__0 [23]),
        .I1(rdata[23]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [23]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [23]),
        .O(mem_reg_55));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][24]_i_3 
       (.I0(\br[7]__0 [24]),
        .I1(rdata[24]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [24]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [24]),
        .O(mem_reg_56));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][25]_i_3 
       (.I0(\br[7]__0 [25]),
        .I1(rdata[25]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [25]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [25]),
        .O(mem_reg_57));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][26]_i_3 
       (.I0(\br[7]__0 [26]),
        .I1(rdata[26]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [26]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [26]),
        .O(mem_reg_58));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][27]_i_3 
       (.I0(\br[7]__0 [27]),
        .I1(rdata[27]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [27]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [27]),
        .O(mem_reg_59));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][28]_i_3 
       (.I0(\br[7]__0 [28]),
        .I1(rdata[28]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [28]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [28]),
        .O(mem_reg_60));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][29]_i_3 
       (.I0(\br[7]__0 [29]),
        .I1(rdata[29]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [29]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [29]),
        .O(mem_reg_61));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][2]_i_3 
       (.I0(\br[7]__0 [2]),
        .I1(rdata[2]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [2]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [2]),
        .O(mem_reg_34));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][30]_i_3 
       (.I0(\br[7]__0 [30]),
        .I1(rdata[30]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [30]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [30]),
        .O(mem_reg_62));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][31]_i_4 
       (.I0(\br[7]__0 [31]),
        .I1(rdata[31]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [31]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [31]),
        .O(mem_reg_63));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][3]_i_3 
       (.I0(\br[7]__0 [3]),
        .I1(rdata[3]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [3]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [3]),
        .O(mem_reg_35));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][4]_i_3 
       (.I0(\br[7]__0 [4]),
        .I1(rdata[4]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [4]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [4]),
        .O(mem_reg_36));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][5]_i_3 
       (.I0(\br[7]__0 [5]),
        .I1(rdata[5]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [5]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [5]),
        .O(mem_reg_37));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][6]_i_3 
       (.I0(\br[7]__0 [6]),
        .I1(rdata[6]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [6]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [6]),
        .O(mem_reg_38));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][7]_i_3 
       (.I0(\br[7]__0 [7]),
        .I1(rdata[7]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [7]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [7]),
        .O(mem_reg_39));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][8]_i_3 
       (.I0(\br[7]__0 [8]),
        .I1(rdata[8]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [8]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [8]),
        .O(mem_reg_40));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[2][9]_i_3 
       (.I0(\br[7]__0 [9]),
        .I1(rdata[9]),
        .I2(\rdata_reg[2][0] [1]),
        .I3(\rdata_reg[3][31] [9]),
        .I4(\rdata_reg[2][0] [0]),
        .I5(\rdata_reg[3][31]_0 [9]),
        .O(mem_reg_41));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][0]_i_3 
       (.I0(\br[7]__0 [0]),
        .I1(rdata[0]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [0]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [0]),
        .O(mem_reg_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][10]_i_3 
       (.I0(\br[7]__0 [10]),
        .I1(rdata[10]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [10]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [10]),
        .O(mem_reg_10));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][11]_i_3 
       (.I0(\br[7]__0 [11]),
        .I1(rdata[11]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [11]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [11]),
        .O(mem_reg_11));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][12]_i_3 
       (.I0(\br[7]__0 [12]),
        .I1(rdata[12]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [12]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [12]),
        .O(mem_reg_12));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][13]_i_3 
       (.I0(\br[7]__0 [13]),
        .I1(rdata[13]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [13]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [13]),
        .O(mem_reg_13));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][14]_i_3 
       (.I0(\br[7]__0 [14]),
        .I1(rdata[14]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [14]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [14]),
        .O(mem_reg_14));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][15]_i_3 
       (.I0(\br[7]__0 [15]),
        .I1(rdata[15]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [15]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [15]),
        .O(mem_reg_15));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][16]_i_3 
       (.I0(\br[7]__0 [16]),
        .I1(rdata[16]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [16]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [16]),
        .O(mem_reg_16));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][17]_i_3 
       (.I0(\br[7]__0 [17]),
        .I1(rdata[17]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [17]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [17]),
        .O(mem_reg_17));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][18]_i_3 
       (.I0(\br[7]__0 [18]),
        .I1(rdata[18]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [18]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [18]),
        .O(mem_reg_18));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][19]_i_3 
       (.I0(\br[7]__0 [19]),
        .I1(rdata[19]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [19]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [19]),
        .O(mem_reg_19));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][1]_i_3 
       (.I0(\br[7]__0 [1]),
        .I1(rdata[1]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [1]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [1]),
        .O(mem_reg_1));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][20]_i_3 
       (.I0(\br[7]__0 [20]),
        .I1(rdata[20]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [20]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [20]),
        .O(mem_reg_20));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][21]_i_3 
       (.I0(\br[7]__0 [21]),
        .I1(rdata[21]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [21]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [21]),
        .O(mem_reg_21));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][22]_i_3 
       (.I0(\br[7]__0 [22]),
        .I1(rdata[22]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [22]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [22]),
        .O(mem_reg_22));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][23]_i_3 
       (.I0(\br[7]__0 [23]),
        .I1(rdata[23]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [23]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [23]),
        .O(mem_reg_23));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][24]_i_3 
       (.I0(\br[7]__0 [24]),
        .I1(rdata[24]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [24]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [24]),
        .O(mem_reg_24));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][25]_i_3 
       (.I0(\br[7]__0 [25]),
        .I1(rdata[25]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [25]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [25]),
        .O(mem_reg_25));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][26]_i_3 
       (.I0(\br[7]__0 [26]),
        .I1(rdata[26]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [26]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [26]),
        .O(mem_reg_26));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][27]_i_3 
       (.I0(\br[7]__0 [27]),
        .I1(rdata[27]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [27]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [27]),
        .O(mem_reg_27));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][28]_i_3 
       (.I0(\br[7]__0 [28]),
        .I1(rdata[28]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [28]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [28]),
        .O(mem_reg_28));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][29]_i_3 
       (.I0(\br[7]__0 [29]),
        .I1(rdata[29]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [29]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [29]),
        .O(mem_reg_29));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][2]_i_3 
       (.I0(\br[7]__0 [2]),
        .I1(rdata[2]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [2]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [2]),
        .O(mem_reg_2));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][30]_i_3 
       (.I0(\br[7]__0 [30]),
        .I1(rdata[30]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [30]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [30]),
        .O(mem_reg_30));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][31]_i_4 
       (.I0(\br[7]__0 [31]),
        .I1(rdata[31]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [31]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [31]),
        .O(mem_reg_31));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][3]_i_3 
       (.I0(\br[7]__0 [3]),
        .I1(rdata[3]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [3]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [3]),
        .O(mem_reg_3));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][4]_i_3 
       (.I0(\br[7]__0 [4]),
        .I1(rdata[4]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [4]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [4]),
        .O(mem_reg_4));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][5]_i_3 
       (.I0(\br[7]__0 [5]),
        .I1(rdata[5]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [5]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [5]),
        .O(mem_reg_5));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][6]_i_3 
       (.I0(\br[7]__0 [6]),
        .I1(rdata[6]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [6]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [6]),
        .O(mem_reg_6));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][7]_i_3 
       (.I0(\br[7]__0 [7]),
        .I1(rdata[7]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [7]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [7]),
        .O(mem_reg_7));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][8]_i_3 
       (.I0(\br[7]__0 [8]),
        .I1(rdata[8]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [8]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [8]),
        .O(mem_reg_8));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[3][9]_i_3 
       (.I0(\br[7]__0 [9]),
        .I1(rdata[9]),
        .I2(\rdata_reg[3][0] [1]),
        .I3(\rdata_reg[3][31] [9]),
        .I4(\rdata_reg[3][0] [0]),
        .I5(\rdata_reg[3][31]_0 [9]),
        .O(mem_reg_9));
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
