/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : R-2020.09-SP2
// Date      : Thu May  7 12:22:52 2026
/////////////////////////////////////////////////////////////


module NeuralNetCont ( clk, rst, Learn, Classify, En, LoadWeights, 
        RotateWeights );
  input clk, rst, Learn, Classify;
  output En, LoadWeights, RotateWeights;
  wire   n1, n4, n5, n8, n9, n10, n11, n2, n3, n6, n7, n12, n13;
  wire   [2:0] CUR_ST;
  wire   [2:0] CNT_OUT;
  wire   [1:0] NEXT_ST;
  wire   [2:0] CNT_IN;

  aoim31d1 U4 ( .B1(CNT_OUT[0]), .B2(CNT_OUT[1]), .B3(n6), .A(RotateWeights), 
        .ZN(n1) );
  aor31d1 U9 ( .B1(CUR_ST[0]), .B2(n13), .B3(n5), .A(NEXT_ST[0]), .Z(
        LoadWeights) );
  oai21d1 U14 ( .B1(n8), .B2(n6), .A(n10), .ZN(CNT_IN[2]) );
  aoim21d1 U17 ( .B1(CNT_OUT[1]), .B2(n2), .A(CNT_IN[0]), .ZN(n8) );
  xr02d1 U19 ( .A1(CNT_OUT[0]), .A2(CNT_OUT[1]), .Z(n9) );
  nd04d1 U7 ( .A1(Classify), .A2(CUR_ST[0]), .A3(n5), .A4(n12), .ZN(n4) );
  an02d1 U10 ( .A1(Learn), .A2(n5), .Z(NEXT_ST[0]) );
  nd04d1 U15 ( .A1(CNT_OUT[0]), .A2(CNT_OUT[1]), .A3(n11), .A4(n6), .ZN(n10)
         );
  an02d1 U18 ( .A1(n9), .A2(n11), .Z(CNT_IN[1]) );
  dfcrq1 \CNT_OUT_reg[2]  ( .D(CNT_IN[2]), .CP(clk), .CDN(n7), .Q(CNT_OUT[2])
         );
  dfcrq1 \CNT_OUT_reg[0]  ( .D(CNT_IN[0]), .CP(clk), .CDN(n7), .Q(CNT_OUT[0])
         );
  dfcrq1 \CNT_OUT_reg[1]  ( .D(CNT_IN[1]), .CP(clk), .CDN(n7), .Q(CNT_OUT[1])
         );
  dfcrq1 RotateWeights_reg ( .D(n3), .CP(clk), .CDN(n7), .Q(RotateWeights) );
  dfcrq1 \CUR_ST_reg[0]  ( .D(NEXT_ST[0]), .CP(clk), .CDN(n7), .Q(CUR_ST[0])
         );
  dfcrq1 \CUR_ST_reg[1]  ( .D(NEXT_ST[1]), .CP(clk), .CDN(n7), .Q(CUR_ST[1])
         );
  dfcrq1 \CUR_ST_reg[2]  ( .D(1'b0), .CP(clk), .CDN(n7), .Q(CUR_ST[2]) );
  nr02d1 U3 ( .A1(n8), .A2(n9), .ZN(En) );
  inv0d0 U5 ( .I(n11), .ZN(n2) );
  nr02d1 U6 ( .A1(CUR_ST[1]), .A2(CUR_ST[2]), .ZN(n5) );
  inv0d0 U8 ( .I(Classify), .ZN(n13) );
  nr13d1 U11 ( .A1(CUR_ST[1]), .A2(CUR_ST[0]), .A3(CUR_ST[2]), .ZN(n11) );
  nr02d1 U12 ( .A1(n2), .A2(CNT_OUT[0]), .ZN(CNT_IN[0]) );
  nd02d1 U13 ( .A1(n2), .A2(n4), .ZN(NEXT_ST[1]) );
  inv0d0 U16 ( .I(Learn), .ZN(n12) );
  inv0d0 U20 ( .I(CNT_OUT[2]), .ZN(n6) );
  inv0d0 U21 ( .I(n1), .ZN(n3) );
  inv0d0 U22 ( .I(rst), .ZN(n7) );
endmodule


module Weights ( clk, rst, LoadWeights, RotateWeights, InData, H1, H0, WA, WB
 );
  input [31:0] InData;
  output [31:0] H1;
  output [31:0] H0;
  output [31:0] WA;
  output [31:0] WB;
  input clk, rst, LoadWeights, RotateWeights;
  wire   \W[7][31] , \W[7][30] , \W[7][29] , \W[7][28] , \W[7][27] ,
         \W[7][26] , \W[7][25] , \W[7][24] , \W[7][23] , \W[7][22] ,
         \W[7][21] , \W[7][20] , \W[7][19] , \W[7][18] , \W[7][17] ,
         \W[7][16] , \W[7][15] , \W[7][14] , \W[7][13] , \W[7][12] ,
         \W[7][11] , \W[7][10] , \W[7][9] , \W[7][8] , \W[7][7] , \W[7][6] ,
         \W[7][5] , \W[7][4] , \W[7][3] , \W[7][2] , \W[7][1] , \W[7][0] ,
         \W[6][31] , \W[6][30] , \W[6][29] , \W[6][28] , \W[6][27] ,
         \W[6][26] , \W[6][25] , \W[6][24] , \W[6][23] , \W[6][22] ,
         \W[6][21] , \W[6][20] , \W[6][19] , \W[6][18] , \W[6][17] ,
         \W[6][16] , \W[6][15] , \W[6][14] , \W[6][13] , \W[6][12] ,
         \W[6][11] , \W[6][10] , \W[6][9] , \W[6][8] , \W[6][7] , \W[6][6] ,
         \W[6][5] , \W[6][4] , \W[6][3] , \W[6][2] , \W[6][1] , \W[6][0] ,
         \W[5][31] , \W[5][30] , \W[5][29] , \W[5][28] , \W[5][27] ,
         \W[5][26] , \W[5][25] , \W[5][24] , \W[5][23] , \W[5][22] ,
         \W[5][21] , \W[5][20] , \W[5][19] , \W[5][18] , \W[5][17] ,
         \W[5][16] , \W[5][15] , \W[5][14] , \W[5][13] , \W[5][12] ,
         \W[5][11] , \W[5][10] , \W[5][9] , \W[5][8] , \W[5][7] , \W[5][6] ,
         \W[5][5] , \W[5][4] , \W[5][3] , \W[5][2] , \W[5][1] , \W[5][0] ,
         \W[3][31] , \W[3][30] , \W[3][29] , \W[3][28] , \W[3][27] ,
         \W[3][26] , \W[3][25] , \W[3][24] , \W[3][23] , \W[3][22] ,
         \W[3][21] , \W[3][20] , \W[3][19] , \W[3][18] , \W[3][17] ,
         \W[3][16] , \W[3][15] , \W[3][14] , \W[3][13] , \W[3][12] ,
         \W[3][11] , \W[3][10] , \W[3][9] , \W[3][8] , \W[3][7] , \W[3][6] ,
         \W[3][5] , \W[3][4] , \W[3][3] , \W[3][2] , \W[3][1] , \W[3][0] ,
         \W[2][31] , \W[2][30] , \W[2][29] , \W[2][28] , \W[2][27] ,
         \W[2][26] , \W[2][25] , \W[2][24] , \W[2][23] , \W[2][22] ,
         \W[2][21] , \W[2][20] , \W[2][19] , \W[2][18] , \W[2][17] ,
         \W[2][16] , \W[2][15] , \W[2][14] , \W[2][13] , \W[2][12] ,
         \W[2][11] , \W[2][10] , \W[2][9] , \W[2][8] , \W[2][7] , \W[2][6] ,
         \W[2][5] , \W[2][4] , \W[2][3] , \W[2][2] , \W[2][1] , \W[2][0] ,
         \W[1][31] , \W[1][30] , \W[1][29] , \W[1][28] , \W[1][27] ,
         \W[1][26] , \W[1][25] , \W[1][24] , \W[1][23] , \W[1][22] ,
         \W[1][21] , \W[1][20] , \W[1][19] , \W[1][18] , \W[1][17] ,
         \W[1][16] , \W[1][15] , \W[1][14] , \W[1][13] , \W[1][12] ,
         \W[1][11] , \W[1][10] , \W[1][9] , \W[1][8] , \W[1][7] , \W[1][6] ,
         \W[1][5] , \W[1][4] , \W[1][3] , \W[1][2] , \W[1][1] , \W[1][0] , n3,
         n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32,
         n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46,
         n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60,
         n61, n62, n63, n64, n65, n66, n67, n68, n1, n2, n69, n70, n71, n72,
         n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86,
         n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114, n115, n116, n117, n118, n119, n120, n121, n122,
         n123, n124, n125, n126, n127, n128, n129, n130, n131, n132, n133,
         n134, n135, n136, n137, n138, n139, n140, n141, n142, n143, n144,
         n145, n146, n147, n148, n149, n150, n151, n152, n153, n154, n155,
         n156, n157, n158, n159, n160, n161, n162, n163, n164, n165;

  decrq1 \H_reg[1][31]  ( .D(InData[31]), .ENN(n149), .CP(clk), .CDN(n96), .Q(
        H1[31]) );
  decrq1 \H_reg[1][30]  ( .D(InData[30]), .ENN(n155), .CP(clk), .CDN(n96), .Q(
        H1[30]) );
  decrq1 \H_reg[1][29]  ( .D(InData[29]), .ENN(n155), .CP(clk), .CDN(n96), .Q(
        H1[29]) );
  decrq1 \H_reg[1][28]  ( .D(InData[28]), .ENN(n155), .CP(clk), .CDN(n96), .Q(
        H1[28]) );
  decrq1 \H_reg[1][27]  ( .D(InData[27]), .ENN(n155), .CP(clk), .CDN(n96), .Q(
        H1[27]) );
  decrq1 \H_reg[1][26]  ( .D(InData[26]), .ENN(n155), .CP(clk), .CDN(n96), .Q(
        H1[26]) );
  decrq1 \H_reg[1][25]  ( .D(InData[25]), .ENN(n155), .CP(clk), .CDN(n96), .Q(
        H1[25]) );
  decrq1 \H_reg[1][24]  ( .D(InData[24]), .ENN(n155), .CP(clk), .CDN(n95), .Q(
        H1[24]) );
  decrq1 \H_reg[1][23]  ( .D(InData[23]), .ENN(n155), .CP(clk), .CDN(n95), .Q(
        H1[23]) );
  decrq1 \H_reg[1][22]  ( .D(InData[22]), .ENN(n155), .CP(clk), .CDN(n95), .Q(
        H1[22]) );
  decrq1 \H_reg[1][21]  ( .D(InData[21]), .ENN(n154), .CP(clk), .CDN(n95), .Q(
        H1[21]) );
  decrq1 \H_reg[1][20]  ( .D(InData[20]), .ENN(n154), .CP(clk), .CDN(n95), .Q(
        H1[20]) );
  decrq1 \H_reg[1][19]  ( .D(InData[19]), .ENN(n154), .CP(clk), .CDN(n95), .Q(
        H1[19]) );
  decrq1 \H_reg[1][18]  ( .D(InData[18]), .ENN(n154), .CP(clk), .CDN(n95), .Q(
        H1[18]) );
  decrq1 \H_reg[1][17]  ( .D(InData[17]), .ENN(n154), .CP(clk), .CDN(n95), .Q(
        H1[17]) );
  decrq1 \H_reg[1][16]  ( .D(InData[16]), .ENN(n154), .CP(clk), .CDN(n95), .Q(
        H1[16]) );
  decrq1 \H_reg[1][15]  ( .D(InData[15]), .ENN(n154), .CP(clk), .CDN(n95), .Q(
        H1[15]) );
  decrq1 \H_reg[1][14]  ( .D(InData[14]), .ENN(n154), .CP(clk), .CDN(n95), .Q(
        H1[14]) );
  decrq1 \H_reg[1][13]  ( .D(InData[13]), .ENN(n154), .CP(clk), .CDN(n94), .Q(
        H1[13]) );
  decrq1 \H_reg[1][12]  ( .D(InData[12]), .ENN(n153), .CP(clk), .CDN(n94), .Q(
        H1[12]) );
  decrq1 \H_reg[1][11]  ( .D(InData[11]), .ENN(n153), .CP(clk), .CDN(n94), .Q(
        H1[11]) );
  decrq1 \H_reg[1][10]  ( .D(InData[10]), .ENN(n153), .CP(clk), .CDN(n94), .Q(
        H1[10]) );
  decrq1 \H_reg[1][9]  ( .D(InData[9]), .ENN(n153), .CP(clk), .CDN(n94), .Q(
        H1[9]) );
  decrq1 \H_reg[1][8]  ( .D(InData[8]), .ENN(n153), .CP(clk), .CDN(n94), .Q(
        H1[8]) );
  decrq1 \H_reg[1][7]  ( .D(InData[7]), .ENN(n153), .CP(clk), .CDN(n94), .Q(
        H1[7]) );
  decrq1 \H_reg[1][6]  ( .D(InData[6]), .ENN(n153), .CP(clk), .CDN(n94), .Q(
        H1[6]) );
  decrq1 \H_reg[1][5]  ( .D(InData[5]), .ENN(n153), .CP(clk), .CDN(n94), .Q(
        H1[5]) );
  decrq1 \H_reg[1][4]  ( .D(InData[4]), .ENN(n153), .CP(clk), .CDN(n94), .Q(
        H1[4]) );
  decrq1 \H_reg[1][3]  ( .D(InData[3]), .ENN(n152), .CP(clk), .CDN(n94), .Q(
        H1[3]) );
  decrq1 \H_reg[1][2]  ( .D(InData[2]), .ENN(n152), .CP(clk), .CDN(n93), .Q(
        H1[2]) );
  decrq1 \H_reg[1][1]  ( .D(InData[1]), .ENN(n152), .CP(clk), .CDN(n93), .Q(
        H1[1]) );
  decrq1 \H_reg[1][0]  ( .D(InData[0]), .ENN(n152), .CP(clk), .CDN(n93), .Q(
        H1[0]) );
  decrq1 \H_reg[0][31]  ( .D(H1[31]), .ENN(n152), .CP(clk), .CDN(n93), .Q(
        H0[31]) );
  decrq1 \W_reg[6][31]  ( .D(\W[7][31] ), .ENN(n119), .CP(clk), .CDN(n93), .Q(
        \W[6][31] ) );
  decrq1 \W_reg[5][31]  ( .D(\W[6][31] ), .ENN(n119), .CP(clk), .CDN(n93), .Q(
        \W[5][31] ) );
  decrq1 \W_reg[4][31]  ( .D(\W[5][31] ), .ENN(n119), .CP(clk), .CDN(n93), .Q(
        WA[31]) );
  decrq1 \W_reg[2][31]  ( .D(\W[3][31] ), .ENN(n119), .CP(clk), .CDN(n93), .Q(
        \W[2][31] ) );
  decrq1 \W_reg[1][31]  ( .D(\W[2][31] ), .ENN(n119), .CP(clk), .CDN(n93), .Q(
        \W[1][31] ) );
  decrq1 \W_reg[0][31]  ( .D(\W[1][31] ), .ENN(n119), .CP(clk), .CDN(n93), .Q(
        WB[31]) );
  decrq1 \H_reg[0][30]  ( .D(H1[30]), .ENN(n152), .CP(clk), .CDN(n93), .Q(
        H0[30]) );
  decrq1 \W_reg[6][30]  ( .D(\W[7][30] ), .ENN(n120), .CP(clk), .CDN(n92), .Q(
        \W[6][30] ) );
  decrq1 \W_reg[5][30]  ( .D(\W[6][30] ), .ENN(n120), .CP(clk), .CDN(n92), .Q(
        \W[5][30] ) );
  decrq1 \W_reg[4][30]  ( .D(\W[5][30] ), .ENN(n120), .CP(clk), .CDN(n92), .Q(
        WA[30]) );
  decrq1 \W_reg[2][30]  ( .D(\W[3][30] ), .ENN(n120), .CP(clk), .CDN(n92), .Q(
        \W[2][30] ) );
  decrq1 \W_reg[1][30]  ( .D(\W[2][30] ), .ENN(n120), .CP(clk), .CDN(n92), .Q(
        \W[1][30] ) );
  decrq1 \W_reg[0][30]  ( .D(\W[1][30] ), .ENN(n120), .CP(clk), .CDN(n92), .Q(
        WB[30]) );
  decrq1 \H_reg[0][29]  ( .D(H1[29]), .ENN(n152), .CP(clk), .CDN(n92), .Q(
        H0[29]) );
  decrq1 \W_reg[6][29]  ( .D(\W[7][29] ), .ENN(n120), .CP(clk), .CDN(n92), .Q(
        \W[6][29] ) );
  decrq1 \W_reg[5][29]  ( .D(\W[6][29] ), .ENN(n120), .CP(clk), .CDN(n92), .Q(
        \W[5][29] ) );
  decrq1 \W_reg[4][29]  ( .D(\W[5][29] ), .ENN(n120), .CP(clk), .CDN(n92), .Q(
        WA[29]) );
  decrq1 \W_reg[2][29]  ( .D(\W[3][29] ), .ENN(n120), .CP(clk), .CDN(n92), .Q(
        \W[2][29] ) );
  decrq1 \W_reg[1][29]  ( .D(\W[2][29] ), .ENN(n120), .CP(clk), .CDN(n91), .Q(
        \W[1][29] ) );
  decrq1 \W_reg[0][29]  ( .D(\W[1][29] ), .ENN(n120), .CP(clk), .CDN(n91), .Q(
        WB[29]) );
  decrq1 \H_reg[0][28]  ( .D(H1[28]), .ENN(n152), .CP(clk), .CDN(n91), .Q(
        H0[28]) );
  decrq1 \W_reg[6][28]  ( .D(\W[7][28] ), .ENN(n120), .CP(clk), .CDN(n91), .Q(
        \W[6][28] ) );
  decrq1 \W_reg[5][28]  ( .D(\W[6][28] ), .ENN(n120), .CP(clk), .CDN(n91), .Q(
        \W[5][28] ) );
  decrq1 \W_reg[4][28]  ( .D(\W[5][28] ), .ENN(n121), .CP(clk), .CDN(n91), .Q(
        WA[28]) );
  decrq1 \W_reg[2][28]  ( .D(\W[3][28] ), .ENN(n121), .CP(clk), .CDN(n91), .Q(
        \W[2][28] ) );
  decrq1 \W_reg[1][28]  ( .D(\W[2][28] ), .ENN(n121), .CP(clk), .CDN(n91), .Q(
        \W[1][28] ) );
  decrq1 \W_reg[0][28]  ( .D(\W[1][28] ), .ENN(n121), .CP(clk), .CDN(n91), .Q(
        WB[28]) );
  decrq1 \H_reg[0][27]  ( .D(H1[27]), .ENN(n152), .CP(clk), .CDN(n91), .Q(
        H0[27]) );
  decrq1 \W_reg[6][27]  ( .D(\W[7][27] ), .ENN(n121), .CP(clk), .CDN(n91), .Q(
        \W[6][27] ) );
  decrq1 \W_reg[5][27]  ( .D(\W[6][27] ), .ENN(n121), .CP(clk), .CDN(n90), .Q(
        \W[5][27] ) );
  decrq1 \W_reg[4][27]  ( .D(\W[5][27] ), .ENN(n121), .CP(clk), .CDN(n90), .Q(
        WA[27]) );
  decrq1 \W_reg[2][27]  ( .D(\W[3][27] ), .ENN(n121), .CP(clk), .CDN(n90), .Q(
        \W[2][27] ) );
  decrq1 \W_reg[1][27]  ( .D(\W[2][27] ), .ENN(n121), .CP(clk), .CDN(n90), .Q(
        \W[1][27] ) );
  decrq1 \W_reg[0][27]  ( .D(\W[1][27] ), .ENN(n121), .CP(clk), .CDN(n90), .Q(
        WB[27]) );
  decrq1 \H_reg[0][26]  ( .D(H1[26]), .ENN(n151), .CP(clk), .CDN(n90), .Q(
        H0[26]) );
  decrq1 \W_reg[6][26]  ( .D(\W[7][26] ), .ENN(n121), .CP(clk), .CDN(n90), .Q(
        \W[6][26] ) );
  decrq1 \W_reg[5][26]  ( .D(\W[6][26] ), .ENN(n121), .CP(clk), .CDN(n90), .Q(
        \W[5][26] ) );
  decrq1 \W_reg[4][26]  ( .D(\W[5][26] ), .ENN(n121), .CP(clk), .CDN(n90), .Q(
        WA[26]) );
  decrq1 \W_reg[2][26]  ( .D(\W[3][26] ), .ENN(n121), .CP(clk), .CDN(n90), .Q(
        \W[2][26] ) );
  decrq1 \W_reg[1][26]  ( .D(\W[2][26] ), .ENN(n122), .CP(clk), .CDN(n90), .Q(
        \W[1][26] ) );
  decrq1 \W_reg[0][26]  ( .D(\W[1][26] ), .ENN(n122), .CP(clk), .CDN(n89), .Q(
        WB[26]) );
  decrq1 \H_reg[0][25]  ( .D(H1[25]), .ENN(n151), .CP(clk), .CDN(n89), .Q(
        H0[25]) );
  decrq1 \W_reg[6][25]  ( .D(\W[7][25] ), .ENN(n122), .CP(clk), .CDN(n89), .Q(
        \W[6][25] ) );
  decrq1 \W_reg[5][25]  ( .D(\W[6][25] ), .ENN(n122), .CP(clk), .CDN(n89), .Q(
        \W[5][25] ) );
  decrq1 \W_reg[4][25]  ( .D(\W[5][25] ), .ENN(n122), .CP(clk), .CDN(n89), .Q(
        WA[25]) );
  decrq1 \W_reg[2][25]  ( .D(\W[3][25] ), .ENN(n122), .CP(clk), .CDN(n89), .Q(
        \W[2][25] ) );
  decrq1 \W_reg[1][25]  ( .D(\W[2][25] ), .ENN(n122), .CP(clk), .CDN(n89), .Q(
        \W[1][25] ) );
  decrq1 \W_reg[0][25]  ( .D(\W[1][25] ), .ENN(n122), .CP(clk), .CDN(n89), .Q(
        WB[25]) );
  decrq1 \H_reg[0][24]  ( .D(H1[24]), .ENN(n151), .CP(clk), .CDN(n89), .Q(
        H0[24]) );
  decrq1 \W_reg[6][24]  ( .D(\W[7][24] ), .ENN(n122), .CP(clk), .CDN(n89), .Q(
        \W[6][24] ) );
  decrq1 \W_reg[5][24]  ( .D(\W[6][24] ), .ENN(n122), .CP(clk), .CDN(n89), .Q(
        \W[5][24] ) );
  decrq1 \W_reg[4][24]  ( .D(\W[5][24] ), .ENN(n122), .CP(clk), .CDN(n88), .Q(
        WA[24]) );
  decrq1 \W_reg[2][24]  ( .D(\W[3][24] ), .ENN(n122), .CP(clk), .CDN(n88), .Q(
        \W[2][24] ) );
  decrq1 \W_reg[1][24]  ( .D(\W[2][24] ), .ENN(n122), .CP(clk), .CDN(n88), .Q(
        \W[1][24] ) );
  decrq1 \W_reg[0][24]  ( .D(\W[1][24] ), .ENN(n122), .CP(clk), .CDN(n88), .Q(
        WB[24]) );
  decrq1 \H_reg[0][23]  ( .D(H1[23]), .ENN(n151), .CP(clk), .CDN(n88), .Q(
        H0[23]) );
  decrq1 \W_reg[6][23]  ( .D(\W[7][23] ), .ENN(n123), .CP(clk), .CDN(n88), .Q(
        \W[6][23] ) );
  decrq1 \W_reg[5][23]  ( .D(\W[6][23] ), .ENN(n123), .CP(clk), .CDN(n88), .Q(
        \W[5][23] ) );
  decrq1 \W_reg[4][23]  ( .D(\W[5][23] ), .ENN(n123), .CP(clk), .CDN(n88), .Q(
        WA[23]) );
  decrq1 \W_reg[2][23]  ( .D(\W[3][23] ), .ENN(n123), .CP(clk), .CDN(n88), .Q(
        \W[2][23] ) );
  decrq1 \W_reg[1][23]  ( .D(\W[2][23] ), .ENN(n123), .CP(clk), .CDN(n88), .Q(
        \W[1][23] ) );
  decrq1 \W_reg[0][23]  ( .D(\W[1][23] ), .ENN(n123), .CP(clk), .CDN(n88), .Q(
        WB[23]) );
  decrq1 \H_reg[0][22]  ( .D(H1[22]), .ENN(n151), .CP(clk), .CDN(n87), .Q(
        H0[22]) );
  decrq1 \W_reg[6][22]  ( .D(\W[7][22] ), .ENN(n123), .CP(clk), .CDN(n87), .Q(
        \W[6][22] ) );
  decrq1 \W_reg[5][22]  ( .D(\W[6][22] ), .ENN(n123), .CP(clk), .CDN(n87), .Q(
        \W[5][22] ) );
  decrq1 \W_reg[4][22]  ( .D(\W[5][22] ), .ENN(n123), .CP(clk), .CDN(n87), .Q(
        WA[22]) );
  decrq1 \W_reg[2][22]  ( .D(\W[3][22] ), .ENN(n123), .CP(clk), .CDN(n87), .Q(
        \W[2][22] ) );
  decrq1 \W_reg[1][22]  ( .D(\W[2][22] ), .ENN(n123), .CP(clk), .CDN(n87), .Q(
        \W[1][22] ) );
  decrq1 \W_reg[0][22]  ( .D(\W[1][22] ), .ENN(n123), .CP(clk), .CDN(n87), .Q(
        WB[22]) );
  decrq1 \H_reg[0][21]  ( .D(H1[21]), .ENN(n151), .CP(clk), .CDN(n87), .Q(
        H0[21]) );
  decrq1 \W_reg[6][21]  ( .D(\W[7][21] ), .ENN(n123), .CP(clk), .CDN(n87), .Q(
        \W[6][21] ) );
  decrq1 \W_reg[5][21]  ( .D(\W[6][21] ), .ENN(n123), .CP(clk), .CDN(n87), .Q(
        \W[5][21] ) );
  decrq1 \W_reg[4][21]  ( .D(\W[5][21] ), .ENN(n124), .CP(clk), .CDN(n87), .Q(
        WA[21]) );
  decrq1 \W_reg[2][21]  ( .D(\W[3][21] ), .ENN(n133), .CP(clk), .CDN(n86), .Q(
        \W[2][21] ) );
  decrq1 \W_reg[1][21]  ( .D(\W[2][21] ), .ENN(n133), .CP(clk), .CDN(n86), .Q(
        \W[1][21] ) );
  decrq1 \W_reg[0][21]  ( .D(\W[1][21] ), .ENN(n133), .CP(clk), .CDN(n86), .Q(
        WB[21]) );
  decrq1 \H_reg[0][20]  ( .D(H1[20]), .ENN(n151), .CP(clk), .CDN(n86), .Q(
        H0[20]) );
  decrq1 \W_reg[6][20]  ( .D(\W[7][20] ), .ENN(n132), .CP(clk), .CDN(n86), .Q(
        \W[6][20] ) );
  decrq1 \W_reg[5][20]  ( .D(\W[6][20] ), .ENN(n132), .CP(clk), .CDN(n86), .Q(
        \W[5][20] ) );
  decrq1 \W_reg[4][20]  ( .D(\W[5][20] ), .ENN(n132), .CP(clk), .CDN(n86), .Q(
        WA[20]) );
  decrq1 \W_reg[2][20]  ( .D(\W[3][20] ), .ENN(n132), .CP(clk), .CDN(n86), .Q(
        \W[2][20] ) );
  decrq1 \W_reg[1][20]  ( .D(\W[2][20] ), .ENN(n132), .CP(clk), .CDN(n86), .Q(
        \W[1][20] ) );
  decrq1 \W_reg[0][20]  ( .D(\W[1][20] ), .ENN(n132), .CP(clk), .CDN(n86), .Q(
        WB[20]) );
  decrq1 \H_reg[0][19]  ( .D(H1[19]), .ENN(n151), .CP(clk), .CDN(n86), .Q(
        H0[19]) );
  decrq1 \W_reg[6][19]  ( .D(\W[7][19] ), .ENN(n132), .CP(clk), .CDN(n85), .Q(
        \W[6][19] ) );
  decrq1 \W_reg[5][19]  ( .D(\W[6][19] ), .ENN(n132), .CP(clk), .CDN(n85), .Q(
        \W[5][19] ) );
  decrq1 \W_reg[4][19]  ( .D(\W[5][19] ), .ENN(n132), .CP(clk), .CDN(n85), .Q(
        WA[19]) );
  decrq1 \W_reg[2][19]  ( .D(\W[3][19] ), .ENN(n132), .CP(clk), .CDN(n85), .Q(
        \W[2][19] ) );
  decrq1 \W_reg[1][19]  ( .D(\W[2][19] ), .ENN(n132), .CP(clk), .CDN(n85), .Q(
        \W[1][19] ) );
  decrq1 \W_reg[0][19]  ( .D(\W[1][19] ), .ENN(n132), .CP(clk), .CDN(n85), .Q(
        WB[19]) );
  decrq1 \H_reg[0][18]  ( .D(H1[18]), .ENN(n151), .CP(clk), .CDN(n85), .Q(
        H0[18]) );
  decrq1 \W_reg[6][18]  ( .D(\W[7][18] ), .ENN(n132), .CP(clk), .CDN(n85), .Q(
        \W[6][18] ) );
  decrq1 \W_reg[5][18]  ( .D(\W[6][18] ), .ENN(n132), .CP(clk), .CDN(n85), .Q(
        \W[5][18] ) );
  decrq1 \W_reg[4][18]  ( .D(\W[5][18] ), .ENN(n131), .CP(clk), .CDN(n85), .Q(
        WA[18]) );
  decrq1 \W_reg[2][18]  ( .D(\W[3][18] ), .ENN(n131), .CP(clk), .CDN(n85), .Q(
        \W[2][18] ) );
  decrq1 \W_reg[1][18]  ( .D(\W[2][18] ), .ENN(n131), .CP(clk), .CDN(n84), .Q(
        \W[1][18] ) );
  decrq1 \W_reg[0][18]  ( .D(\W[1][18] ), .ENN(n131), .CP(clk), .CDN(n84), .Q(
        WB[18]) );
  decrq1 \H_reg[0][17]  ( .D(H1[17]), .ENN(n150), .CP(clk), .CDN(n84), .Q(
        H0[17]) );
  decrq1 \W_reg[6][17]  ( .D(\W[7][17] ), .ENN(n131), .CP(clk), .CDN(n84), .Q(
        \W[6][17] ) );
  decrq1 \W_reg[5][17]  ( .D(\W[6][17] ), .ENN(n131), .CP(clk), .CDN(n84), .Q(
        \W[5][17] ) );
  decrq1 \W_reg[4][17]  ( .D(\W[5][17] ), .ENN(n131), .CP(clk), .CDN(n84), .Q(
        WA[17]) );
  decrq1 \W_reg[2][17]  ( .D(\W[3][17] ), .ENN(n131), .CP(clk), .CDN(n84), .Q(
        \W[2][17] ) );
  decrq1 \W_reg[1][17]  ( .D(\W[2][17] ), .ENN(n131), .CP(clk), .CDN(n84), .Q(
        \W[1][17] ) );
  decrq1 \W_reg[0][17]  ( .D(\W[1][17] ), .ENN(n131), .CP(clk), .CDN(n84), .Q(
        WB[17]) );
  decrq1 \H_reg[0][16]  ( .D(H1[16]), .ENN(n150), .CP(clk), .CDN(n84), .Q(
        H0[16]) );
  decrq1 \W_reg[6][16]  ( .D(\W[7][16] ), .ENN(n131), .CP(clk), .CDN(n84), .Q(
        \W[6][16] ) );
  decrq1 \W_reg[5][16]  ( .D(\W[6][16] ), .ENN(n131), .CP(clk), .CDN(n83), .Q(
        \W[5][16] ) );
  decrq1 \W_reg[4][16]  ( .D(\W[5][16] ), .ENN(n131), .CP(clk), .CDN(n83), .Q(
        WA[16]) );
  decrq1 \W_reg[2][16]  ( .D(\W[3][16] ), .ENN(n131), .CP(clk), .CDN(n83), .Q(
        \W[2][16] ) );
  decrq1 \W_reg[1][16]  ( .D(\W[2][16] ), .ENN(n130), .CP(clk), .CDN(n83), .Q(
        \W[1][16] ) );
  decrq1 \W_reg[0][16]  ( .D(\W[1][16] ), .ENN(n130), .CP(clk), .CDN(n83), .Q(
        WB[16]) );
  decrq1 \H_reg[0][15]  ( .D(H1[15]), .ENN(n150), .CP(clk), .CDN(n83), .Q(
        H0[15]) );
  decrq1 \W_reg[6][15]  ( .D(\W[7][15] ), .ENN(n130), .CP(clk), .CDN(n83), .Q(
        \W[6][15] ) );
  decrq1 \W_reg[5][15]  ( .D(\W[6][15] ), .ENN(n130), .CP(clk), .CDN(n83), .Q(
        \W[5][15] ) );
  decrq1 \W_reg[4][15]  ( .D(\W[5][15] ), .ENN(n130), .CP(clk), .CDN(n83), .Q(
        WA[15]) );
  decrq1 \W_reg[2][15]  ( .D(\W[3][15] ), .ENN(n130), .CP(clk), .CDN(n83), .Q(
        \W[2][15] ) );
  decrq1 \W_reg[1][15]  ( .D(\W[2][15] ), .ENN(n130), .CP(clk), .CDN(n83), .Q(
        \W[1][15] ) );
  decrq1 \W_reg[0][15]  ( .D(\W[1][15] ), .ENN(n130), .CP(clk), .CDN(n82), .Q(
        WB[15]) );
  decrq1 \H_reg[0][14]  ( .D(H1[14]), .ENN(n150), .CP(clk), .CDN(n82), .Q(
        H0[14]) );
  decrq1 \W_reg[6][14]  ( .D(\W[7][14] ), .ENN(n130), .CP(clk), .CDN(n82), .Q(
        \W[6][14] ) );
  decrq1 \W_reg[5][14]  ( .D(\W[6][14] ), .ENN(n130), .CP(clk), .CDN(n82), .Q(
        \W[5][14] ) );
  decrq1 \W_reg[4][14]  ( .D(\W[5][14] ), .ENN(n130), .CP(clk), .CDN(n82), .Q(
        WA[14]) );
  decrq1 \W_reg[2][14]  ( .D(\W[3][14] ), .ENN(n130), .CP(clk), .CDN(n82), .Q(
        \W[2][14] ) );
  decrq1 \W_reg[1][14]  ( .D(\W[2][14] ), .ENN(n130), .CP(clk), .CDN(n82), .Q(
        \W[1][14] ) );
  decrq1 \W_reg[0][14]  ( .D(\W[1][14] ), .ENN(n130), .CP(clk), .CDN(n82), .Q(
        WB[14]) );
  decrq1 \H_reg[0][13]  ( .D(H1[13]), .ENN(n150), .CP(clk), .CDN(n82), .Q(
        H0[13]) );
  decrq1 \W_reg[6][13]  ( .D(\W[7][13] ), .ENN(n129), .CP(clk), .CDN(n82), .Q(
        \W[6][13] ) );
  decrq1 \W_reg[5][13]  ( .D(\W[6][13] ), .ENN(n129), .CP(clk), .CDN(n82), .Q(
        \W[5][13] ) );
  decrq1 \W_reg[4][13]  ( .D(\W[5][13] ), .ENN(n129), .CP(clk), .CDN(n81), .Q(
        WA[13]) );
  decrq1 \W_reg[2][13]  ( .D(\W[3][13] ), .ENN(n129), .CP(clk), .CDN(n81), .Q(
        \W[2][13] ) );
  decrq1 \W_reg[1][13]  ( .D(\W[2][13] ), .ENN(n129), .CP(clk), .CDN(n81), .Q(
        \W[1][13] ) );
  decrq1 \W_reg[0][13]  ( .D(\W[1][13] ), .ENN(n129), .CP(clk), .CDN(n81), .Q(
        WB[13]) );
  decrq1 \H_reg[0][12]  ( .D(H1[12]), .ENN(n150), .CP(clk), .CDN(n81), .Q(
        H0[12]) );
  decrq1 \W_reg[6][12]  ( .D(\W[7][12] ), .ENN(n129), .CP(clk), .CDN(n81), .Q(
        \W[6][12] ) );
  decrq1 \W_reg[5][12]  ( .D(\W[6][12] ), .ENN(n129), .CP(clk), .CDN(n81), .Q(
        \W[5][12] ) );
  decrq1 \W_reg[4][12]  ( .D(\W[5][12] ), .ENN(n129), .CP(clk), .CDN(n81), .Q(
        WA[12]) );
  decrq1 \W_reg[2][12]  ( .D(\W[3][12] ), .ENN(n129), .CP(clk), .CDN(n81), .Q(
        \W[2][12] ) );
  decrq1 \W_reg[1][12]  ( .D(\W[2][12] ), .ENN(n129), .CP(clk), .CDN(n81), .Q(
        \W[1][12] ) );
  decrq1 \W_reg[0][12]  ( .D(\W[1][12] ), .ENN(n129), .CP(clk), .CDN(n81), .Q(
        WB[12]) );
  decrq1 \H_reg[0][11]  ( .D(H1[11]), .ENN(n150), .CP(clk), .CDN(n80), .Q(
        H0[11]) );
  decrq1 \W_reg[6][11]  ( .D(\W[7][11] ), .ENN(n129), .CP(clk), .CDN(n80), .Q(
        \W[6][11] ) );
  decrq1 \W_reg[5][11]  ( .D(\W[6][11] ), .ENN(n129), .CP(clk), .CDN(n80), .Q(
        \W[5][11] ) );
  decrq1 \W_reg[4][11]  ( .D(\W[5][11] ), .ENN(n128), .CP(clk), .CDN(n80), .Q(
        WA[11]) );
  decrq1 \W_reg[2][11]  ( .D(\W[3][11] ), .ENN(n128), .CP(clk), .CDN(n80), .Q(
        \W[2][11] ) );
  decrq1 \W_reg[1][11]  ( .D(\W[2][11] ), .ENN(n128), .CP(clk), .CDN(n80), .Q(
        \W[1][11] ) );
  decrq1 \W_reg[0][11]  ( .D(\W[1][11] ), .ENN(n128), .CP(clk), .CDN(n80), .Q(
        WB[11]) );
  decrq1 \H_reg[0][10]  ( .D(H1[10]), .ENN(n150), .CP(clk), .CDN(n80), .Q(
        H0[10]) );
  decrq1 \W_reg[6][10]  ( .D(\W[7][10] ), .ENN(n128), .CP(clk), .CDN(n80), .Q(
        \W[6][10] ) );
  decrq1 \W_reg[5][10]  ( .D(\W[6][10] ), .ENN(n128), .CP(clk), .CDN(n80), .Q(
        \W[5][10] ) );
  decrq1 \W_reg[4][10]  ( .D(\W[5][10] ), .ENN(n128), .CP(clk), .CDN(n80), .Q(
        WA[10]) );
  decrq1 \W_reg[2][10]  ( .D(\W[3][10] ), .ENN(n128), .CP(clk), .CDN(n79), .Q(
        \W[2][10] ) );
  decrq1 \W_reg[1][10]  ( .D(\W[2][10] ), .ENN(n128), .CP(clk), .CDN(n79), .Q(
        \W[1][10] ) );
  decrq1 \W_reg[0][10]  ( .D(\W[1][10] ), .ENN(n128), .CP(clk), .CDN(n79), .Q(
        WB[10]) );
  decrq1 \H_reg[0][9]  ( .D(H1[9]), .ENN(n150), .CP(clk), .CDN(n79), .Q(H0[9])
         );
  decrq1 \W_reg[6][9]  ( .D(\W[7][9] ), .ENN(n128), .CP(clk), .CDN(n79), .Q(
        \W[6][9] ) );
  decrq1 \W_reg[5][9]  ( .D(\W[6][9] ), .ENN(n128), .CP(clk), .CDN(n79), .Q(
        \W[5][9] ) );
  decrq1 \W_reg[4][9]  ( .D(\W[5][9] ), .ENN(n128), .CP(clk), .CDN(n79), .Q(
        WA[9]) );
  decrq1 \W_reg[2][9]  ( .D(\W[3][9] ), .ENN(n127), .CP(clk), .CDN(n79), .Q(
        \W[2][9] ) );
  decrq1 \W_reg[1][9]  ( .D(\W[2][9] ), .ENN(n127), .CP(clk), .CDN(n79), .Q(
        \W[1][9] ) );
  decrq1 \W_reg[0][9]  ( .D(\W[1][9] ), .ENN(n127), .CP(clk), .CDN(n79), .Q(
        WB[9]) );
  decrq1 \H_reg[0][8]  ( .D(H1[8]), .ENN(n149), .CP(clk), .CDN(n79), .Q(H0[8])
         );
  decrq1 \W_reg[6][8]  ( .D(\W[7][8] ), .ENN(n127), .CP(clk), .CDN(n78), .Q(
        \W[6][8] ) );
  decrq1 \W_reg[5][8]  ( .D(\W[6][8] ), .ENN(n127), .CP(clk), .CDN(n78), .Q(
        \W[5][8] ) );
  decrq1 \W_reg[4][8]  ( .D(\W[5][8] ), .ENN(n127), .CP(clk), .CDN(n78), .Q(
        WA[8]) );
  decrq1 \W_reg[2][8]  ( .D(\W[3][8] ), .ENN(n127), .CP(clk), .CDN(n78), .Q(
        \W[2][8] ) );
  decrq1 \W_reg[1][8]  ( .D(\W[2][8] ), .ENN(n127), .CP(clk), .CDN(n78), .Q(
        \W[1][8] ) );
  decrq1 \W_reg[0][8]  ( .D(\W[1][8] ), .ENN(n127), .CP(clk), .CDN(n78), .Q(
        WB[8]) );
  decrq1 \H_reg[0][7]  ( .D(H1[7]), .ENN(n149), .CP(clk), .CDN(n78), .Q(H0[7])
         );
  decrq1 \W_reg[6][7]  ( .D(\W[7][7] ), .ENN(n127), .CP(clk), .CDN(n78), .Q(
        \W[6][7] ) );
  decrq1 \W_reg[5][7]  ( .D(\W[6][7] ), .ENN(n127), .CP(clk), .CDN(n78), .Q(
        \W[5][7] ) );
  decrq1 \W_reg[4][7]  ( .D(\W[5][7] ), .ENN(n127), .CP(clk), .CDN(n78), .Q(
        WA[7]) );
  decrq1 \W_reg[2][7]  ( .D(\W[3][7] ), .ENN(n127), .CP(clk), .CDN(n78), .Q(
        \W[2][7] ) );
  decrq1 \W_reg[1][7]  ( .D(\W[2][7] ), .ENN(n127), .CP(clk), .CDN(n77), .Q(
        \W[1][7] ) );
  decrq1 \W_reg[0][7]  ( .D(\W[1][7] ), .ENN(n126), .CP(clk), .CDN(n77), .Q(
        WB[7]) );
  decrq1 \H_reg[0][6]  ( .D(H1[6]), .ENN(n149), .CP(clk), .CDN(n77), .Q(H0[6])
         );
  decrq1 \W_reg[6][6]  ( .D(\W[7][6] ), .ENN(n126), .CP(clk), .CDN(n77), .Q(
        \W[6][6] ) );
  decrq1 \W_reg[5][6]  ( .D(\W[6][6] ), .ENN(n126), .CP(clk), .CDN(n77), .Q(
        \W[5][6] ) );
  decrq1 \W_reg[4][6]  ( .D(\W[5][6] ), .ENN(n126), .CP(clk), .CDN(n77), .Q(
        WA[6]) );
  decrq1 \W_reg[2][6]  ( .D(\W[3][6] ), .ENN(n126), .CP(clk), .CDN(n77), .Q(
        \W[2][6] ) );
  decrq1 \W_reg[1][6]  ( .D(\W[2][6] ), .ENN(n126), .CP(clk), .CDN(n77), .Q(
        \W[1][6] ) );
  decrq1 \W_reg[0][6]  ( .D(\W[1][6] ), .ENN(n126), .CP(clk), .CDN(n77), .Q(
        WB[6]) );
  decrq1 \H_reg[0][5]  ( .D(H1[5]), .ENN(n149), .CP(clk), .CDN(n77), .Q(H0[5])
         );
  decrq1 \W_reg[6][5]  ( .D(\W[7][5] ), .ENN(n126), .CP(clk), .CDN(n77), .Q(
        \W[6][5] ) );
  decrq1 \W_reg[5][5]  ( .D(\W[6][5] ), .ENN(n126), .CP(clk), .CDN(n76), .Q(
        \W[5][5] ) );
  decrq1 \W_reg[4][5]  ( .D(\W[5][5] ), .ENN(n126), .CP(clk), .CDN(n76), .Q(
        WA[5]) );
  decrq1 \W_reg[2][5]  ( .D(\W[3][5] ), .ENN(n126), .CP(clk), .CDN(n76), .Q(
        \W[2][5] ) );
  decrq1 \W_reg[1][5]  ( .D(\W[2][5] ), .ENN(n126), .CP(clk), .CDN(n76), .Q(
        \W[1][5] ) );
  decrq1 \W_reg[0][5]  ( .D(\W[1][5] ), .ENN(n126), .CP(clk), .CDN(n76), .Q(
        WB[5]) );
  decrq1 \H_reg[0][4]  ( .D(H1[4]), .ENN(n149), .CP(clk), .CDN(n76), .Q(H0[4])
         );
  decrq1 \W_reg[6][4]  ( .D(\W[7][4] ), .ENN(n126), .CP(clk), .CDN(n76), .Q(
        \W[6][4] ) );
  decrq1 \W_reg[5][4]  ( .D(\W[6][4] ), .ENN(n125), .CP(clk), .CDN(n76), .Q(
        \W[5][4] ) );
  decrq1 \W_reg[4][4]  ( .D(\W[5][4] ), .ENN(n125), .CP(clk), .CDN(n76), .Q(
        WA[4]) );
  decrq1 \W_reg[2][4]  ( .D(\W[3][4] ), .ENN(n125), .CP(clk), .CDN(n76), .Q(
        \W[2][4] ) );
  decrq1 \W_reg[1][4]  ( .D(\W[2][4] ), .ENN(n125), .CP(clk), .CDN(n76), .Q(
        \W[1][4] ) );
  decrq1 \W_reg[0][4]  ( .D(\W[1][4] ), .ENN(n125), .CP(clk), .CDN(n75), .Q(
        WB[4]) );
  decrq1 \H_reg[0][3]  ( .D(H1[3]), .ENN(n149), .CP(clk), .CDN(n75), .Q(H0[3])
         );
  decrq1 \W_reg[6][3]  ( .D(\W[7][3] ), .ENN(n125), .CP(clk), .CDN(n75), .Q(
        \W[6][3] ) );
  decrq1 \W_reg[5][3]  ( .D(\W[6][3] ), .ENN(n125), .CP(clk), .CDN(n75), .Q(
        \W[5][3] ) );
  decrq1 \W_reg[4][3]  ( .D(\W[5][3] ), .ENN(n125), .CP(clk), .CDN(n75), .Q(
        WA[3]) );
  decrq1 \W_reg[2][3]  ( .D(\W[3][3] ), .ENN(n125), .CP(clk), .CDN(n75), .Q(
        \W[2][3] ) );
  decrq1 \W_reg[1][3]  ( .D(\W[2][3] ), .ENN(n125), .CP(clk), .CDN(n75), .Q(
        \W[1][3] ) );
  decrq1 \W_reg[0][3]  ( .D(\W[1][3] ), .ENN(n125), .CP(clk), .CDN(n75), .Q(
        WB[3]) );
  decrq1 \H_reg[0][2]  ( .D(H1[2]), .ENN(n149), .CP(clk), .CDN(n75), .Q(H0[2])
         );
  decrq1 \W_reg[6][2]  ( .D(\W[7][2] ), .ENN(n125), .CP(clk), .CDN(n75), .Q(
        \W[6][2] ) );
  decrq1 \W_reg[5][2]  ( .D(\W[6][2] ), .ENN(n125), .CP(clk), .CDN(n75), .Q(
        \W[5][2] ) );
  decrq1 \W_reg[4][2]  ( .D(\W[5][2] ), .ENN(n125), .CP(clk), .CDN(n74), .Q(
        WA[2]) );
  decrq1 \W_reg[2][2]  ( .D(\W[3][2] ), .ENN(n124), .CP(clk), .CDN(n74), .Q(
        \W[2][2] ) );
  decrq1 \W_reg[1][2]  ( .D(\W[2][2] ), .ENN(n124), .CP(clk), .CDN(n74), .Q(
        \W[1][2] ) );
  decrq1 \W_reg[0][2]  ( .D(\W[1][2] ), .ENN(n124), .CP(clk), .CDN(n74), .Q(
        WB[2]) );
  decrq1 \H_reg[0][1]  ( .D(H1[1]), .ENN(n149), .CP(clk), .CDN(n74), .Q(H0[1])
         );
  decrq1 \W_reg[6][1]  ( .D(\W[7][1] ), .ENN(n124), .CP(clk), .CDN(n74), .Q(
        \W[6][1] ) );
  decrq1 \W_reg[5][1]  ( .D(\W[6][1] ), .ENN(n124), .CP(clk), .CDN(n74), .Q(
        \W[5][1] ) );
  decrq1 \W_reg[4][1]  ( .D(\W[5][1] ), .ENN(n124), .CP(clk), .CDN(n74), .Q(
        WA[1]) );
  decrq1 \W_reg[2][1]  ( .D(\W[3][1] ), .ENN(n124), .CP(clk), .CDN(n74), .Q(
        \W[2][1] ) );
  decrq1 \W_reg[1][1]  ( .D(\W[2][1] ), .ENN(n124), .CP(clk), .CDN(n74), .Q(
        \W[1][1] ) );
  decrq1 \W_reg[0][1]  ( .D(\W[1][1] ), .ENN(n124), .CP(clk), .CDN(n74), .Q(
        WB[1]) );
  decrq1 \H_reg[0][0]  ( .D(H1[0]), .ENN(n149), .CP(clk), .CDN(n73), .Q(H0[0])
         );
  decrq1 \W_reg[6][0]  ( .D(\W[7][0] ), .ENN(n124), .CP(clk), .CDN(n73), .Q(
        \W[6][0] ) );
  decrq1 \W_reg[5][0]  ( .D(\W[6][0] ), .ENN(n124), .CP(clk), .CDN(n73), .Q(
        \W[5][0] ) );
  decrq1 \W_reg[4][0]  ( .D(\W[5][0] ), .ENN(n124), .CP(clk), .CDN(n73), .Q(
        WA[0]) );
  decrq1 \W_reg[2][0]  ( .D(\W[3][0] ), .ENN(n128), .CP(clk), .CDN(n73), .Q(
        \W[2][0] ) );
  decrq1 \W_reg[1][0]  ( .D(\W[2][0] ), .ENN(n119), .CP(clk), .CDN(n73), .Q(
        \W[1][0] ) );
  decrq1 \W_reg[0][0]  ( .D(\W[1][0] ), .ENN(n124), .CP(clk), .CDN(n73), .Q(
        WB[0]) );
  aor222d1 U6 ( .A1(WA[31]), .A2(n160), .B1(H0[31]), .B2(n143), .C1(\W[7][31] ), .C2(n116), .Z(n5) );
  aor222d1 U7 ( .A1(WA[30]), .A2(n160), .B1(H0[30]), .B2(n140), .C1(\W[7][30] ), .C2(n119), .Z(n6) );
  aor222d1 U8 ( .A1(WA[29]), .A2(n160), .B1(H0[29]), .B2(n140), .C1(\W[7][29] ), .C2(n119), .Z(n7) );
  aor222d1 U9 ( .A1(WA[28]), .A2(n160), .B1(H0[28]), .B2(n140), .C1(\W[7][28] ), .C2(n119), .Z(n8) );
  aor222d1 U10 ( .A1(WA[27]), .A2(n160), .B1(H0[27]), .B2(n140), .C1(
        \W[7][27] ), .C2(n119), .Z(n9) );
  aor222d1 U11 ( .A1(WA[26]), .A2(n160), .B1(H0[26]), .B2(n140), .C1(
        \W[7][26] ), .C2(n119), .Z(n10) );
  aor222d1 U12 ( .A1(WA[25]), .A2(n160), .B1(H0[25]), .B2(n140), .C1(
        \W[7][25] ), .C2(n118), .Z(n11) );
  aor222d1 U13 ( .A1(WA[24]), .A2(n160), .B1(H0[24]), .B2(n140), .C1(
        \W[7][24] ), .C2(n118), .Z(n12) );
  aor222d1 U14 ( .A1(WA[23]), .A2(n160), .B1(H0[23]), .B2(n140), .C1(
        \W[7][23] ), .C2(n118), .Z(n13) );
  aor222d1 U15 ( .A1(WA[22]), .A2(n160), .B1(H0[22]), .B2(n140), .C1(
        \W[7][22] ), .C2(n118), .Z(n14) );
  aor222d1 U16 ( .A1(WA[21]), .A2(n160), .B1(H0[21]), .B2(n139), .C1(
        \W[7][21] ), .C2(n118), .Z(n15) );
  aor222d1 U17 ( .A1(WA[20]), .A2(n160), .B1(H0[20]), .B2(n139), .C1(
        \W[7][20] ), .C2(n118), .Z(n16) );
  aor222d1 U18 ( .A1(WA[19]), .A2(n161), .B1(H0[19]), .B2(n139), .C1(
        \W[7][19] ), .C2(n118), .Z(n17) );
  aor222d1 U19 ( .A1(WA[18]), .A2(n161), .B1(H0[18]), .B2(n139), .C1(
        \W[7][18] ), .C2(n118), .Z(n18) );
  aor222d1 U20 ( .A1(WA[17]), .A2(n161), .B1(H0[17]), .B2(n139), .C1(
        \W[7][17] ), .C2(n118), .Z(n19) );
  aor222d1 U21 ( .A1(WA[16]), .A2(n161), .B1(H0[16]), .B2(n139), .C1(
        \W[7][16] ), .C2(n118), .Z(n20) );
  aor222d1 U22 ( .A1(WA[15]), .A2(n161), .B1(H0[15]), .B2(n139), .C1(
        \W[7][15] ), .C2(n118), .Z(n21) );
  aor222d1 U23 ( .A1(WA[14]), .A2(n161), .B1(H0[14]), .B2(n139), .C1(
        \W[7][14] ), .C2(n118), .Z(n22) );
  aor222d1 U24 ( .A1(WA[13]), .A2(n161), .B1(H0[13]), .B2(n139), .C1(
        \W[7][13] ), .C2(n117), .Z(n23) );
  aor222d1 U25 ( .A1(WA[12]), .A2(n161), .B1(H0[12]), .B2(n138), .C1(
        \W[7][12] ), .C2(n117), .Z(n24) );
  aor222d1 U26 ( .A1(WA[11]), .A2(n161), .B1(H0[11]), .B2(n138), .C1(
        \W[7][11] ), .C2(n117), .Z(n25) );
  aor222d1 U27 ( .A1(WA[10]), .A2(n161), .B1(H0[10]), .B2(n138), .C1(
        \W[7][10] ), .C2(n117), .Z(n26) );
  aor222d1 U28 ( .A1(WA[9]), .A2(n161), .B1(H0[9]), .B2(n138), .C1(\W[7][9] ), 
        .C2(n117), .Z(n27) );
  aor222d1 U29 ( .A1(WA[8]), .A2(n161), .B1(H0[8]), .B2(n138), .C1(\W[7][8] ), 
        .C2(n117), .Z(n28) );
  aor222d1 U30 ( .A1(WA[7]), .A2(n161), .B1(H0[7]), .B2(n138), .C1(\W[7][7] ), 
        .C2(n117), .Z(n29) );
  aor222d1 U31 ( .A1(WA[6]), .A2(n161), .B1(H0[6]), .B2(n138), .C1(\W[7][6] ), 
        .C2(n117), .Z(n30) );
  aor222d1 U32 ( .A1(WA[5]), .A2(n161), .B1(H0[5]), .B2(n138), .C1(\W[7][5] ), 
        .C2(n117), .Z(n31) );
  aor222d1 U33 ( .A1(WA[4]), .A2(n162), .B1(H0[4]), .B2(n138), .C1(\W[7][4] ), 
        .C2(n117), .Z(n32) );
  aor222d1 U34 ( .A1(WA[3]), .A2(n162), .B1(H0[3]), .B2(n137), .C1(\W[7][3] ), 
        .C2(n117), .Z(n33) );
  aor222d1 U35 ( .A1(WA[2]), .A2(n162), .B1(H0[2]), .B2(n137), .C1(\W[7][2] ), 
        .C2(n117), .Z(n34) );
  aor222d1 U36 ( .A1(WA[1]), .A2(n162), .B1(H0[1]), .B2(n137), .C1(\W[7][1] ), 
        .C2(n116), .Z(n35) );
  aor222d1 U37 ( .A1(WA[0]), .A2(n162), .B1(H0[0]), .B2(n137), .C1(\W[7][0] ), 
        .C2(n116), .Z(n36) );
  aor222d1 U38 ( .A1(WB[31]), .A2(n162), .B1(WA[31]), .B2(n137), .C1(
        \W[3][31] ), .C2(n116), .Z(n37) );
  aor222d1 U39 ( .A1(WB[30]), .A2(n162), .B1(WA[30]), .B2(n137), .C1(
        \W[3][30] ), .C2(n116), .Z(n38) );
  aor222d1 U40 ( .A1(WB[29]), .A2(n162), .B1(WA[29]), .B2(n137), .C1(
        \W[3][29] ), .C2(n116), .Z(n39) );
  aor222d1 U41 ( .A1(WB[28]), .A2(n162), .B1(WA[28]), .B2(n137), .C1(
        \W[3][28] ), .C2(n116), .Z(n40) );
  aor222d1 U42 ( .A1(WB[27]), .A2(n162), .B1(WA[27]), .B2(n137), .C1(
        \W[3][27] ), .C2(n116), .Z(n41) );
  aor222d1 U43 ( .A1(WB[26]), .A2(n162), .B1(WA[26]), .B2(n136), .C1(
        \W[3][26] ), .C2(n116), .Z(n42) );
  aor222d1 U44 ( .A1(WB[25]), .A2(n162), .B1(WA[25]), .B2(n136), .C1(
        \W[3][25] ), .C2(n116), .Z(n43) );
  aor222d1 U45 ( .A1(WB[24]), .A2(n162), .B1(WA[24]), .B2(n136), .C1(
        \W[3][24] ), .C2(n116), .Z(n44) );
  aor222d1 U46 ( .A1(WB[23]), .A2(n162), .B1(WA[23]), .B2(n136), .C1(
        \W[3][23] ), .C2(n116), .Z(n45) );
  aor222d1 U47 ( .A1(WB[22]), .A2(n162), .B1(WA[22]), .B2(n136), .C1(
        \W[3][22] ), .C2(n115), .Z(n46) );
  aor222d1 U48 ( .A1(WB[21]), .A2(n163), .B1(WA[21]), .B2(n136), .C1(
        \W[3][21] ), .C2(n115), .Z(n47) );
  aor222d1 U49 ( .A1(WB[20]), .A2(n163), .B1(WA[20]), .B2(n136), .C1(
        \W[3][20] ), .C2(n115), .Z(n48) );
  aor222d1 U50 ( .A1(WB[19]), .A2(n163), .B1(WA[19]), .B2(n136), .C1(
        \W[3][19] ), .C2(n115), .Z(n49) );
  aor222d1 U51 ( .A1(WB[18]), .A2(n163), .B1(WA[18]), .B2(n136), .C1(
        \W[3][18] ), .C2(n115), .Z(n50) );
  aor222d1 U52 ( .A1(WB[17]), .A2(n163), .B1(WA[17]), .B2(n135), .C1(
        \W[3][17] ), .C2(n115), .Z(n51) );
  aor222d1 U53 ( .A1(WB[16]), .A2(n163), .B1(WA[16]), .B2(n135), .C1(
        \W[3][16] ), .C2(n115), .Z(n52) );
  aor222d1 U54 ( .A1(WB[15]), .A2(n163), .B1(WA[15]), .B2(n135), .C1(
        \W[3][15] ), .C2(n115), .Z(n53) );
  aor222d1 U55 ( .A1(WB[14]), .A2(n163), .B1(WA[14]), .B2(n135), .C1(
        \W[3][14] ), .C2(n115), .Z(n54) );
  aor222d1 U56 ( .A1(WB[13]), .A2(n163), .B1(WA[13]), .B2(n135), .C1(
        \W[3][13] ), .C2(n115), .Z(n55) );
  aor222d1 U57 ( .A1(WB[12]), .A2(n163), .B1(WA[12]), .B2(n135), .C1(
        \W[3][12] ), .C2(n115), .Z(n56) );
  aor222d1 U58 ( .A1(WB[11]), .A2(n163), .B1(WA[11]), .B2(n135), .C1(
        \W[3][11] ), .C2(n115), .Z(n57) );
  aor222d1 U59 ( .A1(WB[10]), .A2(n163), .B1(WA[10]), .B2(n135), .C1(
        \W[3][10] ), .C2(n114), .Z(n58) );
  aor222d1 U60 ( .A1(WB[9]), .A2(n163), .B1(WA[9]), .B2(n135), .C1(\W[3][9] ), 
        .C2(n114), .Z(n59) );
  aor222d1 U61 ( .A1(WB[8]), .A2(n163), .B1(WA[8]), .B2(n134), .C1(\W[3][8] ), 
        .C2(n114), .Z(n60) );
  aor222d1 U62 ( .A1(WB[7]), .A2(n163), .B1(WA[7]), .B2(n134), .C1(\W[3][7] ), 
        .C2(n114), .Z(n61) );
  aor222d1 U63 ( .A1(WB[6]), .A2(n164), .B1(WA[6]), .B2(n134), .C1(\W[3][6] ), 
        .C2(n114), .Z(n62) );
  aor222d1 U64 ( .A1(WB[5]), .A2(n164), .B1(WA[5]), .B2(n134), .C1(\W[3][5] ), 
        .C2(n114), .Z(n63) );
  aor222d1 U65 ( .A1(WB[4]), .A2(n164), .B1(WA[4]), .B2(n134), .C1(\W[3][4] ), 
        .C2(n114), .Z(n64) );
  aor222d1 U66 ( .A1(WB[3]), .A2(n164), .B1(WA[3]), .B2(n134), .C1(\W[3][3] ), 
        .C2(n114), .Z(n65) );
  aor222d1 U67 ( .A1(WB[2]), .A2(n164), .B1(WA[2]), .B2(n134), .C1(\W[3][2] ), 
        .C2(n114), .Z(n66) );
  aor222d1 U68 ( .A1(WB[1]), .A2(n164), .B1(WA[1]), .B2(n134), .C1(\W[3][1] ), 
        .C2(n114), .Z(n67) );
  aor222d1 U69 ( .A1(WB[0]), .A2(n164), .B1(WA[0]), .B2(n134), .C1(\W[3][0] ), 
        .C2(n114), .Z(n68) );
  dfcrq1 \W_reg[7][31]  ( .D(n5), .CP(clk), .CDN(n1), .Q(\W[7][31] ) );
  dfcrq1 \W_reg[3][31]  ( .D(n37), .CP(clk), .CDN(n1), .Q(\W[3][31] ) );
  dfcrq1 \W_reg[7][30]  ( .D(n6), .CP(clk), .CDN(n1), .Q(\W[7][30] ) );
  dfcrq1 \W_reg[3][30]  ( .D(n38), .CP(clk), .CDN(n1), .Q(\W[3][30] ) );
  dfcrq1 \W_reg[7][29]  ( .D(n7), .CP(clk), .CDN(n1), .Q(\W[7][29] ) );
  dfcrq1 \W_reg[3][29]  ( .D(n39), .CP(clk), .CDN(n1), .Q(\W[3][29] ) );
  dfcrq1 \W_reg[7][28]  ( .D(n8), .CP(clk), .CDN(n1), .Q(\W[7][28] ) );
  dfcrq1 \W_reg[3][28]  ( .D(n40), .CP(clk), .CDN(n1), .Q(\W[3][28] ) );
  dfcrq1 \W_reg[7][27]  ( .D(n9), .CP(clk), .CDN(n1), .Q(\W[7][27] ) );
  dfcrq1 \W_reg[3][27]  ( .D(n41), .CP(clk), .CDN(n1), .Q(\W[3][27] ) );
  dfcrq1 \W_reg[7][26]  ( .D(n10), .CP(clk), .CDN(n2), .Q(\W[7][26] ) );
  dfcrq1 \W_reg[3][26]  ( .D(n42), .CP(clk), .CDN(n2), .Q(\W[3][26] ) );
  dfcrq1 \W_reg[7][25]  ( .D(n11), .CP(clk), .CDN(n2), .Q(\W[7][25] ) );
  dfcrq1 \W_reg[3][25]  ( .D(n43), .CP(clk), .CDN(n2), .Q(\W[3][25] ) );
  dfcrq1 \W_reg[7][24]  ( .D(n12), .CP(clk), .CDN(n2), .Q(\W[7][24] ) );
  dfcrq1 \W_reg[3][24]  ( .D(n44), .CP(clk), .CDN(n2), .Q(\W[3][24] ) );
  dfcrq1 \W_reg[7][23]  ( .D(n13), .CP(clk), .CDN(n2), .Q(\W[7][23] ) );
  dfcrq1 \W_reg[3][23]  ( .D(n45), .CP(clk), .CDN(n2), .Q(\W[3][23] ) );
  dfcrq1 \W_reg[7][22]  ( .D(n14), .CP(clk), .CDN(n2), .Q(\W[7][22] ) );
  dfcrq1 \W_reg[3][22]  ( .D(n46), .CP(clk), .CDN(n2), .Q(\W[3][22] ) );
  dfcrq1 \W_reg[7][21]  ( .D(n15), .CP(clk), .CDN(n69), .Q(\W[7][21] ) );
  dfcrq1 \W_reg[3][21]  ( .D(n47), .CP(clk), .CDN(n69), .Q(\W[3][21] ) );
  dfcrq1 \W_reg[7][20]  ( .D(n16), .CP(clk), .CDN(n69), .Q(\W[7][20] ) );
  dfcrq1 \W_reg[3][20]  ( .D(n48), .CP(clk), .CDN(n69), .Q(\W[3][20] ) );
  dfcrq1 \W_reg[7][19]  ( .D(n17), .CP(clk), .CDN(n69), .Q(\W[7][19] ) );
  dfcrq1 \W_reg[3][19]  ( .D(n49), .CP(clk), .CDN(n69), .Q(\W[3][19] ) );
  dfcrq1 \W_reg[7][18]  ( .D(n18), .CP(clk), .CDN(n69), .Q(\W[7][18] ) );
  dfcrq1 \W_reg[3][18]  ( .D(n50), .CP(clk), .CDN(n69), .Q(\W[3][18] ) );
  dfcrq1 \W_reg[7][17]  ( .D(n19), .CP(clk), .CDN(n69), .Q(\W[7][17] ) );
  dfcrq1 \W_reg[3][17]  ( .D(n51), .CP(clk), .CDN(n69), .Q(\W[3][17] ) );
  dfcrq1 \W_reg[7][16]  ( .D(n20), .CP(clk), .CDN(n70), .Q(\W[7][16] ) );
  dfcrq1 \W_reg[3][16]  ( .D(n52), .CP(clk), .CDN(n70), .Q(\W[3][16] ) );
  dfcrq1 \W_reg[7][15]  ( .D(n21), .CP(clk), .CDN(n70), .Q(\W[7][15] ) );
  dfcrq1 \W_reg[3][15]  ( .D(n53), .CP(clk), .CDN(n70), .Q(\W[3][15] ) );
  dfcrq1 \W_reg[7][14]  ( .D(n22), .CP(clk), .CDN(n70), .Q(\W[7][14] ) );
  dfcrq1 \W_reg[3][14]  ( .D(n54), .CP(clk), .CDN(n70), .Q(\W[3][14] ) );
  dfcrq1 \W_reg[7][13]  ( .D(n23), .CP(clk), .CDN(n70), .Q(\W[7][13] ) );
  dfcrq1 \W_reg[3][13]  ( .D(n55), .CP(clk), .CDN(n70), .Q(\W[3][13] ) );
  dfcrq1 \W_reg[7][12]  ( .D(n24), .CP(clk), .CDN(n70), .Q(\W[7][12] ) );
  dfcrq1 \W_reg[3][12]  ( .D(n56), .CP(clk), .CDN(n70), .Q(\W[3][12] ) );
  dfcrq1 \W_reg[7][11]  ( .D(n25), .CP(clk), .CDN(n71), .Q(\W[7][11] ) );
  dfcrq1 \W_reg[3][11]  ( .D(n57), .CP(clk), .CDN(n71), .Q(\W[3][11] ) );
  dfcrq1 \W_reg[7][10]  ( .D(n26), .CP(clk), .CDN(n71), .Q(\W[7][10] ) );
  dfcrq1 \W_reg[3][10]  ( .D(n58), .CP(clk), .CDN(n71), .Q(\W[3][10] ) );
  dfcrq1 \W_reg[7][9]  ( .D(n27), .CP(clk), .CDN(n71), .Q(\W[7][9] ) );
  dfcrq1 \W_reg[3][9]  ( .D(n59), .CP(clk), .CDN(n71), .Q(\W[3][9] ) );
  dfcrq1 \W_reg[7][8]  ( .D(n28), .CP(clk), .CDN(n71), .Q(\W[7][8] ) );
  dfcrq1 \W_reg[3][8]  ( .D(n60), .CP(clk), .CDN(n71), .Q(\W[3][8] ) );
  dfcrq1 \W_reg[7][7]  ( .D(n29), .CP(clk), .CDN(n71), .Q(\W[7][7] ) );
  dfcrq1 \W_reg[3][7]  ( .D(n61), .CP(clk), .CDN(n71), .Q(\W[3][7] ) );
  dfcrq1 \W_reg[7][6]  ( .D(n30), .CP(clk), .CDN(n72), .Q(\W[7][6] ) );
  dfcrq1 \W_reg[3][6]  ( .D(n62), .CP(clk), .CDN(n72), .Q(\W[3][6] ) );
  dfcrq1 \W_reg[7][5]  ( .D(n31), .CP(clk), .CDN(n72), .Q(\W[7][5] ) );
  dfcrq1 \W_reg[3][5]  ( .D(n63), .CP(clk), .CDN(n72), .Q(\W[3][5] ) );
  dfcrq1 \W_reg[7][4]  ( .D(n32), .CP(clk), .CDN(n72), .Q(\W[7][4] ) );
  dfcrq1 \W_reg[3][4]  ( .D(n64), .CP(clk), .CDN(n72), .Q(\W[3][4] ) );
  dfcrq1 \W_reg[7][3]  ( .D(n33), .CP(clk), .CDN(n72), .Q(\W[7][3] ) );
  dfcrq1 \W_reg[3][3]  ( .D(n65), .CP(clk), .CDN(n72), .Q(\W[3][3] ) );
  dfcrq1 \W_reg[7][2]  ( .D(n34), .CP(clk), .CDN(n72), .Q(\W[7][2] ) );
  dfcrq1 \W_reg[3][2]  ( .D(n66), .CP(clk), .CDN(n72), .Q(\W[3][2] ) );
  dfcrq1 \W_reg[7][1]  ( .D(n35), .CP(clk), .CDN(n73), .Q(\W[7][1] ) );
  dfcrq1 \W_reg[3][1]  ( .D(n67), .CP(clk), .CDN(n73), .Q(\W[3][1] ) );
  dfcrq1 \W_reg[7][0]  ( .D(n36), .CP(clk), .CDN(n73), .Q(\W[7][0] ) );
  dfcrq1 \W_reg[3][0]  ( .D(n68), .CP(clk), .CDN(n73), .Q(\W[3][0] ) );
  inv0d0 U2 ( .I(rst), .ZN(n165) );
  buffd1 U3 ( .I(n107), .Z(n114) );
  buffd1 U4 ( .I(n142), .Z(n138) );
  buffd1 U5 ( .I(n141), .Z(n139) );
  buffd1 U70 ( .I(n142), .Z(n136) );
  buffd1 U71 ( .I(n141), .Z(n140) );
  buffd1 U72 ( .I(n142), .Z(n137) );
  buffd1 U73 ( .I(n143), .Z(n134) );
  buffd1 U74 ( .I(n143), .Z(n135) );
  buffd1 U75 ( .I(n108), .Z(n117) );
  buffd1 U76 ( .I(n107), .Z(n115) );
  buffd1 U77 ( .I(n108), .Z(n118) );
  buffd1 U78 ( .I(n107), .Z(n116) );
  buffd1 U79 ( .I(n108), .Z(n119) );
  buffd1 U80 ( .I(n110), .Z(n125) );
  buffd1 U81 ( .I(n111), .Z(n126) );
  buffd1 U82 ( .I(n111), .Z(n127) );
  buffd1 U83 ( .I(n111), .Z(n128) );
  buffd1 U84 ( .I(n112), .Z(n129) );
  buffd1 U85 ( .I(n112), .Z(n130) );
  buffd1 U86 ( .I(n112), .Z(n131) );
  buffd1 U87 ( .I(n110), .Z(n124) );
  buffd1 U88 ( .I(n110), .Z(n123) );
  buffd1 U89 ( .I(n109), .Z(n122) );
  buffd1 U90 ( .I(n109), .Z(n121) );
  buffd1 U91 ( .I(n109), .Z(n120) );
  buffd1 U92 ( .I(n113), .Z(n132) );
  buffd1 U93 ( .I(n113), .Z(n133) );
  buffd1 U94 ( .I(n146), .Z(n156) );
  buffd1 U95 ( .I(n4), .Z(n107) );
  buffd1 U96 ( .I(n144), .Z(n142) );
  buffd1 U97 ( .I(n144), .Z(n141) );
  buffd1 U98 ( .I(n144), .Z(n143) );
  buffd1 U99 ( .I(n4), .Z(n108) );
  buffd1 U100 ( .I(n4), .Z(n111) );
  buffd1 U101 ( .I(n4), .Z(n112) );
  buffd1 U102 ( .I(n4), .Z(n110) );
  buffd1 U103 ( .I(n4), .Z(n109) );
  buffd1 U104 ( .I(n4), .Z(n113) );
  inv0d0 U105 ( .I(n158), .ZN(n151) );
  buffd1 U106 ( .I(n147), .Z(n158) );
  inv0d0 U107 ( .I(n158), .ZN(n152) );
  inv0d0 U108 ( .I(n158), .ZN(n153) );
  inv0d0 U109 ( .I(n157), .ZN(n154) );
  buffd1 U110 ( .I(n146), .Z(n157) );
  inv0d0 U111 ( .I(n157), .ZN(n155) );
  inv0d0 U112 ( .I(n159), .ZN(n149) );
  buffd1 U113 ( .I(n148), .Z(n159) );
  inv0d0 U114 ( .I(n157), .ZN(n150) );
  buffd1 U115 ( .I(n104), .Z(n73) );
  buffd1 U116 ( .I(n105), .Z(n72) );
  buffd1 U117 ( .I(n105), .Z(n71) );
  buffd1 U118 ( .I(n105), .Z(n70) );
  buffd1 U119 ( .I(n106), .Z(n69) );
  buffd1 U120 ( .I(n106), .Z(n2) );
  buffd1 U121 ( .I(n106), .Z(n1) );
  buffd1 U122 ( .I(n104), .Z(n74) );
  buffd1 U123 ( .I(n104), .Z(n75) );
  buffd1 U124 ( .I(n103), .Z(n76) );
  buffd1 U125 ( .I(n103), .Z(n77) );
  buffd1 U126 ( .I(n103), .Z(n78) );
  buffd1 U127 ( .I(n102), .Z(n79) );
  buffd1 U128 ( .I(n102), .Z(n80) );
  buffd1 U129 ( .I(n102), .Z(n81) );
  buffd1 U130 ( .I(n101), .Z(n82) );
  buffd1 U131 ( .I(n101), .Z(n83) );
  buffd1 U132 ( .I(n101), .Z(n84) );
  buffd1 U133 ( .I(n100), .Z(n85) );
  buffd1 U134 ( .I(n100), .Z(n86) );
  buffd1 U135 ( .I(n100), .Z(n87) );
  buffd1 U136 ( .I(n99), .Z(n88) );
  buffd1 U137 ( .I(n99), .Z(n89) );
  buffd1 U138 ( .I(n99), .Z(n90) );
  buffd1 U139 ( .I(n98), .Z(n91) );
  buffd1 U140 ( .I(n98), .Z(n92) );
  buffd1 U141 ( .I(n98), .Z(n93) );
  buffd1 U142 ( .I(n97), .Z(n94) );
  buffd1 U143 ( .I(n97), .Z(n95) );
  buffd1 U144 ( .I(n97), .Z(n96) );
  nr02d1 U145 ( .A1(n156), .A2(n160), .ZN(n4) );
  inv0d0 U146 ( .I(n145), .ZN(n144) );
  inv0d0 U147 ( .I(n3), .ZN(n145) );
  nr02d1 U148 ( .A1(n114), .A2(n160), .ZN(n3) );
  buffd1 U149 ( .I(LoadWeights), .Z(n146) );
  buffd1 U150 ( .I(LoadWeights), .Z(n147) );
  buffd1 U151 ( .I(LoadWeights), .Z(n148) );
  buffd1 U152 ( .I(n165), .Z(n105) );
  buffd1 U153 ( .I(n165), .Z(n106) );
  buffd1 U154 ( .I(n165), .Z(n104) );
  buffd1 U155 ( .I(n165), .Z(n103) );
  buffd1 U156 ( .I(n165), .Z(n102) );
  buffd1 U157 ( .I(n165), .Z(n101) );
  buffd1 U158 ( .I(n165), .Z(n100) );
  buffd1 U159 ( .I(n165), .Z(n99) );
  buffd1 U160 ( .I(n165), .Z(n98) );
  buffd1 U161 ( .I(n165), .Z(n97) );
  buffd1 U162 ( .I(RotateWeights), .Z(n160) );
  buffd1 U163 ( .I(RotateWeights), .Z(n161) );
  buffd1 U164 ( .I(RotateWeights), .Z(n163) );
  buffd1 U165 ( .I(RotateWeights), .Z(n162) );
  buffd1 U166 ( .I(RotateWeights), .Z(n164) );
endmodule


module CNeuron_0_DW_mult_uns_3_DW_mult_uns_11 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module CNeuron_0_DW_mult_uns_2_DW_mult_uns_10 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module CNeuron_0_DW_mult_uns_1_DW_mult_uns_9 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module CNeuron_0_DW_mult_uns_0_DW_mult_uns_8 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module CNeuron_0_DW01_add_2_DW01_add_9 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module CNeuron_0_DW01_add_1_DW01_add_8 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module CNeuron_0_DW01_add_0_DW01_add_7 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module CNeuron_0 ( clk, LoadWeights, H, InData, ConvResult );
  input [31:0] H;
  input [31:0] InData;
  output [7:0] ConvResult;
  input clk, LoadWeights;
  wire   \pixels[3][7] , \pixels[3][6] , \pixels[3][5] , \pixels[3][4] ,
         \pixels[3][3] , \pixels[3][2] , \pixels[3][1] , \pixels[3][0] ,
         \pixels[2][7] , \pixels[2][6] , \pixels[2][5] , \pixels[2][4] ,
         \pixels[2][3] , \pixels[2][2] , \pixels[2][1] , \pixels[2][0] ,
         \pixels[1][7] , \pixels[1][6] , \pixels[1][5] , \pixels[1][4] ,
         \pixels[1][3] , \pixels[1][2] , \pixels[1][1] , \pixels[1][0] ,
         \pixels[0][7] , \pixels[0][6] , \pixels[0][5] , \pixels[0][4] ,
         \pixels[0][3] , \pixels[0][2] , \pixels[0][1] , \pixels[0][0] , N9,
         N8, N7, N6, N5, N47, N46, N45, N44, N43, N42, N41, N40, N4, N39, N38,
         N37, N36, N35, N34, N33, N32, N31, N30, N3, N29, N28, N27, N26, N25,
         N24, N23, N22, N21, N20, N2, N19, N18, N17, N16, N15, N14, N13, N12,
         N11, N10, N1, N0, n1, n2, n3, n4;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7, 
        SYNOPSYS_UNCONNECTED__8, SYNOPSYS_UNCONNECTED__9, 
        SYNOPSYS_UNCONNECTED__10, SYNOPSYS_UNCONNECTED__11, 
        SYNOPSYS_UNCONNECTED__12, SYNOPSYS_UNCONNECTED__13, 
        SYNOPSYS_UNCONNECTED__14, SYNOPSYS_UNCONNECTED__15, 
        SYNOPSYS_UNCONNECTED__16, SYNOPSYS_UNCONNECTED__17, 
        SYNOPSYS_UNCONNECTED__18, SYNOPSYS_UNCONNECTED__19, 
        SYNOPSYS_UNCONNECTED__20, SYNOPSYS_UNCONNECTED__21, 
        SYNOPSYS_UNCONNECTED__22, SYNOPSYS_UNCONNECTED__23, 
        SYNOPSYS_UNCONNECTED__24, SYNOPSYS_UNCONNECTED__25, 
        SYNOPSYS_UNCONNECTED__26, SYNOPSYS_UNCONNECTED__27, 
        SYNOPSYS_UNCONNECTED__28, SYNOPSYS_UNCONNECTED__29, 
        SYNOPSYS_UNCONNECTED__30, SYNOPSYS_UNCONNECTED__31;

  CNeuron_0_DW_mult_uns_3_DW_mult_uns_11 mult_29_2_I4 ( .a({\pixels[3][7] , 
        \pixels[3][6] , \pixels[3][5] , \pixels[3][4] , \pixels[3][3] , 
        \pixels[3][2] , \pixels[3][1] , \pixels[3][0] }), .b(H[31:24]), 
        .product({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7, N47, N46, N45, N44, 
        N43, N42, N41, N40}) );
  CNeuron_0_DW_mult_uns_2_DW_mult_uns_10 mult_29_2_I3 ( .a({\pixels[2][7] , 
        \pixels[2][6] , \pixels[2][5] , \pixels[2][4] , \pixels[2][3] , 
        \pixels[2][2] , \pixels[2][1] , \pixels[2][0] }), .b(H[23:16]), 
        .product({SYNOPSYS_UNCONNECTED__8, SYNOPSYS_UNCONNECTED__9, 
        SYNOPSYS_UNCONNECTED__10, SYNOPSYS_UNCONNECTED__11, 
        SYNOPSYS_UNCONNECTED__12, SYNOPSYS_UNCONNECTED__13, 
        SYNOPSYS_UNCONNECTED__14, SYNOPSYS_UNCONNECTED__15, N31, N30, N29, N28, 
        N27, N26, N25, N24}) );
  CNeuron_0_DW_mult_uns_1_DW_mult_uns_9 mult_29_2_I2 ( .a({\pixels[1][7] , 
        \pixels[1][6] , \pixels[1][5] , \pixels[1][4] , \pixels[1][3] , 
        \pixels[1][2] , \pixels[1][1] , \pixels[1][0] }), .b(H[15:8]), 
        .product({SYNOPSYS_UNCONNECTED__16, SYNOPSYS_UNCONNECTED__17, 
        SYNOPSYS_UNCONNECTED__18, SYNOPSYS_UNCONNECTED__19, 
        SYNOPSYS_UNCONNECTED__20, SYNOPSYS_UNCONNECTED__21, 
        SYNOPSYS_UNCONNECTED__22, SYNOPSYS_UNCONNECTED__23, N15, N14, N13, N12, 
        N11, N10, N9, N8}) );
  CNeuron_0_DW_mult_uns_0_DW_mult_uns_8 mult_29_2 ( .a({\pixels[0][7] , 
        \pixels[0][6] , \pixels[0][5] , \pixels[0][4] , \pixels[0][3] , 
        \pixels[0][2] , \pixels[0][1] , \pixels[0][0] }), .b(H[7:0]), 
        .product({SYNOPSYS_UNCONNECTED__24, SYNOPSYS_UNCONNECTED__25, 
        SYNOPSYS_UNCONNECTED__26, SYNOPSYS_UNCONNECTED__27, 
        SYNOPSYS_UNCONNECTED__28, SYNOPSYS_UNCONNECTED__29, 
        SYNOPSYS_UNCONNECTED__30, SYNOPSYS_UNCONNECTED__31, N7, N6, N5, N4, N3, 
        N2, N1, N0}) );
  CNeuron_0_DW01_add_2_DW01_add_9 add_2_root_add_0_root_add_29_2_I4 ( .A({N7, 
        N6, N5, N4, N3, N2, N1, N0}), .B({N31, N30, N29, N28, N27, N26, N25, 
        N24}), .CI(1'b0), .SUM({N39, N38, N37, N36, N35, N34, N33, N32}) );
  CNeuron_0_DW01_add_1_DW01_add_8 add_1_root_add_0_root_add_29_2_I4 ( .A({N15, 
        N14, N13, N12, N11, N10, N9, N8}), .B({N47, N46, N45, N44, N43, N42, 
        N41, N40}), .CI(1'b0), .SUM({N23, N22, N21, N20, N19, N18, N17, N16})
         );
  CNeuron_0_DW01_add_0_DW01_add_7 add_0_root_add_0_root_add_29_2_I4 ( .A({N39, 
        N38, N37, N36, N35, N34, N33, N32}), .B({N23, N22, N21, N20, N19, N18, 
        N17, N16}), .CI(1'b0), .SUM(ConvResult) );
  denrq1 \pixels_reg[0][7]  ( .D(InData[7]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][7] ) );
  denrq1 \pixels_reg[1][7]  ( .D(InData[15]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][7] ) );
  denrq1 \pixels_reg[3][7]  ( .D(InData[31]), .ENN(n4), .CP(clk), .Q(
        \pixels[3][7] ) );
  denrq1 \pixels_reg[2][7]  ( .D(InData[23]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][7] ) );
  denrq1 \pixels_reg[0][6]  ( .D(InData[6]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][6] ) );
  denrq1 \pixels_reg[1][6]  ( .D(InData[14]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][6] ) );
  denrq1 \pixels_reg[3][6]  ( .D(InData[30]), .ENN(n4), .CP(clk), .Q(
        \pixels[3][6] ) );
  denrq1 \pixels_reg[2][6]  ( .D(InData[22]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][6] ) );
  denrq1 \pixels_reg[0][3]  ( .D(InData[3]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][3] ) );
  denrq1 \pixels_reg[0][5]  ( .D(InData[5]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][5] ) );
  denrq1 \pixels_reg[1][3]  ( .D(InData[11]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][3] ) );
  denrq1 \pixels_reg[3][3]  ( .D(InData[27]), .ENN(n4), .CP(clk), .Q(
        \pixels[3][3] ) );
  denrq1 \pixels_reg[2][3]  ( .D(InData[19]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][3] ) );
  denrq1 \pixels_reg[1][5]  ( .D(InData[13]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][5] ) );
  denrq1 \pixels_reg[0][4]  ( .D(InData[4]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][4] ) );
  denrq1 \pixels_reg[3][5]  ( .D(InData[29]), .ENN(n4), .CP(clk), .Q(
        \pixels[3][5] ) );
  denrq1 \pixels_reg[2][5]  ( .D(InData[21]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][5] ) );
  denrq1 \pixels_reg[1][4]  ( .D(InData[12]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][4] ) );
  denrq1 \pixels_reg[3][4]  ( .D(InData[28]), .ENN(n4), .CP(clk), .Q(
        \pixels[3][4] ) );
  denrq1 \pixels_reg[2][4]  ( .D(InData[20]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][4] ) );
  denrq1 \pixels_reg[0][1]  ( .D(InData[1]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][1] ) );
  denrq1 \pixels_reg[1][1]  ( .D(InData[9]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][1] ) );
  denrq1 \pixels_reg[3][1]  ( .D(InData[25]), .ENN(n3), .CP(clk), .Q(
        \pixels[3][1] ) );
  denrq1 \pixels_reg[2][1]  ( .D(InData[17]), .ENN(n2), .CP(clk), .Q(
        \pixels[2][1] ) );
  denrq1 \pixels_reg[0][2]  ( .D(InData[2]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][2] ) );
  denrq1 \pixels_reg[0][0]  ( .D(InData[0]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][0] ) );
  denrq1 \pixels_reg[1][2]  ( .D(InData[10]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][2] ) );
  denrq1 \pixels_reg[1][0]  ( .D(InData[8]), .ENN(n1), .CP(clk), .Q(
        \pixels[1][0] ) );
  denrq1 \pixels_reg[3][2]  ( .D(InData[26]), .ENN(n3), .CP(clk), .Q(
        \pixels[3][2] ) );
  denrq1 \pixels_reg[2][2]  ( .D(InData[18]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][2] ) );
  denrq1 \pixels_reg[3][0]  ( .D(InData[24]), .ENN(n3), .CP(clk), .Q(
        \pixels[3][0] ) );
  denrq1 \pixels_reg[2][0]  ( .D(InData[16]), .ENN(n2), .CP(clk), .Q(
        \pixels[2][0] ) );
  buffd1 U2 ( .I(LoadWeights), .Z(n1) );
  buffd1 U3 ( .I(LoadWeights), .Z(n2) );
  buffd1 U4 ( .I(LoadWeights), .Z(n3) );
  buffd1 U5 ( .I(LoadWeights), .Z(n4) );
endmodule


module CNeuron_1_DW_mult_uns_3_DW_mult_uns_15 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module CNeuron_1_DW_mult_uns_2_DW_mult_uns_14 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module CNeuron_1_DW_mult_uns_1_DW_mult_uns_13 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module CNeuron_1_DW_mult_uns_0_DW_mult_uns_12 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module CNeuron_1_DW01_add_2_DW01_add_12 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module CNeuron_1_DW01_add_1_DW01_add_11 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module CNeuron_1_DW01_add_0_DW01_add_10 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module CNeuron_1 ( clk, LoadWeights, H, InData, ConvResult );
  input [31:0] H;
  input [31:0] InData;
  output [7:0] ConvResult;
  input clk, LoadWeights;
  wire   \pixels[3][7] , \pixels[3][6] , \pixels[3][5] , \pixels[3][4] ,
         \pixels[3][3] , \pixels[3][2] , \pixels[3][1] , \pixels[3][0] ,
         \pixels[2][7] , \pixels[2][6] , \pixels[2][5] , \pixels[2][4] ,
         \pixels[2][3] , \pixels[2][2] , \pixels[2][1] , \pixels[2][0] ,
         \pixels[1][7] , \pixels[1][6] , \pixels[1][5] , \pixels[1][4] ,
         \pixels[1][3] , \pixels[1][2] , \pixels[1][1] , \pixels[1][0] ,
         \pixels[0][7] , \pixels[0][6] , \pixels[0][5] , \pixels[0][4] ,
         \pixels[0][3] , \pixels[0][2] , \pixels[0][1] , \pixels[0][0] , N9,
         N8, N7, N6, N5, N47, N46, N45, N44, N43, N42, N41, N40, N4, N39, N38,
         N37, N36, N35, N34, N33, N32, N31, N30, N3, N29, N28, N27, N26, N25,
         N24, N23, N22, N21, N20, N2, N19, N18, N17, N16, N15, N14, N13, N12,
         N11, N10, N1, N0, n1, n2, n3, n4;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7, 
        SYNOPSYS_UNCONNECTED__8, SYNOPSYS_UNCONNECTED__9, 
        SYNOPSYS_UNCONNECTED__10, SYNOPSYS_UNCONNECTED__11, 
        SYNOPSYS_UNCONNECTED__12, SYNOPSYS_UNCONNECTED__13, 
        SYNOPSYS_UNCONNECTED__14, SYNOPSYS_UNCONNECTED__15, 
        SYNOPSYS_UNCONNECTED__16, SYNOPSYS_UNCONNECTED__17, 
        SYNOPSYS_UNCONNECTED__18, SYNOPSYS_UNCONNECTED__19, 
        SYNOPSYS_UNCONNECTED__20, SYNOPSYS_UNCONNECTED__21, 
        SYNOPSYS_UNCONNECTED__22, SYNOPSYS_UNCONNECTED__23, 
        SYNOPSYS_UNCONNECTED__24, SYNOPSYS_UNCONNECTED__25, 
        SYNOPSYS_UNCONNECTED__26, SYNOPSYS_UNCONNECTED__27, 
        SYNOPSYS_UNCONNECTED__28, SYNOPSYS_UNCONNECTED__29, 
        SYNOPSYS_UNCONNECTED__30, SYNOPSYS_UNCONNECTED__31;

  CNeuron_1_DW_mult_uns_3_DW_mult_uns_15 mult_29_2_I4 ( .a({\pixels[3][7] , 
        \pixels[3][6] , \pixels[3][5] , \pixels[3][4] , \pixels[3][3] , 
        \pixels[3][2] , \pixels[3][1] , \pixels[3][0] }), .b(H[31:24]), 
        .product({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7, N47, N46, N45, N44, 
        N43, N42, N41, N40}) );
  CNeuron_1_DW_mult_uns_2_DW_mult_uns_14 mult_29_2_I3 ( .a({\pixels[2][7] , 
        \pixels[2][6] , \pixels[2][5] , \pixels[2][4] , \pixels[2][3] , 
        \pixels[2][2] , \pixels[2][1] , \pixels[2][0] }), .b(H[23:16]), 
        .product({SYNOPSYS_UNCONNECTED__8, SYNOPSYS_UNCONNECTED__9, 
        SYNOPSYS_UNCONNECTED__10, SYNOPSYS_UNCONNECTED__11, 
        SYNOPSYS_UNCONNECTED__12, SYNOPSYS_UNCONNECTED__13, 
        SYNOPSYS_UNCONNECTED__14, SYNOPSYS_UNCONNECTED__15, N31, N30, N29, N28, 
        N27, N26, N25, N24}) );
  CNeuron_1_DW_mult_uns_1_DW_mult_uns_13 mult_29_2_I2 ( .a({\pixels[1][7] , 
        \pixels[1][6] , \pixels[1][5] , \pixels[1][4] , \pixels[1][3] , 
        \pixels[1][2] , \pixels[1][1] , \pixels[1][0] }), .b(H[15:8]), 
        .product({SYNOPSYS_UNCONNECTED__16, SYNOPSYS_UNCONNECTED__17, 
        SYNOPSYS_UNCONNECTED__18, SYNOPSYS_UNCONNECTED__19, 
        SYNOPSYS_UNCONNECTED__20, SYNOPSYS_UNCONNECTED__21, 
        SYNOPSYS_UNCONNECTED__22, SYNOPSYS_UNCONNECTED__23, N15, N14, N13, N12, 
        N11, N10, N9, N8}) );
  CNeuron_1_DW_mult_uns_0_DW_mult_uns_12 mult_29_2 ( .a({\pixels[0][7] , 
        \pixels[0][6] , \pixels[0][5] , \pixels[0][4] , \pixels[0][3] , 
        \pixels[0][2] , \pixels[0][1] , \pixels[0][0] }), .b(H[7:0]), 
        .product({SYNOPSYS_UNCONNECTED__24, SYNOPSYS_UNCONNECTED__25, 
        SYNOPSYS_UNCONNECTED__26, SYNOPSYS_UNCONNECTED__27, 
        SYNOPSYS_UNCONNECTED__28, SYNOPSYS_UNCONNECTED__29, 
        SYNOPSYS_UNCONNECTED__30, SYNOPSYS_UNCONNECTED__31, N7, N6, N5, N4, N3, 
        N2, N1, N0}) );
  CNeuron_1_DW01_add_2_DW01_add_12 add_2_root_add_0_root_add_29_2_I4 ( .A({N7, 
        N6, N5, N4, N3, N2, N1, N0}), .B({N31, N30, N29, N28, N27, N26, N25, 
        N24}), .CI(1'b0), .SUM({N39, N38, N37, N36, N35, N34, N33, N32}) );
  CNeuron_1_DW01_add_1_DW01_add_11 add_1_root_add_0_root_add_29_2_I4 ( .A({N15, 
        N14, N13, N12, N11, N10, N9, N8}), .B({N47, N46, N45, N44, N43, N42, 
        N41, N40}), .CI(1'b0), .SUM({N23, N22, N21, N20, N19, N18, N17, N16})
         );
  CNeuron_1_DW01_add_0_DW01_add_10 add_0_root_add_0_root_add_29_2_I4 ( .A({N39, 
        N38, N37, N36, N35, N34, N33, N32}), .B({N23, N22, N21, N20, N19, N18, 
        N17, N16}), .CI(1'b0), .SUM(ConvResult) );
  denrq1 \pixels_reg[0][7]  ( .D(InData[7]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][7] ) );
  denrq1 \pixels_reg[1][7]  ( .D(InData[15]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][7] ) );
  denrq1 \pixels_reg[3][7]  ( .D(InData[31]), .ENN(n4), .CP(clk), .Q(
        \pixels[3][7] ) );
  denrq1 \pixels_reg[2][7]  ( .D(InData[23]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][7] ) );
  denrq1 \pixels_reg[0][6]  ( .D(InData[6]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][6] ) );
  denrq1 \pixels_reg[1][6]  ( .D(InData[14]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][6] ) );
  denrq1 \pixels_reg[3][6]  ( .D(InData[30]), .ENN(n4), .CP(clk), .Q(
        \pixels[3][6] ) );
  denrq1 \pixels_reg[2][6]  ( .D(InData[22]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][6] ) );
  denrq1 \pixels_reg[0][3]  ( .D(InData[3]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][3] ) );
  denrq1 \pixels_reg[0][5]  ( .D(InData[5]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][5] ) );
  denrq1 \pixels_reg[1][3]  ( .D(InData[11]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][3] ) );
  denrq1 \pixels_reg[3][3]  ( .D(InData[27]), .ENN(n4), .CP(clk), .Q(
        \pixels[3][3] ) );
  denrq1 \pixels_reg[2][3]  ( .D(InData[19]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][3] ) );
  denrq1 \pixels_reg[1][5]  ( .D(InData[13]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][5] ) );
  denrq1 \pixels_reg[0][4]  ( .D(InData[4]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][4] ) );
  denrq1 \pixels_reg[3][5]  ( .D(InData[29]), .ENN(n4), .CP(clk), .Q(
        \pixels[3][5] ) );
  denrq1 \pixels_reg[2][5]  ( .D(InData[21]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][5] ) );
  denrq1 \pixels_reg[1][4]  ( .D(InData[12]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][4] ) );
  denrq1 \pixels_reg[3][4]  ( .D(InData[28]), .ENN(n4), .CP(clk), .Q(
        \pixels[3][4] ) );
  denrq1 \pixels_reg[2][4]  ( .D(InData[20]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][4] ) );
  denrq1 \pixels_reg[0][1]  ( .D(InData[1]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][1] ) );
  denrq1 \pixels_reg[1][1]  ( .D(InData[9]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][1] ) );
  denrq1 \pixels_reg[3][1]  ( .D(InData[25]), .ENN(n3), .CP(clk), .Q(
        \pixels[3][1] ) );
  denrq1 \pixels_reg[2][1]  ( .D(InData[17]), .ENN(n2), .CP(clk), .Q(
        \pixels[2][1] ) );
  denrq1 \pixels_reg[0][2]  ( .D(InData[2]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][2] ) );
  denrq1 \pixels_reg[0][0]  ( .D(InData[0]), .ENN(n1), .CP(clk), .Q(
        \pixels[0][0] ) );
  denrq1 \pixels_reg[1][2]  ( .D(InData[10]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][2] ) );
  denrq1 \pixels_reg[1][0]  ( .D(InData[8]), .ENN(n1), .CP(clk), .Q(
        \pixels[1][0] ) );
  denrq1 \pixels_reg[3][2]  ( .D(InData[26]), .ENN(n3), .CP(clk), .Q(
        \pixels[3][2] ) );
  denrq1 \pixels_reg[2][2]  ( .D(InData[18]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][2] ) );
  denrq1 \pixels_reg[3][0]  ( .D(InData[24]), .ENN(n3), .CP(clk), .Q(
        \pixels[3][0] ) );
  denrq1 \pixels_reg[2][0]  ( .D(InData[16]), .ENN(n2), .CP(clk), .Q(
        \pixels[2][0] ) );
  buffd1 U2 ( .I(LoadWeights), .Z(n1) );
  buffd1 U3 ( .I(LoadWeights), .Z(n2) );
  buffd1 U4 ( .I(LoadWeights), .Z(n3) );
  buffd1 U5 ( .I(LoadWeights), .Z(n4) );
endmodule


module Pooling_0 ( clk, En, ConvResult, .PooledPixels({\PooledPixels[3][7] , 
        \PooledPixels[3][6] , \PooledPixels[3][5] , \PooledPixels[3][4] , 
        \PooledPixels[3][3] , \PooledPixels[3][2] , \PooledPixels[3][1] , 
        \PooledPixels[3][0] , \PooledPixels[2][7] , \PooledPixels[2][6] , 
        \PooledPixels[2][5] , \PooledPixels[2][4] , \PooledPixels[2][3] , 
        \PooledPixels[2][2] , \PooledPixels[2][1] , \PooledPixels[2][0] , 
        \PooledPixels[1][7] , \PooledPixels[1][6] , \PooledPixels[1][5] , 
        \PooledPixels[1][4] , \PooledPixels[1][3] , \PooledPixels[1][2] , 
        \PooledPixels[1][1] , \PooledPixels[1][0] , \PooledPixels[0][7] , 
        \PooledPixels[0][6] , \PooledPixels[0][5] , \PooledPixels[0][4] , 
        \PooledPixels[0][3] , \PooledPixels[0][2] , \PooledPixels[0][1] , 
        \PooledPixels[0][0] }) );
  input [7:0] ConvResult;
  input clk, En;
  output \PooledPixels[3][7] , \PooledPixels[3][6] , \PooledPixels[3][5] ,
         \PooledPixels[3][4] , \PooledPixels[3][3] , \PooledPixels[3][2] ,
         \PooledPixels[3][1] , \PooledPixels[3][0] , \PooledPixels[2][7] ,
         \PooledPixels[2][6] , \PooledPixels[2][5] , \PooledPixels[2][4] ,
         \PooledPixels[2][3] , \PooledPixels[2][2] , \PooledPixels[2][1] ,
         \PooledPixels[2][0] , \PooledPixels[1][7] , \PooledPixels[1][6] ,
         \PooledPixels[1][5] , \PooledPixels[1][4] , \PooledPixels[1][3] ,
         \PooledPixels[1][2] , \PooledPixels[1][1] , \PooledPixels[1][0] ,
         \PooledPixels[0][7] , \PooledPixels[0][6] , \PooledPixels[0][5] ,
         \PooledPixels[0][4] , \PooledPixels[0][3] , \PooledPixels[0][2] ,
         \PooledPixels[0][1] , \PooledPixels[0][0] ;
  wire   \convolution[3][7] , \convolution[3][6] , \convolution[3][5] ,
         \convolution[3][4] , \convolution[3][3] , \convolution[3][2] ,
         \convolution[3][1] , \convolution[3][0] , \convolution[2][7] ,
         \convolution[2][6] , \convolution[2][5] , \convolution[2][4] ,
         \convolution[2][3] , \convolution[2][2] , \convolution[2][1] ,
         \convolution[2][0] , \convolution[1][7] , \convolution[1][6] ,
         \convolution[1][5] , \convolution[1][4] , \convolution[1][3] ,
         \convolution[1][2] , \convolution[1][1] , \convolution[1][0] ,
         \convolution[0][7] , \convolution[0][6] , \convolution[0][5] ,
         \convolution[0][4] , \convolution[0][3] , \convolution[0][2] ,
         \convolution[0][1] , \convolution[0][0] , N0, N2, N4, N6, n1, n2, n3,
         n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20;

  or02d0 U3 ( .A1(\PooledPixels[0][0] ), .A2(En), .Z(n1) );
  or02d0 U4 ( .A1(\PooledPixels[1][0] ), .A2(En), .Z(n2) );
  or02d0 U5 ( .A1(\PooledPixels[2][0] ), .A2(En), .Z(n3) );
  or02d0 U6 ( .A1(\PooledPixels[3][0] ), .A2(En), .Z(n4) );
  dfnrq1 \convolution_reg[3][7]  ( .D(\convolution[2][7] ), .CP(clk), .Q(
        \convolution[3][7] ) );
  dfnrq1 \convolution_reg[0][7]  ( .D(ConvResult[7]), .CP(clk), .Q(
        \convolution[0][7] ) );
  dfnrq1 \convolution_reg[1][7]  ( .D(\convolution[0][7] ), .CP(clk), .Q(
        \convolution[1][7] ) );
  dfnrq1 \convolution_reg[2][7]  ( .D(\convolution[1][7] ), .CP(clk), .Q(
        \convolution[2][7] ) );
  dfnrq1 \convolution_reg[3][3]  ( .D(\convolution[2][3] ), .CP(clk), .Q(
        \convolution[3][3] ) );
  dfnrq1 \convolution_reg[0][3]  ( .D(ConvResult[3]), .CP(clk), .Q(
        \convolution[0][3] ) );
  dfnrq1 \convolution_reg[1][3]  ( .D(\convolution[0][3] ), .CP(clk), .Q(
        \convolution[1][3] ) );
  dfnrq1 \convolution_reg[2][3]  ( .D(\convolution[1][3] ), .CP(clk), .Q(
        \convolution[2][3] ) );
  dfnrq1 \convolution_reg[3][5]  ( .D(\convolution[2][5] ), .CP(clk), .Q(
        \convolution[3][5] ) );
  dfnrq1 \convolution_reg[3][1]  ( .D(\convolution[2][1] ), .CP(clk), .Q(
        \convolution[3][1] ) );
  dfnrq1 \convolution_reg[3][2]  ( .D(\convolution[2][2] ), .CP(clk), .Q(
        \convolution[3][2] ) );
  dfnrq1 \convolution_reg[0][5]  ( .D(ConvResult[5]), .CP(clk), .Q(
        \convolution[0][5] ) );
  dfnrq1 \convolution_reg[1][5]  ( .D(\convolution[0][5] ), .CP(clk), .Q(
        \convolution[1][5] ) );
  dfnrq1 \convolution_reg[2][5]  ( .D(\convolution[1][5] ), .CP(clk), .Q(
        \convolution[2][5] ) );
  dfnrq1 \convolution_reg[0][1]  ( .D(ConvResult[1]), .CP(clk), .Q(
        \convolution[0][1] ) );
  dfnrq1 \convolution_reg[1][1]  ( .D(\convolution[0][1] ), .CP(clk), .Q(
        \convolution[1][1] ) );
  dfnrq1 \convolution_reg[2][1]  ( .D(\convolution[1][1] ), .CP(clk), .Q(
        \convolution[2][1] ) );
  dfnrq1 \convolution_reg[0][2]  ( .D(ConvResult[2]), .CP(clk), .Q(
        \convolution[0][2] ) );
  dfnrq1 \convolution_reg[1][2]  ( .D(\convolution[0][2] ), .CP(clk), .Q(
        \convolution[1][2] ) );
  dfnrq1 \convolution_reg[2][2]  ( .D(\convolution[1][2] ), .CP(clk), .Q(
        \convolution[2][2] ) );
  dfnrq1 \convolution_reg[3][0]  ( .D(\convolution[2][0] ), .CP(clk), .Q(
        \convolution[3][0] ) );
  dfnrq1 \convolution_reg[3][6]  ( .D(\convolution[2][6] ), .CP(clk), .Q(
        \convolution[3][6] ) );
  dfnrq1 \convolution_reg[0][0]  ( .D(ConvResult[0]), .CP(clk), .Q(
        \convolution[0][0] ) );
  dfnrq1 \convolution_reg[1][0]  ( .D(\convolution[0][0] ), .CP(clk), .Q(
        \convolution[1][0] ) );
  dfnrq1 \convolution_reg[2][0]  ( .D(\convolution[1][0] ), .CP(clk), .Q(
        \convolution[2][0] ) );
  dfnrq1 \convolution_reg[0][6]  ( .D(ConvResult[6]), .CP(clk), .Q(
        \convolution[0][6] ) );
  dfnrq1 \convolution_reg[1][6]  ( .D(\convolution[0][6] ), .CP(clk), .Q(
        \convolution[1][6] ) );
  dfnrq1 \convolution_reg[2][6]  ( .D(\convolution[1][6] ), .CP(clk), .Q(
        \convolution[2][6] ) );
  dfnrq1 \convolution_reg[3][4]  ( .D(\convolution[2][4] ), .CP(clk), .Q(
        \convolution[3][4] ) );
  dfnrq1 \convolution_reg[0][4]  ( .D(ConvResult[4]), .CP(clk), .Q(
        \convolution[0][4] ) );
  dfnrq1 \convolution_reg[1][4]  ( .D(\convolution[0][4] ), .CP(clk), .Q(
        \convolution[1][4] ) );
  dfnrq1 \convolution_reg[2][4]  ( .D(\convolution[1][4] ), .CP(clk), .Q(
        \convolution[2][4] ) );
  denrq1 \PooledReg_reg[2][7]  ( .D(n19), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[2][7] ) );
  denrq1 \PooledReg_reg[0][7]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][7] ) );
  denrq1 \PooledReg_reg[1][7]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][7] ) );
  denrq1 \PooledReg_reg[3][7]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][7] ) );
  denrq1 \PooledReg_reg[2][6]  ( .D(n19), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[2][6] ) );
  denrq1 \PooledReg_reg[0][6]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][6] ) );
  denrq1 \PooledReg_reg[1][6]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][6] ) );
  denrq1 \PooledReg_reg[3][6]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][6] ) );
  denrq1 \PooledReg_reg[2][3]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][3] ) );
  denrq1 \PooledReg_reg[0][3]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][3] ) );
  denrq1 \PooledReg_reg[2][5]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][5] ) );
  denrq1 \PooledReg_reg[0][5]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][5] ) );
  denrq1 \PooledReg_reg[1][3]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][3] ) );
  denrq1 \PooledReg_reg[3][3]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][3] ) );
  denrq1 \PooledReg_reg[2][4]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][4] ) );
  denrq1 \PooledReg_reg[0][4]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][4] ) );
  denrq1 \PooledReg_reg[1][5]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][5] ) );
  denrq1 \PooledReg_reg[3][5]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][5] ) );
  denrq1 \PooledReg_reg[1][4]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][4] ) );
  denrq1 \PooledReg_reg[3][4]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][4] ) );
  denrq1 \PooledReg_reg[2][1]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][1] ) );
  denrq1 \PooledReg_reg[0][1]  ( .D(n17), .ENN(n5), .CP(clk), .Q(
        \PooledPixels[0][1] ) );
  denrq1 \PooledReg_reg[1][1]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][1] ) );
  denrq1 \PooledReg_reg[3][1]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][1] ) );
  denrq1 \PooledReg_reg[2][2]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][2] ) );
  denrq1 \PooledReg_reg[0][2]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][2] ) );
  denrq1 \PooledReg_reg[1][2]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][2] ) );
  denrq1 \PooledReg_reg[3][2]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][2] ) );
  dfnrq1 \PooledReg_reg[2][0]  ( .D(n3), .CP(clk), .Q(\PooledPixels[2][0] ) );
  dfnrq1 \PooledReg_reg[0][0]  ( .D(n1), .CP(clk), .Q(\PooledPixels[0][0] ) );
  dfnrq1 \PooledReg_reg[1][0]  ( .D(n2), .CP(clk), .Q(\PooledPixels[1][0] ) );
  dfnrq1 \PooledReg_reg[3][0]  ( .D(n4), .CP(clk), .Q(\PooledPixels[3][0] ) );
  inv0d0 U7 ( .I(En), .ZN(n5) );
  buffd1 U8 ( .I(n5), .Z(n8) );
  buffd1 U9 ( .I(n5), .Z(n7) );
  buffd1 U10 ( .I(n5), .Z(n6) );
  inv0d0 U11 ( .I(N0), .ZN(n17) );
  inv0d0 U12 ( .I(N2), .ZN(n18) );
  inv0d0 U13 ( .I(N4), .ZN(n19) );
  inv0d0 U14 ( .I(N6), .ZN(n20) );
  nr03d0 U15 ( .A1(\convolution[0][4] ), .A2(\convolution[0][6] ), .A3(
        \convolution[0][5] ), .ZN(n10) );
  aoi211d1 U16 ( .C1(\convolution[0][1] ), .C2(\convolution[0][0] ), .A(
        \convolution[0][3] ), .B(\convolution[0][2] ), .ZN(n9) );
  oai22d1 U17 ( .A1(\convolution[0][7] ), .A2(n10), .B1(\convolution[0][7] ), 
        .B2(n9), .ZN(N0) );
  nr03d0 U18 ( .A1(\convolution[1][4] ), .A2(\convolution[1][6] ), .A3(
        \convolution[1][5] ), .ZN(n12) );
  aoi211d1 U19 ( .C1(\convolution[1][1] ), .C2(\convolution[1][0] ), .A(
        \convolution[1][3] ), .B(\convolution[1][2] ), .ZN(n11) );
  oai22d1 U20 ( .A1(\convolution[1][7] ), .A2(n12), .B1(\convolution[1][7] ), 
        .B2(n11), .ZN(N2) );
  nr03d0 U21 ( .A1(\convolution[2][4] ), .A2(\convolution[2][6] ), .A3(
        \convolution[2][5] ), .ZN(n14) );
  aoi211d1 U22 ( .C1(\convolution[2][1] ), .C2(\convolution[2][0] ), .A(
        \convolution[2][3] ), .B(\convolution[2][2] ), .ZN(n13) );
  oai22d1 U23 ( .A1(\convolution[2][7] ), .A2(n14), .B1(\convolution[2][7] ), 
        .B2(n13), .ZN(N4) );
  nr03d0 U24 ( .A1(\convolution[3][4] ), .A2(\convolution[3][6] ), .A3(
        \convolution[3][5] ), .ZN(n16) );
  aoi211d1 U25 ( .C1(\convolution[3][1] ), .C2(\convolution[3][0] ), .A(
        \convolution[3][3] ), .B(\convolution[3][2] ), .ZN(n15) );
  oai22d1 U26 ( .A1(\convolution[3][7] ), .A2(n16), .B1(\convolution[3][7] ), 
        .B2(n15), .ZN(N6) );
endmodule


module Pooling_1 ( clk, En, ConvResult, .PooledPixels({\PooledPixels[3][7] , 
        \PooledPixels[3][6] , \PooledPixels[3][5] , \PooledPixels[3][4] , 
        \PooledPixels[3][3] , \PooledPixels[3][2] , \PooledPixels[3][1] , 
        \PooledPixels[3][0] , \PooledPixels[2][7] , \PooledPixels[2][6] , 
        \PooledPixels[2][5] , \PooledPixels[2][4] , \PooledPixels[2][3] , 
        \PooledPixels[2][2] , \PooledPixels[2][1] , \PooledPixels[2][0] , 
        \PooledPixels[1][7] , \PooledPixels[1][6] , \PooledPixels[1][5] , 
        \PooledPixels[1][4] , \PooledPixels[1][3] , \PooledPixels[1][2] , 
        \PooledPixels[1][1] , \PooledPixels[1][0] , \PooledPixels[0][7] , 
        \PooledPixels[0][6] , \PooledPixels[0][5] , \PooledPixels[0][4] , 
        \PooledPixels[0][3] , \PooledPixels[0][2] , \PooledPixels[0][1] , 
        \PooledPixels[0][0] }) );
  input [7:0] ConvResult;
  input clk, En;
  output \PooledPixels[3][7] , \PooledPixels[3][6] , \PooledPixels[3][5] ,
         \PooledPixels[3][4] , \PooledPixels[3][3] , \PooledPixels[3][2] ,
         \PooledPixels[3][1] , \PooledPixels[3][0] , \PooledPixels[2][7] ,
         \PooledPixels[2][6] , \PooledPixels[2][5] , \PooledPixels[2][4] ,
         \PooledPixels[2][3] , \PooledPixels[2][2] , \PooledPixels[2][1] ,
         \PooledPixels[2][0] , \PooledPixels[1][7] , \PooledPixels[1][6] ,
         \PooledPixels[1][5] , \PooledPixels[1][4] , \PooledPixels[1][3] ,
         \PooledPixels[1][2] , \PooledPixels[1][1] , \PooledPixels[1][0] ,
         \PooledPixels[0][7] , \PooledPixels[0][6] , \PooledPixels[0][5] ,
         \PooledPixels[0][4] , \PooledPixels[0][3] , \PooledPixels[0][2] ,
         \PooledPixels[0][1] , \PooledPixels[0][0] ;
  wire   \convolution[3][7] , \convolution[3][6] , \convolution[3][5] ,
         \convolution[3][4] , \convolution[3][3] , \convolution[3][2] ,
         \convolution[3][1] , \convolution[3][0] , \convolution[2][7] ,
         \convolution[2][6] , \convolution[2][5] , \convolution[2][4] ,
         \convolution[2][3] , \convolution[2][2] , \convolution[2][1] ,
         \convolution[2][0] , \convolution[1][7] , \convolution[1][6] ,
         \convolution[1][5] , \convolution[1][4] , \convolution[1][3] ,
         \convolution[1][2] , \convolution[1][1] , \convolution[1][0] ,
         \convolution[0][7] , \convolution[0][6] , \convolution[0][5] ,
         \convolution[0][4] , \convolution[0][3] , \convolution[0][2] ,
         \convolution[0][1] , \convolution[0][0] , N0, N2, N4, N6, n5, n6, n7,
         n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21,
         n22, n23, n24;

  or02d0 U3 ( .A1(\PooledPixels[0][0] ), .A2(En), .Z(n24) );
  or02d0 U4 ( .A1(\PooledPixels[1][0] ), .A2(En), .Z(n23) );
  or02d0 U5 ( .A1(\PooledPixels[2][0] ), .A2(En), .Z(n22) );
  or02d0 U6 ( .A1(\PooledPixels[3][0] ), .A2(En), .Z(n21) );
  dfnrq1 \convolution_reg[3][7]  ( .D(\convolution[2][7] ), .CP(clk), .Q(
        \convolution[3][7] ) );
  dfnrq1 \convolution_reg[0][7]  ( .D(ConvResult[7]), .CP(clk), .Q(
        \convolution[0][7] ) );
  dfnrq1 \convolution_reg[1][7]  ( .D(\convolution[0][7] ), .CP(clk), .Q(
        \convolution[1][7] ) );
  dfnrq1 \convolution_reg[2][7]  ( .D(\convolution[1][7] ), .CP(clk), .Q(
        \convolution[2][7] ) );
  dfnrq1 \convolution_reg[3][3]  ( .D(\convolution[2][3] ), .CP(clk), .Q(
        \convolution[3][3] ) );
  dfnrq1 \convolution_reg[0][3]  ( .D(ConvResult[3]), .CP(clk), .Q(
        \convolution[0][3] ) );
  dfnrq1 \convolution_reg[1][3]  ( .D(\convolution[0][3] ), .CP(clk), .Q(
        \convolution[1][3] ) );
  dfnrq1 \convolution_reg[2][3]  ( .D(\convolution[1][3] ), .CP(clk), .Q(
        \convolution[2][3] ) );
  dfnrq1 \convolution_reg[3][5]  ( .D(\convolution[2][5] ), .CP(clk), .Q(
        \convolution[3][5] ) );
  dfnrq1 \convolution_reg[3][1]  ( .D(\convolution[2][1] ), .CP(clk), .Q(
        \convolution[3][1] ) );
  dfnrq1 \convolution_reg[3][2]  ( .D(\convolution[2][2] ), .CP(clk), .Q(
        \convolution[3][2] ) );
  dfnrq1 \convolution_reg[0][5]  ( .D(ConvResult[5]), .CP(clk), .Q(
        \convolution[0][5] ) );
  dfnrq1 \convolution_reg[1][5]  ( .D(\convolution[0][5] ), .CP(clk), .Q(
        \convolution[1][5] ) );
  dfnrq1 \convolution_reg[2][5]  ( .D(\convolution[1][5] ), .CP(clk), .Q(
        \convolution[2][5] ) );
  dfnrq1 \convolution_reg[0][1]  ( .D(ConvResult[1]), .CP(clk), .Q(
        \convolution[0][1] ) );
  dfnrq1 \convolution_reg[1][1]  ( .D(\convolution[0][1] ), .CP(clk), .Q(
        \convolution[1][1] ) );
  dfnrq1 \convolution_reg[2][1]  ( .D(\convolution[1][1] ), .CP(clk), .Q(
        \convolution[2][1] ) );
  dfnrq1 \convolution_reg[0][2]  ( .D(ConvResult[2]), .CP(clk), .Q(
        \convolution[0][2] ) );
  dfnrq1 \convolution_reg[1][2]  ( .D(\convolution[0][2] ), .CP(clk), .Q(
        \convolution[1][2] ) );
  dfnrq1 \convolution_reg[2][2]  ( .D(\convolution[1][2] ), .CP(clk), .Q(
        \convolution[2][2] ) );
  dfnrq1 \convolution_reg[3][0]  ( .D(\convolution[2][0] ), .CP(clk), .Q(
        \convolution[3][0] ) );
  dfnrq1 \convolution_reg[3][6]  ( .D(\convolution[2][6] ), .CP(clk), .Q(
        \convolution[3][6] ) );
  dfnrq1 \convolution_reg[0][0]  ( .D(ConvResult[0]), .CP(clk), .Q(
        \convolution[0][0] ) );
  dfnrq1 \convolution_reg[1][0]  ( .D(\convolution[0][0] ), .CP(clk), .Q(
        \convolution[1][0] ) );
  dfnrq1 \convolution_reg[2][0]  ( .D(\convolution[1][0] ), .CP(clk), .Q(
        \convolution[2][0] ) );
  dfnrq1 \convolution_reg[0][6]  ( .D(ConvResult[6]), .CP(clk), .Q(
        \convolution[0][6] ) );
  dfnrq1 \convolution_reg[1][6]  ( .D(\convolution[0][6] ), .CP(clk), .Q(
        \convolution[1][6] ) );
  dfnrq1 \convolution_reg[2][6]  ( .D(\convolution[1][6] ), .CP(clk), .Q(
        \convolution[2][6] ) );
  dfnrq1 \convolution_reg[3][4]  ( .D(\convolution[2][4] ), .CP(clk), .Q(
        \convolution[3][4] ) );
  dfnrq1 \convolution_reg[0][4]  ( .D(ConvResult[4]), .CP(clk), .Q(
        \convolution[0][4] ) );
  dfnrq1 \convolution_reg[1][4]  ( .D(\convolution[0][4] ), .CP(clk), .Q(
        \convolution[1][4] ) );
  dfnrq1 \convolution_reg[2][4]  ( .D(\convolution[1][4] ), .CP(clk), .Q(
        \convolution[2][4] ) );
  denrq1 \PooledReg_reg[0][7]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][7] ) );
  denrq1 \PooledReg_reg[2][7]  ( .D(n19), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[2][7] ) );
  denrq1 \PooledReg_reg[1][7]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][7] ) );
  denrq1 \PooledReg_reg[3][7]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][7] ) );
  denrq1 \PooledReg_reg[0][6]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][6] ) );
  denrq1 \PooledReg_reg[2][6]  ( .D(n19), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[2][6] ) );
  denrq1 \PooledReg_reg[1][6]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][6] ) );
  denrq1 \PooledReg_reg[3][6]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][6] ) );
  denrq1 \PooledReg_reg[0][3]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][3] ) );
  denrq1 \PooledReg_reg[2][3]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][3] ) );
  denrq1 \PooledReg_reg[0][5]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][5] ) );
  denrq1 \PooledReg_reg[2][5]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][5] ) );
  denrq1 \PooledReg_reg[1][3]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][3] ) );
  denrq1 \PooledReg_reg[3][3]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][3] ) );
  denrq1 \PooledReg_reg[1][5]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][5] ) );
  denrq1 \PooledReg_reg[0][4]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][4] ) );
  denrq1 \PooledReg_reg[3][5]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][5] ) );
  denrq1 \PooledReg_reg[2][4]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][4] ) );
  denrq1 \PooledReg_reg[1][4]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][4] ) );
  denrq1 \PooledReg_reg[3][4]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][4] ) );
  denrq1 \PooledReg_reg[0][1]  ( .D(n17), .ENN(n5), .CP(clk), .Q(
        \PooledPixels[0][1] ) );
  denrq1 \PooledReg_reg[2][1]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][1] ) );
  denrq1 \PooledReg_reg[1][1]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][1] ) );
  denrq1 \PooledReg_reg[3][1]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][1] ) );
  denrq1 \PooledReg_reg[0][2]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][2] ) );
  denrq1 \PooledReg_reg[2][2]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][2] ) );
  denrq1 \PooledReg_reg[1][2]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][2] ) );
  denrq1 \PooledReg_reg[3][2]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][2] ) );
  dfnrq1 \PooledReg_reg[0][0]  ( .D(n24), .CP(clk), .Q(\PooledPixels[0][0] )
         );
  dfnrq1 \PooledReg_reg[2][0]  ( .D(n22), .CP(clk), .Q(\PooledPixels[2][0] )
         );
  dfnrq1 \PooledReg_reg[1][0]  ( .D(n23), .CP(clk), .Q(\PooledPixels[1][0] )
         );
  dfnrq1 \PooledReg_reg[3][0]  ( .D(n21), .CP(clk), .Q(\PooledPixels[3][0] )
         );
  inv0d0 U7 ( .I(En), .ZN(n5) );
  buffd1 U8 ( .I(n5), .Z(n8) );
  buffd1 U9 ( .I(n5), .Z(n7) );
  buffd1 U10 ( .I(n5), .Z(n6) );
  inv0d0 U11 ( .I(N0), .ZN(n17) );
  inv0d0 U12 ( .I(N2), .ZN(n18) );
  inv0d0 U13 ( .I(N4), .ZN(n19) );
  inv0d0 U14 ( .I(N6), .ZN(n20) );
  nr03d0 U15 ( .A1(\convolution[0][4] ), .A2(\convolution[0][6] ), .A3(
        \convolution[0][5] ), .ZN(n10) );
  aoi211d1 U16 ( .C1(\convolution[0][1] ), .C2(\convolution[0][0] ), .A(
        \convolution[0][3] ), .B(\convolution[0][2] ), .ZN(n9) );
  oai22d1 U17 ( .A1(\convolution[0][7] ), .A2(n10), .B1(\convolution[0][7] ), 
        .B2(n9), .ZN(N0) );
  nr03d0 U18 ( .A1(\convolution[1][4] ), .A2(\convolution[1][6] ), .A3(
        \convolution[1][5] ), .ZN(n12) );
  aoi211d1 U19 ( .C1(\convolution[1][1] ), .C2(\convolution[1][0] ), .A(
        \convolution[1][3] ), .B(\convolution[1][2] ), .ZN(n11) );
  oai22d1 U20 ( .A1(\convolution[1][7] ), .A2(n12), .B1(\convolution[1][7] ), 
        .B2(n11), .ZN(N2) );
  nr03d0 U21 ( .A1(\convolution[2][4] ), .A2(\convolution[2][6] ), .A3(
        \convolution[2][5] ), .ZN(n14) );
  aoi211d1 U22 ( .C1(\convolution[2][1] ), .C2(\convolution[2][0] ), .A(
        \convolution[2][3] ), .B(\convolution[2][2] ), .ZN(n13) );
  oai22d1 U23 ( .A1(\convolution[2][7] ), .A2(n14), .B1(\convolution[2][7] ), 
        .B2(n13), .ZN(N4) );
  nr03d0 U24 ( .A1(\convolution[3][4] ), .A2(\convolution[3][6] ), .A3(
        \convolution[3][5] ), .ZN(n16) );
  aoi211d1 U25 ( .C1(\convolution[3][1] ), .C2(\convolution[3][0] ), .A(
        \convolution[3][3] ), .B(\convolution[3][2] ), .ZN(n15) );
  oai22d1 U26 ( .A1(\convolution[3][7] ), .A2(n16), .B1(\convolution[3][7] ), 
        .B2(n15), .ZN(N6) );
endmodule


module FCNeuron_DW_mult_uns_7 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[5]), .ZN(n138) );
  inv0d0 U93 ( .I(b[6]), .ZN(n137) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module FCNeuron_DW_mult_uns_6 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[5]), .ZN(n138) );
  inv0d0 U93 ( .I(b[6]), .ZN(n137) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module FCNeuron_DW_mult_uns_5 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[5]), .ZN(n138) );
  inv0d0 U93 ( .I(b[6]), .ZN(n137) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module FCNeuron_DW_mult_uns_4 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[5]), .ZN(n138) );
  inv0d0 U93 ( .I(b[6]), .ZN(n137) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module FCNeuron_DW_mult_uns_3 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module FCNeuron_DW_mult_uns_2 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module FCNeuron_DW_mult_uns_1 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module FCNeuron_DW_mult_uns_0 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n46, n48, n49, n51, n52, n53, n55,
         n56, n57, n58, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71,
         n73, n74, n75, n76, n77, n78, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158;

  ad01d1 U3 ( .A(n15), .B(n24), .CI(n3), .CO(n2), .S(product[6]) );
  ad01d1 U4 ( .A(n25), .B(n32), .CI(n4), .CO(n3), .S(product[5]) );
  ad01d1 U5 ( .A(n33), .B(n38), .CI(n5), .CO(n4), .S(product[4]) );
  ad01d1 U6 ( .A(n39), .B(n41), .CI(n6), .CO(n5), .S(product[3]) );
  ad01d1 U7 ( .A(n7), .B(n64), .CI(n43), .CO(n6), .S(product[2]) );
  ah01d1 U8 ( .A(n78), .B(n71), .CO(n7), .S(product[1]) );
  ad01d1 U15 ( .A(n26), .B(n19), .CI(n17), .CO(n14), .S(n15) );
  ad01d1 U16 ( .A(n28), .B(n23), .CI(n21), .CO(n16), .S(n17) );
  ad01d1 U17 ( .A(n55), .B(n60), .CI(n30), .CO(n18), .S(n19) );
  ad01d1 U18 ( .A(n51), .B(n73), .CI(n66), .CO(n20), .S(n21) );
  ah01d1 U19 ( .A(n46), .B(n48), .CO(n22), .S(n23) );
  ad01d1 U20 ( .A(n29), .B(n34), .CI(n27), .CO(n24), .S(n25) );
  ad01d1 U21 ( .A(n36), .B(n67), .CI(n31), .CO(n26), .S(n27) );
  ad01d1 U22 ( .A(n56), .B(n74), .CI(n61), .CO(n28), .S(n29) );
  ah01d1 U23 ( .A(n49), .B(n52), .CO(n30), .S(n31) );
  ad01d1 U24 ( .A(n37), .B(n40), .CI(n35), .CO(n32), .S(n33) );
  ad01d1 U25 ( .A(n62), .B(n75), .CI(n68), .CO(n34), .S(n35) );
  ah01d1 U26 ( .A(n53), .B(n57), .CO(n36), .S(n37) );
  ad01d1 U27 ( .A(n69), .B(n76), .CI(n42), .CO(n38), .S(n39) );
  ah01d1 U28 ( .A(n58), .B(n63), .CO(n40), .S(n41) );
  ah01d1 U29 ( .A(n70), .B(n77), .CO(n42), .S(n43) );
  inv0d0 U84 ( .I(b[1]), .ZN(n142) );
  inv0d0 U85 ( .I(b[3]), .ZN(n140) );
  inv0d0 U86 ( .I(b[4]), .ZN(n139) );
  inv0d0 U87 ( .I(b[2]), .ZN(n141) );
  inv0d0 U88 ( .I(b[0]), .ZN(n143) );
  inv0d0 U89 ( .I(a[0]), .ZN(n136) );
  inv0d0 U90 ( .I(a[2]), .ZN(n134) );
  inv0d0 U91 ( .I(a[1]), .ZN(n135) );
  inv0d0 U92 ( .I(b[6]), .ZN(n137) );
  inv0d0 U93 ( .I(b[5]), .ZN(n138) );
  inv0d0 U94 ( .I(a[4]), .ZN(n132) );
  inv0d0 U95 ( .I(a[5]), .ZN(n131) );
  inv0d0 U96 ( .I(a[3]), .ZN(n133) );
  xr03d1 U97 ( .A1(n144), .A2(n145), .A3(n146), .Z(product[7]) );
  xr03d1 U98 ( .A1(n18), .A2(n16), .A3(n147), .Z(n146) );
  xr02d1 U99 ( .A1(n20), .A2(n2), .Z(n147) );
  xr03d1 U100 ( .A1(n148), .A2(n149), .A3(n150), .Z(n145) );
  xr03d1 U101 ( .A1(n151), .A2(n152), .A3(n153), .Z(n150) );
  nd02d0 U102 ( .A1(b[1]), .A2(a[6]), .ZN(n153) );
  nd02d0 U103 ( .A1(b[0]), .A2(a[7]), .ZN(n152) );
  nd02d0 U104 ( .A1(b[5]), .A2(a[2]), .ZN(n151) );
  nr02d0 U105 ( .A1(n131), .A2(n141), .ZN(n149) );
  xr03d1 U106 ( .A1(n154), .A2(n22), .A3(n155), .Z(n148) );
  nd02d0 U107 ( .A1(b[7]), .A2(a[0]), .ZN(n155) );
  xr02d1 U108 ( .A1(n156), .A2(n157), .Z(n154) );
  nd02d0 U109 ( .A1(b[3]), .A2(a[4]), .ZN(n157) );
  nd02d0 U110 ( .A1(b[4]), .A2(a[3]), .ZN(n156) );
  xr02d1 U111 ( .A1(n14), .A2(n158), .Z(n144) );
  nr02d0 U112 ( .A1(n135), .A2(n137), .ZN(n158) );
  nr02d0 U113 ( .A1(n136), .A2(n143), .ZN(product[0]) );
  nr02d0 U114 ( .A1(n136), .A2(n142), .ZN(n78) );
  nr02d0 U115 ( .A1(n141), .A2(n136), .ZN(n77) );
  nr02d0 U116 ( .A1(n136), .A2(n140), .ZN(n76) );
  nr02d0 U117 ( .A1(n136), .A2(n139), .ZN(n75) );
  nr02d0 U118 ( .A1(n136), .A2(n138), .ZN(n74) );
  nr02d0 U119 ( .A1(n137), .A2(n136), .ZN(n73) );
  nr02d0 U120 ( .A1(n135), .A2(n143), .ZN(n71) );
  nr02d0 U121 ( .A1(n135), .A2(n142), .ZN(n70) );
  nr02d0 U122 ( .A1(n135), .A2(n141), .ZN(n69) );
  nr02d0 U123 ( .A1(n135), .A2(n140), .ZN(n68) );
  nr02d0 U124 ( .A1(n135), .A2(n139), .ZN(n67) );
  nr02d0 U125 ( .A1(n135), .A2(n138), .ZN(n66) );
  nr02d0 U126 ( .A1(n134), .A2(n143), .ZN(n64) );
  nr02d0 U127 ( .A1(n142), .A2(n134), .ZN(n63) );
  nr02d0 U128 ( .A1(n141), .A2(n134), .ZN(n62) );
  nr02d0 U129 ( .A1(n140), .A2(n134), .ZN(n61) );
  nr02d0 U130 ( .A1(n139), .A2(n134), .ZN(n60) );
  nr02d0 U131 ( .A1(n133), .A2(n143), .ZN(n58) );
  nr02d0 U132 ( .A1(n133), .A2(n142), .ZN(n57) );
  nr02d0 U133 ( .A1(n141), .A2(n133), .ZN(n56) );
  nr02d0 U134 ( .A1(n140), .A2(n133), .ZN(n55) );
  nr02d0 U135 ( .A1(n132), .A2(n143), .ZN(n53) );
  nr02d0 U136 ( .A1(n132), .A2(n142), .ZN(n52) );
  nr02d0 U137 ( .A1(n141), .A2(n132), .ZN(n51) );
  nr02d0 U138 ( .A1(n131), .A2(n143), .ZN(n49) );
  nr02d0 U139 ( .A1(n131), .A2(n142), .ZN(n48) );
  an02d0 U140 ( .A1(a[6]), .A2(b[0]), .Z(n46) );
endmodule


module FCNeuron_DW01_add_6 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module FCNeuron_DW01_add_5 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module FCNeuron_DW01_add_4 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module FCNeuron_DW01_add_3 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module FCNeuron_DW01_add_2 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module FCNeuron_DW01_add_1 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module FCNeuron_DW01_add_0 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  ad01d0 U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .S(SUM[7]) );
  ad01d0 U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ad01d0 U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ad01d0 U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ad01d0 U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ad01d0 U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ad01d0 U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  an02d1 U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  xr02d1 U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module FCNeuron ( clk, PooledPixelsA, PooledPixelsB, WA, WB, result );
  input [31:0] PooledPixelsA;
  input [31:0] PooledPixelsB;
  input [31:0] WA;
  input [31:0] WB;
  output [7:0] result;
  input clk;
  wire   N99, N98, N97, N96, N95, N94, N93, N92, N91, N90, N9, N89, N88, N87,
         N86, N85, N84, N83, N82, N81, N80, N8, N79, N78, N77, N76, N75, N74,
         N73, N72, N71, N70, N7, N69, N68, N67, N66, N65, N64, N63, N62, N61,
         N60, N6, N59, N58, N57, N56, N55, N54, N53, N52, N51, N50, N5, N49,
         N48, N47, N46, N45, N44, N43, N42, N41, N40, N4, N39, N38, N37, N36,
         N35, N34, N33, N32, N31, N30, N3, N29, N28, N27, N26, N25, N24, N23,
         N22, N21, N20, N2, N19, N18, N17, N16, N15, N14, N13, N12, N111, N110,
         N11, N109, N108, N107, N106, N105, N104, N103, N102, N101, N100, N10,
         N1, N0;
  wire   [7:0] sum;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7, 
        SYNOPSYS_UNCONNECTED__8, SYNOPSYS_UNCONNECTED__9, 
        SYNOPSYS_UNCONNECTED__10, SYNOPSYS_UNCONNECTED__11, 
        SYNOPSYS_UNCONNECTED__12, SYNOPSYS_UNCONNECTED__13, 
        SYNOPSYS_UNCONNECTED__14, SYNOPSYS_UNCONNECTED__15, 
        SYNOPSYS_UNCONNECTED__16, SYNOPSYS_UNCONNECTED__17, 
        SYNOPSYS_UNCONNECTED__18, SYNOPSYS_UNCONNECTED__19, 
        SYNOPSYS_UNCONNECTED__20, SYNOPSYS_UNCONNECTED__21, 
        SYNOPSYS_UNCONNECTED__22, SYNOPSYS_UNCONNECTED__23, 
        SYNOPSYS_UNCONNECTED__24, SYNOPSYS_UNCONNECTED__25, 
        SYNOPSYS_UNCONNECTED__26, SYNOPSYS_UNCONNECTED__27, 
        SYNOPSYS_UNCONNECTED__28, SYNOPSYS_UNCONNECTED__29, 
        SYNOPSYS_UNCONNECTED__30, SYNOPSYS_UNCONNECTED__31, 
        SYNOPSYS_UNCONNECTED__32, SYNOPSYS_UNCONNECTED__33, 
        SYNOPSYS_UNCONNECTED__34, SYNOPSYS_UNCONNECTED__35, 
        SYNOPSYS_UNCONNECTED__36, SYNOPSYS_UNCONNECTED__37, 
        SYNOPSYS_UNCONNECTED__38, SYNOPSYS_UNCONNECTED__39, 
        SYNOPSYS_UNCONNECTED__40, SYNOPSYS_UNCONNECTED__41, 
        SYNOPSYS_UNCONNECTED__42, SYNOPSYS_UNCONNECTED__43, 
        SYNOPSYS_UNCONNECTED__44, SYNOPSYS_UNCONNECTED__45, 
        SYNOPSYS_UNCONNECTED__46, SYNOPSYS_UNCONNECTED__47, 
        SYNOPSYS_UNCONNECTED__48, SYNOPSYS_UNCONNECTED__49, 
        SYNOPSYS_UNCONNECTED__50, SYNOPSYS_UNCONNECTED__51, 
        SYNOPSYS_UNCONNECTED__52, SYNOPSYS_UNCONNECTED__53, 
        SYNOPSYS_UNCONNECTED__54, SYNOPSYS_UNCONNECTED__55, 
        SYNOPSYS_UNCONNECTED__56, SYNOPSYS_UNCONNECTED__57, 
        SYNOPSYS_UNCONNECTED__58, SYNOPSYS_UNCONNECTED__59, 
        SYNOPSYS_UNCONNECTED__60, SYNOPSYS_UNCONNECTED__61, 
        SYNOPSYS_UNCONNECTED__62, SYNOPSYS_UNCONNECTED__63;

  FCNeuron_DW_mult_uns_7 mult_13_4 ( .a(PooledPixelsA[31:24]), .b(WA[31:24]), 
        .product({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7, N47, N46, N45, N44, 
        N43, N42, N41, N40}) );
  FCNeuron_DW_mult_uns_6 mult_13_3 ( .a(PooledPixelsA[23:16]), .b(WA[23:16]), 
        .product({SYNOPSYS_UNCONNECTED__8, SYNOPSYS_UNCONNECTED__9, 
        SYNOPSYS_UNCONNECTED__10, SYNOPSYS_UNCONNECTED__11, 
        SYNOPSYS_UNCONNECTED__12, SYNOPSYS_UNCONNECTED__13, 
        SYNOPSYS_UNCONNECTED__14, SYNOPSYS_UNCONNECTED__15, N31, N30, N29, N28, 
        N27, N26, N25, N24}) );
  FCNeuron_DW_mult_uns_5 mult_13_2 ( .a(PooledPixelsA[15:8]), .b(WA[15:8]), 
        .product({SYNOPSYS_UNCONNECTED__16, SYNOPSYS_UNCONNECTED__17, 
        SYNOPSYS_UNCONNECTED__18, SYNOPSYS_UNCONNECTED__19, 
        SYNOPSYS_UNCONNECTED__20, SYNOPSYS_UNCONNECTED__21, 
        SYNOPSYS_UNCONNECTED__22, SYNOPSYS_UNCONNECTED__23, N15, N14, N13, N12, 
        N11, N10, N9, N8}) );
  FCNeuron_DW_mult_uns_4 mult_13 ( .a(PooledPixelsA[7:0]), .b(WA[7:0]), 
        .product({SYNOPSYS_UNCONNECTED__24, SYNOPSYS_UNCONNECTED__25, 
        SYNOPSYS_UNCONNECTED__26, SYNOPSYS_UNCONNECTED__27, 
        SYNOPSYS_UNCONNECTED__28, SYNOPSYS_UNCONNECTED__29, 
        SYNOPSYS_UNCONNECTED__30, SYNOPSYS_UNCONNECTED__31, N7, N6, N5, N4, N3, 
        N2, N1, N0}) );
  FCNeuron_DW_mult_uns_3 mult_13_8 ( .a(PooledPixelsB[31:24]), .b(WB[31:24]), 
        .product({SYNOPSYS_UNCONNECTED__32, SYNOPSYS_UNCONNECTED__33, 
        SYNOPSYS_UNCONNECTED__34, SYNOPSYS_UNCONNECTED__35, 
        SYNOPSYS_UNCONNECTED__36, SYNOPSYS_UNCONNECTED__37, 
        SYNOPSYS_UNCONNECTED__38, SYNOPSYS_UNCONNECTED__39, N111, N110, N109, 
        N108, N107, N106, N105, N104}) );
  FCNeuron_DW_mult_uns_2 mult_13_7 ( .a(PooledPixelsB[23:16]), .b(WB[23:16]), 
        .product({SYNOPSYS_UNCONNECTED__40, SYNOPSYS_UNCONNECTED__41, 
        SYNOPSYS_UNCONNECTED__42, SYNOPSYS_UNCONNECTED__43, 
        SYNOPSYS_UNCONNECTED__44, SYNOPSYS_UNCONNECTED__45, 
        SYNOPSYS_UNCONNECTED__46, SYNOPSYS_UNCONNECTED__47, N95, N94, N93, N92, 
        N91, N90, N89, N88}) );
  FCNeuron_DW_mult_uns_1 mult_13_6 ( .a(PooledPixelsB[15:8]), .b(WB[15:8]), 
        .product({SYNOPSYS_UNCONNECTED__48, SYNOPSYS_UNCONNECTED__49, 
        SYNOPSYS_UNCONNECTED__50, SYNOPSYS_UNCONNECTED__51, 
        SYNOPSYS_UNCONNECTED__52, SYNOPSYS_UNCONNECTED__53, 
        SYNOPSYS_UNCONNECTED__54, SYNOPSYS_UNCONNECTED__55, N79, N78, N77, N76, 
        N75, N74, N73, N72}) );
  FCNeuron_DW_mult_uns_0 mult_13_5 ( .a(PooledPixelsB[7:0]), .b(WB[7:0]), 
        .product({SYNOPSYS_UNCONNECTED__56, SYNOPSYS_UNCONNECTED__57, 
        SYNOPSYS_UNCONNECTED__58, SYNOPSYS_UNCONNECTED__59, 
        SYNOPSYS_UNCONNECTED__60, SYNOPSYS_UNCONNECTED__61, 
        SYNOPSYS_UNCONNECTED__62, SYNOPSYS_UNCONNECTED__63, N63, N62, N61, N60, 
        N59, N58, N57, N56}) );
  FCNeuron_DW01_add_6 add_3_root_add_0_root_add_13_7 ( .A({N15, N14, N13, N12, 
        N11, N10, N9, N8}), .B({N47, N46, N45, N44, N43, N42, N41, N40}), .CI(
        1'b0), .SUM({N39, N38, N37, N36, N35, N34, N33, N32}) );
  FCNeuron_DW01_add_5 add_6_root_add_0_root_add_13_7 ( .A({N63, N62, N61, N60, 
        N59, N58, N57, N56}), .B({N95, N94, N93, N92, N91, N90, N89, N88}), 
        .CI(1'b0), .SUM({N71, N70, N69, N68, N67, N66, N65, N64}) );
  FCNeuron_DW01_add_4 add_2_root_add_0_root_add_13_7 ( .A({N71, N70, N69, N68, 
        N67, N66, N65, N64}), .B({N39, N38, N37, N36, N35, N34, N33, N32}), 
        .CI(1'b0), .SUM({N23, N22, N21, N20, N19, N18, N17, N16}) );
  FCNeuron_DW01_add_3 add_5_root_add_0_root_add_13_7 ( .A({N79, N78, N77, N76, 
        N75, N74, N73, N72}), .B({N111, N110, N109, N108, N107, N106, N105, 
        N104}), .CI(1'b0), .SUM({N55, N54, N53, N52, N51, N50, N49, N48}) );
  FCNeuron_DW01_add_2 add_4_root_add_0_root_add_13_7 ( .A({N31, N30, N29, N28, 
        N27, N26, N25, N24}), .B({N7, N6, N5, N4, N3, N2, N1, N0}), .CI(1'b0), 
        .SUM({N103, N102, N101, N100, N99, N98, N97, N96}) );
  FCNeuron_DW01_add_1 add_1_root_add_0_root_add_13_7 ( .A({N103, N102, N101, 
        N100, N99, N98, N97, N96}), .B({N55, N54, N53, N52, N51, N50, N49, N48}), .CI(1'b0), .SUM({N87, N86, N85, N84, N83, N82, N81, N80}) );
  FCNeuron_DW01_add_0 add_0_root_add_0_root_add_13_7 ( .A({N23, N22, N21, N20, 
        N19, N18, N17, N16}), .B({N87, N86, N85, N84, N83, N82, N81, N80}), 
        .CI(1'b0), .SUM(sum) );
  dfnrq1 \result_reg[7]  ( .D(sum[7]), .CP(clk), .Q(result[7]) );
  dfnrq1 \result_reg[2]  ( .D(sum[2]), .CP(clk), .Q(result[2]) );
  dfnrq1 \result_reg[1]  ( .D(sum[1]), .CP(clk), .Q(result[1]) );
  dfnrq1 \result_reg[0]  ( .D(sum[0]), .CP(clk), .Q(result[0]) );
  dfnrq1 \result_reg[4]  ( .D(sum[4]), .CP(clk), .Q(result[4]) );
  dfnrq1 \result_reg[3]  ( .D(sum[3]), .CP(clk), .Q(result[3]) );
  dfnrq1 \result_reg[6]  ( .D(sum[6]), .CP(clk), .Q(result[6]) );
  dfnrq1 \result_reg[5]  ( .D(sum[5]), .CP(clk), .Q(result[5]) );
endmodule


module NeuralNet ( clk, rst, Learn, Classify, InData, result );
  input [31:0] InData;
  output [7:0] result;
  input clk, rst, Learn, Classify;
  wire   RotateWeights, LoadWeights, En, \PooledPixelsA[3][7] ,
         \PooledPixelsA[3][6] , \PooledPixelsA[3][5] , \PooledPixelsA[3][4] ,
         \PooledPixelsA[3][3] , \PooledPixelsA[3][2] , \PooledPixelsA[3][1] ,
         \PooledPixelsA[3][0] , \PooledPixelsA[2][7] , \PooledPixelsA[2][6] ,
         \PooledPixelsA[2][5] , \PooledPixelsA[2][4] , \PooledPixelsA[2][3] ,
         \PooledPixelsA[2][2] , \PooledPixelsA[2][1] , \PooledPixelsA[2][0] ,
         \PooledPixelsA[1][7] , \PooledPixelsA[1][6] , \PooledPixelsA[1][5] ,
         \PooledPixelsA[1][4] , \PooledPixelsA[1][3] , \PooledPixelsA[1][2] ,
         \PooledPixelsA[1][1] , \PooledPixelsA[1][0] , \PooledPixelsA[0][7] ,
         \PooledPixelsA[0][6] , \PooledPixelsA[0][5] , \PooledPixelsA[0][4] ,
         \PooledPixelsA[0][3] , \PooledPixelsA[0][2] , \PooledPixelsA[0][1] ,
         \PooledPixelsA[0][0] , \PooledPixelsB[3][7] , \PooledPixelsB[3][6] ,
         \PooledPixelsB[3][5] , \PooledPixelsB[3][4] , \PooledPixelsB[3][3] ,
         \PooledPixelsB[3][2] , \PooledPixelsB[3][1] , \PooledPixelsB[3][0] ,
         \PooledPixelsB[2][7] , \PooledPixelsB[2][6] , \PooledPixelsB[2][5] ,
         \PooledPixelsB[2][4] , \PooledPixelsB[2][3] , \PooledPixelsB[2][2] ,
         \PooledPixelsB[2][1] , \PooledPixelsB[2][0] , \PooledPixelsB[1][7] ,
         \PooledPixelsB[1][6] , \PooledPixelsB[1][5] , \PooledPixelsB[1][4] ,
         \PooledPixelsB[1][3] , \PooledPixelsB[1][2] , \PooledPixelsB[1][1] ,
         \PooledPixelsB[1][0] , \PooledPixelsB[0][7] , \PooledPixelsB[0][6] ,
         \PooledPixelsB[0][5] , \PooledPixelsB[0][4] , \PooledPixelsB[0][3] ,
         \PooledPixelsB[0][2] , \PooledPixelsB[0][1] , \PooledPixelsB[0][0] ,
         n1, n2;
  wire   [31:0] H0;
  wire   [31:0] H1;
  wire   [31:0] WA;
  wire   [31:0] WB;
  wire   [7:0] ConvResult0;
  wire   [7:0] ConvResult1;

  NeuralNetCont NNC_U1 ( .clk(clk), .rst(rst), .Learn(Learn), .Classify(
        Classify), .En(En), .LoadWeights(LoadWeights), .RotateWeights(
        RotateWeights) );
  Weights WTS ( .clk(clk), .rst(rst), .LoadWeights(n1), .RotateWeights(
        RotateWeights), .InData(InData), .H1(H1), .H0(H0), .WA(WA), .WB(WB) );
  CNeuron_0 CN0 ( .clk(clk), .LoadWeights(n1), .H(H0), .InData(InData), 
        .ConvResult(ConvResult0) );
  CNeuron_1 CN1 ( .clk(clk), .LoadWeights(n1), .H(H1), .InData(InData), 
        .ConvResult(ConvResult1) );
  Pooling_0 P0 ( .clk(clk), .En(En), .ConvResult(ConvResult0), .PooledPixels({
        \PooledPixelsA[3][7] , \PooledPixelsA[3][6] , \PooledPixelsA[3][5] , 
        \PooledPixelsA[3][4] , \PooledPixelsA[3][3] , \PooledPixelsA[3][2] , 
        \PooledPixelsA[3][1] , \PooledPixelsA[3][0] , \PooledPixelsA[2][7] , 
        \PooledPixelsA[2][6] , \PooledPixelsA[2][5] , \PooledPixelsA[2][4] , 
        \PooledPixelsA[2][3] , \PooledPixelsA[2][2] , \PooledPixelsA[2][1] , 
        \PooledPixelsA[2][0] , \PooledPixelsA[1][7] , \PooledPixelsA[1][6] , 
        \PooledPixelsA[1][5] , \PooledPixelsA[1][4] , \PooledPixelsA[1][3] , 
        \PooledPixelsA[1][2] , \PooledPixelsA[1][1] , \PooledPixelsA[1][0] , 
        \PooledPixelsA[0][7] , \PooledPixelsA[0][6] , \PooledPixelsA[0][5] , 
        \PooledPixelsA[0][4] , \PooledPixelsA[0][3] , \PooledPixelsA[0][2] , 
        \PooledPixelsA[0][1] , \PooledPixelsA[0][0] }) );
  Pooling_1 P1 ( .clk(clk), .En(En), .ConvResult(ConvResult1), .PooledPixels({
        \PooledPixelsB[3][7] , \PooledPixelsB[3][6] , \PooledPixelsB[3][5] , 
        \PooledPixelsB[3][4] , \PooledPixelsB[3][3] , \PooledPixelsB[3][2] , 
        \PooledPixelsB[3][1] , \PooledPixelsB[3][0] , \PooledPixelsB[2][7] , 
        \PooledPixelsB[2][6] , \PooledPixelsB[2][5] , \PooledPixelsB[2][4] , 
        \PooledPixelsB[2][3] , \PooledPixelsB[2][2] , \PooledPixelsB[2][1] , 
        \PooledPixelsB[2][0] , \PooledPixelsB[1][7] , \PooledPixelsB[1][6] , 
        \PooledPixelsB[1][5] , \PooledPixelsB[1][4] , \PooledPixelsB[1][3] , 
        \PooledPixelsB[1][2] , \PooledPixelsB[1][1] , \PooledPixelsB[1][0] , 
        \PooledPixelsB[0][7] , \PooledPixelsB[0][6] , \PooledPixelsB[0][5] , 
        \PooledPixelsB[0][4] , \PooledPixelsB[0][3] , \PooledPixelsB[0][2] , 
        \PooledPixelsB[0][1] , \PooledPixelsB[0][0] }) );
  FCNeuron FCN ( .clk(clk), .PooledPixelsA({\PooledPixelsA[3][7] , 
        \PooledPixelsA[3][6] , \PooledPixelsA[3][5] , \PooledPixelsA[3][4] , 
        \PooledPixelsA[3][3] , \PooledPixelsA[3][2] , \PooledPixelsA[3][1] , 
        \PooledPixelsA[3][0] , \PooledPixelsA[2][7] , \PooledPixelsA[2][6] , 
        \PooledPixelsA[2][5] , \PooledPixelsA[2][4] , \PooledPixelsA[2][3] , 
        \PooledPixelsA[2][2] , \PooledPixelsA[2][1] , \PooledPixelsA[2][0] , 
        \PooledPixelsA[1][7] , \PooledPixelsA[1][6] , \PooledPixelsA[1][5] , 
        \PooledPixelsA[1][4] , \PooledPixelsA[1][3] , \PooledPixelsA[1][2] , 
        \PooledPixelsA[1][1] , \PooledPixelsA[1][0] , \PooledPixelsA[0][7] , 
        \PooledPixelsA[0][6] , \PooledPixelsA[0][5] , \PooledPixelsA[0][4] , 
        \PooledPixelsA[0][3] , \PooledPixelsA[0][2] , \PooledPixelsA[0][1] , 
        \PooledPixelsA[0][0] }), .PooledPixelsB({\PooledPixelsB[3][7] , 
        \PooledPixelsB[3][6] , \PooledPixelsB[3][5] , \PooledPixelsB[3][4] , 
        \PooledPixelsB[3][3] , \PooledPixelsB[3][2] , \PooledPixelsB[3][1] , 
        \PooledPixelsB[3][0] , \PooledPixelsB[2][7] , \PooledPixelsB[2][6] , 
        \PooledPixelsB[2][5] , \PooledPixelsB[2][4] , \PooledPixelsB[2][3] , 
        \PooledPixelsB[2][2] , \PooledPixelsB[2][1] , \PooledPixelsB[2][0] , 
        \PooledPixelsB[1][7] , \PooledPixelsB[1][6] , \PooledPixelsB[1][5] , 
        \PooledPixelsB[1][4] , \PooledPixelsB[1][3] , \PooledPixelsB[1][2] , 
        \PooledPixelsB[1][1] , \PooledPixelsB[1][0] , \PooledPixelsB[0][7] , 
        \PooledPixelsB[0][6] , \PooledPixelsB[0][5] , \PooledPixelsB[0][4] , 
        \PooledPixelsB[0][3] , \PooledPixelsB[0][2] , \PooledPixelsB[0][1] , 
        \PooledPixelsB[0][0] }), .WA(WA), .WB(WB), .result(result) );
  inv0d0 U1 ( .I(n2), .ZN(n1) );
  inv0d0 U2 ( .I(LoadWeights), .ZN(n2) );
endmodule

