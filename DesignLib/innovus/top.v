module top();
wire wire_Classify;
wire [31:0] wire_InData;
wire wire_Learn;
wire wire_clk;
wire wire_rst;
wire [7:0] wire_result;
wire   net1000;
wire   net1001;


specify
    specparam CDS_LIBNAME  = "testLib";
    specparam CDS_CELLNAME = "top";
    specparam CDS_VIEWNAME = "schematic";
endspecify

NeuralNet I0(.Classify(wire_Classify)
,.InData(wire_InData[31:0])
,.Learn(wire_Learn)
,.clk(wire_clk)
,.rst(wire_rst)
,.result(wire_result[7:0])
);

pv0a PAD_G1 ( );
pv0c PAD_G3 (.VSSC(VSS));
pvda PAD_I1 ( );
pvdc PAD_I3 (.VDDC(VDD));

pc3d01 I5 ( .CIN(wire_Classify), .PAD(net100));
pc3d01 I6 ( .CIN(wire_InData[31]), .PAD(net101));
pc3d01 I7 ( .CIN(wire_InData[30]), .PAD(net102));
pc3d01 I8 ( .CIN(wire_InData[29]), .PAD(net103));
pc3d01 I9 ( .CIN(wire_InData[28]), .PAD(net104));
pc3d01 I10 ( .CIN(wire_InData[27]), .PAD(net105));
pc3d01 I11 ( .CIN(wire_InData[26]), .PAD(net106));
pc3d01 I12 ( .CIN(wire_InData[25]), .PAD(net107));
pc3d01 I13 ( .CIN(wire_InData[24]), .PAD(net108));
pc3d01 I14 ( .CIN(wire_InData[23]), .PAD(net109));
pc3d01 I15 ( .CIN(wire_InData[22]), .PAD(net110));
pc3d01 I16 ( .CIN(wire_InData[21]), .PAD(net111));
pc3d01 I17 ( .CIN(wire_InData[20]), .PAD(net112));
pc3d01 I18 ( .CIN(wire_InData[19]), .PAD(net113));
pc3d01 I19 ( .CIN(wire_InData[18]), .PAD(net114));
pc3d01 I20 ( .CIN(wire_InData[17]), .PAD(net115));
pc3d01 I21 ( .CIN(wire_InData[16]), .PAD(net116));
pc3d01 I22 ( .CIN(wire_InData[15]), .PAD(net117));
pc3d01 I23 ( .CIN(wire_InData[14]), .PAD(net118));
pc3d01 I24 ( .CIN(wire_InData[13]), .PAD(net119));
pc3d01 I25 ( .CIN(wire_InData[12]), .PAD(net120));
pc3d01 I26 ( .CIN(wire_InData[11]), .PAD(net121));
pc3d01 I27 ( .CIN(wire_InData[10]), .PAD(net122));
pc3d01 I28 ( .CIN(wire_InData[9]), .PAD(net123));
pc3d01 I29 ( .CIN(wire_InData[8]), .PAD(net124));
pc3d01 I30 ( .CIN(wire_InData[7]), .PAD(net125));
pc3d01 I31 ( .CIN(wire_InData[6]), .PAD(net126));
pc3d01 I32 ( .CIN(wire_InData[5]), .PAD(net127));
pc3d01 I33 ( .CIN(wire_InData[4]), .PAD(net128));
pc3d01 I34 ( .CIN(wire_InData[3]), .PAD(net129));
pc3d01 I35 ( .CIN(wire_InData[2]), .PAD(net130));
pc3d01 I36 ( .CIN(wire_InData[1]), .PAD(net131));
pc3d01 I37 ( .CIN(wire_InData[0]), .PAD(net132));
pc3d01 I38 ( .CIN(wire_Learn), .PAD(net133));
pc3d01 I39 ( .CIN(wire_clk), .PAD(net134));
pc3d01 I40 ( .CIN(wire_rst), .PAD(net135));

pt3o01 I41 ( .PAD(net136), .I(wire_result[7]));
pt3o01 I42 ( .PAD(net137), .I(wire_result[6]));
pt3o01 I43 ( .PAD(net138), .I(wire_result[5]));
pt3o01 I44 ( .PAD(net139), .I(wire_result[4]));
pt3o01 I45 ( .PAD(net140), .I(wire_result[3]));
pt3o01 I46 ( .PAD(net141), .I(wire_result[2]));
pt3o01 I47 ( .PAD(net142), .I(wire_result[1]));
pt3o01 I48 ( .PAD(net143), .I(wire_result[0]));

pfrelr Pcornerlr();
pfrelr Pcornerll();
pfrelr Pcornerur();
pfrelr Pcornerul();

endmodule

/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : R-2020.09-SP2
// Date      : Mon Oct 23 16:39:56 2023
/////////////////////////////////////////////////////////////


module NeuralNetCont ( clk, rst, Learn, Classify, En, LoadWeights, 
        RotateWeights );
  input clk, rst, Learn, Classify;
  output En, LoadWeights, RotateWeights;
  wire   n1, n3, n7, n9, n10, n11, n12, n14, n4, n5, n6, n8, n13, n15, n16,
         n17;
  wire   [2:0] CUR_ST;
  wire   [2:0] CNT_OUT;
  wire   [1:0] NEXT_ST;
  wire   [2:0] CNT_IN;

  dfcrn1 \CUR_ST_reg[0]  ( .D(LoadWeights), .CP(clk), .CDN(n16), .QN(n14) );
  aoim31d1 U4 ( .B1(CNT_OUT[0]), .B2(CNT_OUT[1]), .B3(n15), .A(RotateWeights), 
        .ZN(n1) );
  aor31d1 U6 ( .B1(n3), .B2(n8), .B3(Classify), .A(n5), .Z(NEXT_ST[1]) );
  oan211d1 U8 ( .C1(n14), .C2(Classify), .B(n17), .A(n7), .ZN(NEXT_ST[0]) );
  oai21d1 U13 ( .B1(n9), .B2(n15), .A(n11), .ZN(CNT_IN[2]) );
  aoim21d1 U16 ( .B1(CNT_OUT[1]), .B2(n12), .A(CNT_IN[0]), .ZN(n9) );
  xr02d1 U19 ( .A1(CNT_OUT[0]), .A2(CNT_OUT[1]), .Z(n10) );
  nr03d1 U7 ( .A1(Learn), .A2(n14), .A3(CUR_ST[2]), .ZN(n3) );
  nd04d1 U14 ( .A1(CNT_OUT[0]), .A2(CNT_OUT[1]), .A3(n5), .A4(n15), .ZN(n11)
         );
  an02d1 U17 ( .A1(n10), .A2(n5), .Z(CNT_IN[1]) );
  dfcrq1 \CNT_OUT_reg[2]  ( .D(CNT_IN[2]), .CP(clk), .CDN(n16), .Q(CNT_OUT[2])
         );
  dfcrq1 \CNT_OUT_reg[0]  ( .D(CNT_IN[0]), .CP(clk), .CDN(n16), .Q(CNT_OUT[0])
         );
  dfcrq1 \CNT_OUT_reg[1]  ( .D(CNT_IN[1]), .CP(clk), .CDN(n16), .Q(CNT_OUT[1])
         );
  dfcrq1 RotateWeights_reg ( .D(n13), .CP(clk), .CDN(n16), .Q(RotateWeights)
         );
  dfcrq1 \CUR_ST_reg[1]  ( .D(NEXT_ST[1]), .CP(clk), .CDN(n16), .Q(CUR_ST[1])
         );
  dfcrq1 \CUR_ST_reg[2]  ( .D(1'b0), .CP(clk), .CDN(n16), .Q(CUR_ST[2]) );
  nd02d1 U3 ( .A1(n8), .A2(n6), .ZN(n7) );
  nr02d1 U5 ( .A1(n9), .A2(n10), .ZN(En) );
  inv0d0 U9 ( .I(n12), .ZN(n5) );
  inv0d0 U10 ( .I(n4), .ZN(LoadWeights) );
  inv0d0 U11 ( .I(NEXT_ST[0]), .ZN(n4) );
  inv0d0 U12 ( .I(Learn), .ZN(n17) );
  inv0d0 U15 ( .I(CUR_ST[2]), .ZN(n6) );
  inv0d0 U18 ( .I(CUR_ST[1]), .ZN(n8) );
  nd03d1 U20 ( .A1(CUR_ST[1]), .A2(n6), .A3(n14), .ZN(n12) );
  nr02d1 U21 ( .A1(n12), .A2(CNT_OUT[0]), .ZN(CNT_IN[0]) );
  inv0d0 U22 ( .I(CNT_OUT[2]), .ZN(n15) );
  inv0d0 U23 ( .I(n1), .ZN(n13) );
  inv0d0 U24 ( .I(rst), .ZN(n16) );
endmodule


module Weights ( clk, rst, LoadWeights, RotateWeights, InData, H1, H0, WA, WB
 );
  input [31:0] InData;
  output [31:0] H1;
  output [31:0] H0;
  output [31:0] WA;
  output [31:0] WB;
  input clk, rst, LoadWeights, RotateWeights;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n63, n64, n66, n67, n68, n69, n70, n71, n72, n73,
         n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87,
         n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114, n115, n116, n117, n118, n119, n120, n121, n122,
         n123, n124, n125, n126, n127, n128, n129, n130, n131, n132, n133,
         n134, n135, n136, n137, n138, n139, n140, n141, n142, n143, n144,
         n145, n146, n147, n148, n149, n150, n151, n152, n153, n154, n155,
         n156, n157, n158, n159, n160, n161, n194, n195, n196, n197, n198,
         n199, n200, n201, n202, n203, n204, n205, n206, n207, n208, n209,
         n210, n211, n212, n213, n214, n215, n216, n217, n218, n219, n220,
         n221, n222, n223, n224, n225, n226, n227, n228, n229, n230, n231,
         n232, n233, n234, n235, n236, n237, n238, n239, n240, n241, n242,
         n243, n244, n245, n246, n247, n248, n249, n250, n251, n252, n253,
         n254, n255, n256, n257, n258, n259, n260, n261, n262, n263, n264,
         n265, n266, n267, n268, n269, n270, n271, n272, n273, n274, n275,
         n276, n277, n278, n279, n280, n281, n282, n283, n284, n285, n286,
         n287, n288, n289, n356, n357, n358, n359, n360, n361, n362, n363,
         n364, n365, n366, n367, n368, n369, n370, n371, n372, n373, n374,
         n375, n376, n377, n378, n379, n380, n381, n382, n383, n384, n385,
         n386, n387, n388, n389, n390, n391, n392, n393, n394, n395, n396,
         n397, n398, n399, n400, n401, n402, n403, n404, n405, n406, n407,
         n408, n409, n410, n411, n412, n413, n414, n415, n416, n417, n418,
         n419, n420, n421, n422, n423, n424, n425, n426, n427, n428, n429,
         n430, n431, n432, n433, n434, n435, n436, n437, n438, n439, n440,
         n441, n442, n443, n444, n445, n446, n447, n448, n449, n450, n451,
         n452, n453, n454, n455, n456, n457, n458, n459, n460, n461, n462,
         n463, n464, n465, n466, n467, n468, n469, n470, n471, n472, n473,
         n474, n475, n476, n477, n478, n479, n480, n481, n482, n483, n484,
         n485, n486, n487, n488, n489, n490, n491, n492, n493, n494, n495,
         n496, n497, n498, n499, n500, n501, n502, n503, n504, n505, n506,
         n507, n508, n509, n510, n511, n512, n513, n514, n515, n516, n517,
         n518, n519, n520, n521, n522, n523, n524, n525, n526, n527, n528,
         n529, n530, n531, n532, n533, n534, n535, n536, n537, n538, n539,
         n540, n541, n542, n543, n544, n545, n546, n547, n548, n549, n550,
         n551, n552, n553, n554, n555, n556, n557, n558, n559, n560, n561,
         n562, n563, n564, n565, n566, n567, n568, n569, n570, n571, n572,
         n573, n574, n575, n576, n577, n578, n579, n580, n581, n582, n583,
         n584, n585, n586, n587, n588, n589, n590, n591, n592, n593, n594,
         n595, n596, n597, n598, n599, n600, n601, n602, n603, n604, n605,
         n606, n607, n608, n609, n610, n611, n612, n613, n65, n162, n163, n164,
         n165, n166, n167, n168, n169, n170, n171, n172, n173, n174, n175,
         n176, n177, n178, n179, n180, n181, n182, n183, n184, n185, n186,
         n187, n188, n189, n190, n191, n192, n193, n290, n291, n292, n293,
         n294, n295, n296, n297, n298, n299, n300, n301, n302, n303, n304,
         n305, n306, n307, n308, n309, n310, n311, n312, n313, n314, n315,
         n316, n317, n318, n319, n320, n321, n322, n323, n324, n325, n326,
         n327, n328, n329, n330, n331, n332, n333, n334, n335, n336, n337,
         n338, n339, n340, n341, n344, n347, n350, n353, n614, n617, n620,
         n623, n626, n629, n632, n635, n638, n641, n644, n647, n650, n653,
         n656, n659, n662, n665, n668, n671, n674, n677, n680, n683, n686,
         n689, n692, n695;

  decrq1 \H_reg[1][31]  ( .D(InData[31]), .ENN(n335), .CP(clk), .CDN(n313), 
        .Q(H1[31]) );
  decrq1 \H_reg[1][30]  ( .D(InData[30]), .ENN(n335), .CP(clk), .CDN(n309), 
        .Q(H1[30]) );
  decrq1 \H_reg[1][29]  ( .D(InData[29]), .ENN(n335), .CP(clk), .CDN(n311), 
        .Q(H1[29]) );
  decrq1 \H_reg[1][28]  ( .D(InData[28]), .ENN(n336), .CP(clk), .CDN(n308), 
        .Q(H1[28]) );
  decrq1 \H_reg[1][27]  ( .D(InData[27]), .ENN(n336), .CP(clk), .CDN(n308), 
        .Q(H1[27]) );
  decrq1 \H_reg[1][26]  ( .D(InData[26]), .ENN(n336), .CP(clk), .CDN(n310), 
        .Q(H1[26]) );
  decrq1 \H_reg[1][25]  ( .D(InData[25]), .ENN(n336), .CP(clk), .CDN(n308), 
        .Q(H1[25]) );
  decrq1 \H_reg[1][24]  ( .D(InData[24]), .ENN(n336), .CP(clk), .CDN(n309), 
        .Q(H1[24]) );
  decrq1 \H_reg[1][23]  ( .D(InData[23]), .ENN(n336), .CP(clk), .CDN(n309), 
        .Q(H1[23]) );
  decrq1 \H_reg[1][22]  ( .D(InData[22]), .ENN(n336), .CP(clk), .CDN(n309), 
        .Q(H1[22]) );
  decrq1 \H_reg[1][21]  ( .D(InData[21]), .ENN(n336), .CP(clk), .CDN(n310), 
        .Q(H1[21]) );
  decrq1 \H_reg[1][20]  ( .D(InData[20]), .ENN(n336), .CP(clk), .CDN(n309), 
        .Q(H1[20]) );
  decrq1 \H_reg[1][19]  ( .D(InData[19]), .ENN(n336), .CP(clk), .CDN(n309), 
        .Q(H1[19]) );
  decrq1 \H_reg[1][18]  ( .D(InData[18]), .ENN(n336), .CP(clk), .CDN(n310), 
        .Q(H1[18]) );
  decrq1 \H_reg[1][17]  ( .D(InData[17]), .ENN(n336), .CP(clk), .CDN(n309), 
        .Q(H1[17]) );
  decrq1 \H_reg[1][16]  ( .D(InData[16]), .ENN(n336), .CP(clk), .CDN(n309), 
        .Q(H1[16]) );
  decrq1 \H_reg[1][15]  ( .D(InData[15]), .ENN(n336), .CP(clk), .CDN(n309), 
        .Q(H1[15]) );
  decrq1 \H_reg[1][14]  ( .D(InData[14]), .ENN(n336), .CP(clk), .CDN(n309), 
        .Q(H1[14]) );
  decrq1 \H_reg[1][13]  ( .D(InData[13]), .ENN(n337), .CP(clk), .CDN(n309), 
        .Q(H1[13]) );
  decrq1 \H_reg[1][12]  ( .D(InData[12]), .ENN(n337), .CP(clk), .CDN(n310), 
        .Q(H1[12]) );
  decrq1 \H_reg[1][11]  ( .D(InData[11]), .ENN(n337), .CP(clk), .CDN(n310), 
        .Q(H1[11]) );
  decrq1 \H_reg[1][10]  ( .D(InData[10]), .ENN(n337), .CP(clk), .CDN(n310), 
        .Q(H1[10]) );
  decrq1 \H_reg[1][9]  ( .D(InData[9]), .ENN(n337), .CP(clk), .CDN(n310), .Q(
        H1[9]) );
  decrq1 \H_reg[1][8]  ( .D(InData[8]), .ENN(n337), .CP(clk), .CDN(n310), .Q(
        H1[8]) );
  decrq1 \H_reg[1][7]  ( .D(InData[7]), .ENN(n337), .CP(clk), .CDN(n310), .Q(
        H1[7]) );
  decrq1 \H_reg[1][6]  ( .D(InData[6]), .ENN(n337), .CP(clk), .CDN(n310), .Q(
        H1[6]) );
  decrq1 \H_reg[1][5]  ( .D(InData[5]), .ENN(n337), .CP(clk), .CDN(n310), .Q(
        H1[5]) );
  decrq1 \H_reg[1][4]  ( .D(InData[4]), .ENN(n337), .CP(clk), .CDN(n311), .Q(
        H1[4]) );
  decrq1 \H_reg[1][3]  ( .D(InData[3]), .ENN(n337), .CP(clk), .CDN(n311), .Q(
        H1[3]) );
  decrq1 \H_reg[1][2]  ( .D(InData[2]), .ENN(n337), .CP(clk), .CDN(n311), .Q(
        H1[2]) );
  decrq1 \H_reg[1][1]  ( .D(InData[1]), .ENN(n337), .CP(clk), .CDN(n311), .Q(
        H1[1]) );
  decrq1 \H_reg[1][0]  ( .D(InData[0]), .ENN(n337), .CP(clk), .CDN(n311), .Q(
        H1[0]) );
  decrq1 \H_reg[0][31]  ( .D(H1[31]), .ENN(n337), .CP(clk), .CDN(n311), .Q(
        H0[31]) );
  dfcrn1 \W_reg[7][31]  ( .D(n361), .CP(clk), .CDN(n296), .QN(n66) );
  dfcrn1 \W_reg[6][31]  ( .D(n360), .CP(clk), .CDN(n296), .QN(n98) );
  dfcrn1 \W_reg[5][31]  ( .D(n359), .CP(clk), .CDN(n296), .QN(n130) );
  dfcrn1 \W_reg[4][31]  ( .D(n358), .CP(clk), .CDN(n296), .QN(n64) );
  dfcrn1 \W_reg[3][31]  ( .D(n489), .CP(clk), .CDN(n296), .QN(n194) );
  dfcrn1 \W_reg[2][31]  ( .D(n488), .CP(clk), .CDN(n295), .QN(n226) );
  dfcrn1 \W_reg[1][31]  ( .D(n487), .CP(clk), .CDN(n295), .QN(n258) );
  dfcrn1 \W_reg[0][31]  ( .D(n486), .CP(clk), .CDN(n295), .QN(n63) );
  decrq1 \H_reg[0][30]  ( .D(H1[30]), .ENN(n338), .CP(clk), .CDN(n311), .Q(
        H0[30]) );
  dfcrn1 \W_reg[7][30]  ( .D(n365), .CP(clk), .CDN(n295), .QN(n67) );
  dfcrn1 \W_reg[6][30]  ( .D(n364), .CP(clk), .CDN(n295), .QN(n99) );
  dfcrn1 \W_reg[5][30]  ( .D(n363), .CP(clk), .CDN(n295), .QN(n131) );
  dfcrn1 \W_reg[4][30]  ( .D(n362), .CP(clk), .CDN(n295), .QN(n62) );
  dfcrn1 \W_reg[3][30]  ( .D(n493), .CP(clk), .CDN(n295), .QN(n195) );
  dfcrn1 \W_reg[2][30]  ( .D(n492), .CP(clk), .CDN(n295), .QN(n227) );
  dfcrn1 \W_reg[1][30]  ( .D(n491), .CP(clk), .CDN(n295), .QN(n259) );
  dfcrn1 \W_reg[0][30]  ( .D(n490), .CP(clk), .CDN(n294), .QN(n61) );
  decrq1 \H_reg[0][29]  ( .D(H1[29]), .ENN(n338), .CP(clk), .CDN(n312), .Q(
        H0[29]) );
  dfcrn1 \W_reg[7][29]  ( .D(n369), .CP(clk), .CDN(n294), .QN(n68) );
  dfcrn1 \W_reg[6][29]  ( .D(n368), .CP(clk), .CDN(n294), .QN(n100) );
  dfcrn1 \W_reg[5][29]  ( .D(n367), .CP(clk), .CDN(n294), .QN(n132) );
  dfcrn1 \W_reg[4][29]  ( .D(n366), .CP(clk), .CDN(n294), .QN(n60) );
  dfcrn1 \W_reg[3][29]  ( .D(n497), .CP(clk), .CDN(n294), .QN(n196) );
  dfcrn1 \W_reg[2][29]  ( .D(n496), .CP(clk), .CDN(n294), .QN(n228) );
  dfcrn1 \W_reg[1][29]  ( .D(n495), .CP(clk), .CDN(n294), .QN(n260) );
  dfcrn1 \W_reg[0][29]  ( .D(n494), .CP(clk), .CDN(n294), .QN(n59) );
  decrq1 \H_reg[0][28]  ( .D(H1[28]), .ENN(n338), .CP(clk), .CDN(n312), .Q(
        H0[28]) );
  dfcrn1 \W_reg[7][28]  ( .D(n373), .CP(clk), .CDN(n294), .QN(n69) );
  dfcrn1 \W_reg[6][28]  ( .D(n372), .CP(clk), .CDN(n293), .QN(n101) );
  dfcrn1 \W_reg[5][28]  ( .D(n371), .CP(clk), .CDN(n293), .QN(n133) );
  dfcrn1 \W_reg[4][28]  ( .D(n370), .CP(clk), .CDN(n293), .QN(n58) );
  dfcrn1 \W_reg[3][28]  ( .D(n501), .CP(clk), .CDN(n293), .QN(n197) );
  dfcrn1 \W_reg[2][28]  ( .D(n500), .CP(clk), .CDN(n293), .QN(n229) );
  dfcrn1 \W_reg[1][28]  ( .D(n499), .CP(clk), .CDN(n293), .QN(n261) );
  dfcrn1 \W_reg[0][28]  ( .D(n498), .CP(clk), .CDN(n293), .QN(n57) );
  decrq1 \H_reg[0][27]  ( .D(H1[27]), .ENN(n338), .CP(clk), .CDN(n312), .Q(
        H0[27]) );
  dfcrn1 \W_reg[7][27]  ( .D(n377), .CP(clk), .CDN(n293), .QN(n70) );
  dfcrn1 \W_reg[6][27]  ( .D(n376), .CP(clk), .CDN(n293), .QN(n102) );
  dfcrn1 \W_reg[5][27]  ( .D(n375), .CP(clk), .CDN(n293), .QN(n134) );
  dfcrn1 \W_reg[4][27]  ( .D(n374), .CP(clk), .CDN(n292), .QN(n56) );
  dfcrn1 \W_reg[3][27]  ( .D(n505), .CP(clk), .CDN(n292), .QN(n198) );
  dfcrn1 \W_reg[2][27]  ( .D(n504), .CP(clk), .CDN(n292), .QN(n230) );
  dfcrn1 \W_reg[1][27]  ( .D(n503), .CP(clk), .CDN(n292), .QN(n262) );
  dfcrn1 \W_reg[0][27]  ( .D(n502), .CP(clk), .CDN(n292), .QN(n55) );
  decrq1 \H_reg[0][26]  ( .D(H1[26]), .ENN(n338), .CP(clk), .CDN(n313), .Q(
        H0[26]) );
  dfcrn1 \W_reg[7][26]  ( .D(n381), .CP(clk), .CDN(n292), .QN(n71) );
  dfcrn1 \W_reg[6][26]  ( .D(n380), .CP(clk), .CDN(n292), .QN(n103) );
  dfcrn1 \W_reg[5][26]  ( .D(n379), .CP(clk), .CDN(n296), .QN(n135) );
  dfcrn1 \W_reg[4][26]  ( .D(n378), .CP(clk), .CDN(n292), .QN(n54) );
  dfcrn1 \W_reg[3][26]  ( .D(n509), .CP(clk), .CDN(n292), .QN(n199) );
  dfcrn1 \W_reg[2][26]  ( .D(n508), .CP(clk), .CDN(n292), .QN(n231) );
  dfcrn1 \W_reg[1][26]  ( .D(n507), .CP(clk), .CDN(n291), .QN(n263) );
  dfcrn1 \W_reg[0][26]  ( .D(n506), .CP(clk), .CDN(n291), .QN(n53) );
  decrq1 \H_reg[0][25]  ( .D(H1[25]), .ENN(n338), .CP(clk), .CDN(n313), .Q(
        H0[25]) );
  dfcrn1 \W_reg[7][25]  ( .D(n385), .CP(clk), .CDN(n291), .QN(n72) );
  dfcrn1 \W_reg[6][25]  ( .D(n384), .CP(clk), .CDN(n291), .QN(n104) );
  dfcrn1 \W_reg[5][25]  ( .D(n383), .CP(clk), .CDN(n291), .QN(n136) );
  dfcrn1 \W_reg[4][25]  ( .D(n382), .CP(clk), .CDN(n291), .QN(n52) );
  dfcrn1 \W_reg[3][25]  ( .D(n513), .CP(clk), .CDN(n291), .QN(n200) );
  dfcrn1 \W_reg[2][25]  ( .D(n512), .CP(clk), .CDN(n291), .QN(n232) );
  dfcrn1 \W_reg[1][25]  ( .D(n511), .CP(clk), .CDN(n291), .QN(n264) );
  dfcrn1 \W_reg[0][25]  ( .D(n510), .CP(clk), .CDN(n291), .QN(n51) );
  decrq1 \H_reg[0][24]  ( .D(H1[24]), .ENN(n338), .CP(clk), .CDN(n313), .Q(
        H0[24]) );
  dfcrn1 \W_reg[7][24]  ( .D(n389), .CP(clk), .CDN(n290), .QN(n73) );
  dfcrn1 \W_reg[6][24]  ( .D(n388), .CP(clk), .CDN(n290), .QN(n105) );
  dfcrn1 \W_reg[5][24]  ( .D(n387), .CP(clk), .CDN(n290), .QN(n137) );
  dfcrn1 \W_reg[4][24]  ( .D(n386), .CP(clk), .CDN(n290), .QN(n50) );
  dfcrn1 \W_reg[3][24]  ( .D(n517), .CP(clk), .CDN(n290), .QN(n201) );
  dfcrn1 \W_reg[2][24]  ( .D(n516), .CP(clk), .CDN(n290), .QN(n233) );
  dfcrn1 \W_reg[1][24]  ( .D(n515), .CP(clk), .CDN(n290), .QN(n265) );
  dfcrn1 \W_reg[0][24]  ( .D(n514), .CP(clk), .CDN(n290), .QN(n49) );
  decrq1 \H_reg[0][23]  ( .D(H1[23]), .ENN(n338), .CP(clk), .CDN(n314), .Q(
        H0[23]) );
  dfcrn1 \W_reg[7][23]  ( .D(n393), .CP(clk), .CDN(n290), .QN(n74) );
  dfcrn1 \W_reg[6][23]  ( .D(n392), .CP(clk), .CDN(n290), .QN(n106) );
  dfcrn1 \W_reg[5][23]  ( .D(n391), .CP(clk), .CDN(n193), .QN(n138) );
  dfcrn1 \W_reg[4][23]  ( .D(n390), .CP(clk), .CDN(n193), .QN(n48) );
  dfcrn1 \W_reg[3][23]  ( .D(n521), .CP(clk), .CDN(n193), .QN(n202) );
  dfcrn1 \W_reg[2][23]  ( .D(n520), .CP(clk), .CDN(n193), .QN(n234) );
  dfcrn1 \W_reg[1][23]  ( .D(n519), .CP(clk), .CDN(n193), .QN(n266) );
  dfcrn1 \W_reg[0][23]  ( .D(n518), .CP(clk), .CDN(n193), .QN(n47) );
  decrq1 \H_reg[0][22]  ( .D(H1[22]), .ENN(n338), .CP(clk), .CDN(n308), .Q(
        H0[22]) );
  dfcrn1 \W_reg[7][22]  ( .D(n397), .CP(clk), .CDN(n193), .QN(n75) );
  dfcrn1 \W_reg[6][22]  ( .D(n396), .CP(clk), .CDN(n193), .QN(n107) );
  dfcrn1 \W_reg[5][22]  ( .D(n395), .CP(clk), .CDN(n193), .QN(n139) );
  dfcrn1 \W_reg[4][22]  ( .D(n394), .CP(clk), .CDN(n192), .QN(n46) );
  dfcrn1 \W_reg[3][22]  ( .D(n525), .CP(clk), .CDN(n192), .QN(n203) );
  dfcrn1 \W_reg[2][22]  ( .D(n524), .CP(clk), .CDN(n192), .QN(n235) );
  dfcrn1 \W_reg[1][22]  ( .D(n523), .CP(clk), .CDN(n192), .QN(n267) );
  dfcrn1 \W_reg[0][22]  ( .D(n522), .CP(clk), .CDN(n192), .QN(n45) );
  decrq1 \H_reg[0][21]  ( .D(H1[21]), .ENN(n338), .CP(clk), .CDN(n314), .Q(
        H0[21]) );
  dfcrn1 \W_reg[7][21]  ( .D(n401), .CP(clk), .CDN(n192), .QN(n76) );
  dfcrn1 \W_reg[6][21]  ( .D(n400), .CP(clk), .CDN(n192), .QN(n108) );
  dfcrn1 \W_reg[5][21]  ( .D(n399), .CP(clk), .CDN(n192), .QN(n140) );
  dfcrn1 \W_reg[4][21]  ( .D(n398), .CP(clk), .CDN(n192), .QN(n44) );
  dfcrn1 \W_reg[3][21]  ( .D(n529), .CP(clk), .CDN(n192), .QN(n204) );
  dfcrn1 \W_reg[2][21]  ( .D(n528), .CP(clk), .CDN(n191), .QN(n236) );
  dfcrn1 \W_reg[1][21]  ( .D(n527), .CP(clk), .CDN(n191), .QN(n268) );
  dfcrn1 \W_reg[0][21]  ( .D(n526), .CP(clk), .CDN(n191), .QN(n43) );
  decrq1 \H_reg[0][20]  ( .D(H1[20]), .ENN(n338), .CP(clk), .CDN(n313), .Q(
        H0[20]) );
  dfcrn1 \W_reg[7][20]  ( .D(n405), .CP(clk), .CDN(n191), .QN(n77) );
  dfcrn1 \W_reg[6][20]  ( .D(n404), .CP(clk), .CDN(n191), .QN(n109) );
  dfcrn1 \W_reg[5][20]  ( .D(n403), .CP(clk), .CDN(n191), .QN(n141) );
  dfcrn1 \W_reg[4][20]  ( .D(n402), .CP(clk), .CDN(n191), .QN(n42) );
  dfcrn1 \W_reg[3][20]  ( .D(n533), .CP(clk), .CDN(n191), .QN(n205) );
  dfcrn1 \W_reg[2][20]  ( .D(n532), .CP(clk), .CDN(n191), .QN(n237) );
  dfcrn1 \W_reg[1][20]  ( .D(n531), .CP(clk), .CDN(n191), .QN(n269) );
  dfcrn1 \W_reg[0][20]  ( .D(n530), .CP(clk), .CDN(n190), .QN(n41) );
  decrq1 \H_reg[0][19]  ( .D(H1[19]), .ENN(n338), .CP(clk), .CDN(n313), .Q(
        H0[19]) );
  dfcrn1 \W_reg[7][19]  ( .D(n409), .CP(clk), .CDN(n190), .QN(n78) );
  dfcrn1 \W_reg[6][19]  ( .D(n408), .CP(clk), .CDN(n190), .QN(n110) );
  dfcrn1 \W_reg[5][19]  ( .D(n407), .CP(clk), .CDN(n190), .QN(n142) );
  dfcrn1 \W_reg[4][19]  ( .D(n406), .CP(clk), .CDN(n190), .QN(n40) );
  dfcrn1 \W_reg[3][19]  ( .D(n537), .CP(clk), .CDN(n190), .QN(n206) );
  dfcrn1 \W_reg[2][19]  ( .D(n536), .CP(clk), .CDN(n190), .QN(n238) );
  dfcrn1 \W_reg[1][19]  ( .D(n535), .CP(clk), .CDN(n190), .QN(n270) );
  dfcrn1 \W_reg[0][19]  ( .D(n534), .CP(clk), .CDN(n190), .QN(n39) );
  decrq1 \H_reg[0][18]  ( .D(H1[18]), .ENN(n338), .CP(clk), .CDN(n313), .Q(
        H0[18]) );
  dfcrn1 \W_reg[7][18]  ( .D(n413), .CP(clk), .CDN(n190), .QN(n79) );
  dfcrn1 \W_reg[6][18]  ( .D(n412), .CP(clk), .CDN(n189), .QN(n111) );
  dfcrn1 \W_reg[5][18]  ( .D(n411), .CP(clk), .CDN(n189), .QN(n143) );
  dfcrn1 \W_reg[4][18]  ( .D(n410), .CP(clk), .CDN(n189), .QN(n38) );
  dfcrn1 \W_reg[3][18]  ( .D(n541), .CP(clk), .CDN(n189), .QN(n207) );
  dfcrn1 \W_reg[2][18]  ( .D(n540), .CP(clk), .CDN(n189), .QN(n239) );
  dfcrn1 \W_reg[1][18]  ( .D(n539), .CP(clk), .CDN(n189), .QN(n271) );
  dfcrn1 \W_reg[0][18]  ( .D(n538), .CP(clk), .CDN(n189), .QN(n37) );
  decrq1 \H_reg[0][17]  ( .D(H1[17]), .ENN(n338), .CP(clk), .CDN(n312), .Q(
        H0[17]) );
  dfcrn1 \W_reg[7][17]  ( .D(n417), .CP(clk), .CDN(n189), .QN(n80) );
  dfcrn1 \W_reg[6][17]  ( .D(n416), .CP(clk), .CDN(n189), .QN(n112) );
  dfcrn1 \W_reg[5][17]  ( .D(n415), .CP(clk), .CDN(n189), .QN(n144) );
  dfcrn1 \W_reg[4][17]  ( .D(n414), .CP(clk), .CDN(n188), .QN(n36) );
  dfcrn1 \W_reg[3][17]  ( .D(n545), .CP(clk), .CDN(n188), .QN(n208) );
  dfcrn1 \W_reg[2][17]  ( .D(n544), .CP(clk), .CDN(n188), .QN(n240) );
  dfcrn1 \W_reg[1][17]  ( .D(n543), .CP(clk), .CDN(n188), .QN(n272) );
  dfcrn1 \W_reg[0][17]  ( .D(n542), .CP(clk), .CDN(n188), .QN(n35) );
  decrq1 \H_reg[0][16]  ( .D(H1[16]), .ENN(n338), .CP(clk), .CDN(n312), .Q(
        H0[16]) );
  dfcrn1 \W_reg[7][16]  ( .D(n421), .CP(clk), .CDN(n188), .QN(n81) );
  dfcrn1 \W_reg[6][16]  ( .D(n420), .CP(clk), .CDN(n188), .QN(n113) );
  dfcrn1 \W_reg[5][16]  ( .D(n419), .CP(clk), .CDN(n188), .QN(n145) );
  dfcrn1 \W_reg[4][16]  ( .D(n418), .CP(clk), .CDN(n188), .QN(n34) );
  dfcrn1 \W_reg[3][16]  ( .D(n549), .CP(clk), .CDN(n188), .QN(n209) );
  dfcrn1 \W_reg[2][16]  ( .D(n548), .CP(clk), .CDN(n187), .QN(n241) );
  dfcrn1 \W_reg[1][16]  ( .D(n547), .CP(clk), .CDN(n187), .QN(n273) );
  dfcrn1 \W_reg[0][16]  ( .D(n546), .CP(clk), .CDN(n187), .QN(n33) );
  decrq1 \H_reg[0][15]  ( .D(H1[15]), .ENN(n339), .CP(clk), .CDN(n311), .Q(
        H0[15]) );
  dfcrn1 \W_reg[7][15]  ( .D(n425), .CP(clk), .CDN(n187), .QN(n82) );
  dfcrn1 \W_reg[6][15]  ( .D(n424), .CP(clk), .CDN(n187), .QN(n114) );
  dfcrn1 \W_reg[5][15]  ( .D(n423), .CP(clk), .CDN(n187), .QN(n146) );
  dfcrn1 \W_reg[4][15]  ( .D(n422), .CP(clk), .CDN(n187), .QN(n32) );
  dfcrn1 \W_reg[3][15]  ( .D(n553), .CP(clk), .CDN(n187), .QN(n210) );
  dfcrn1 \W_reg[2][15]  ( .D(n552), .CP(clk), .CDN(n187), .QN(n242) );
  dfcrn1 \W_reg[1][15]  ( .D(n551), .CP(clk), .CDN(n193), .QN(n274) );
  dfcrn1 \W_reg[0][15]  ( .D(n550), .CP(clk), .CDN(n308), .QN(n31) );
  decrq1 \H_reg[0][14]  ( .D(H1[14]), .ENN(n339), .CP(clk), .CDN(n311), .Q(
        H0[14]) );
  dfcrn1 \W_reg[7][14]  ( .D(n429), .CP(clk), .CDN(n308), .QN(n83) );
  dfcrn1 \W_reg[6][14]  ( .D(n428), .CP(clk), .CDN(n308), .QN(n115) );
  dfcrn1 \W_reg[5][14]  ( .D(n427), .CP(clk), .CDN(n306), .QN(n147) );
  dfcrn1 \W_reg[4][14]  ( .D(n426), .CP(clk), .CDN(n308), .QN(n30) );
  dfcrn1 \W_reg[3][14]  ( .D(n557), .CP(clk), .CDN(n308), .QN(n211) );
  dfcrn1 \W_reg[2][14]  ( .D(n556), .CP(clk), .CDN(n306), .QN(n243) );
  dfcrn1 \W_reg[1][14]  ( .D(n555), .CP(clk), .CDN(n308), .QN(n275) );
  dfcrn1 \W_reg[0][14]  ( .D(n554), .CP(clk), .CDN(n307), .QN(n29) );
  decrq1 \H_reg[0][13]  ( .D(H1[13]), .ENN(n339), .CP(clk), .CDN(n312), .Q(
        H0[13]) );
  dfcrn1 \W_reg[7][13]  ( .D(n433), .CP(clk), .CDN(n307), .QN(n84) );
  dfcrn1 \W_reg[6][13]  ( .D(n432), .CP(clk), .CDN(n307), .QN(n116) );
  dfcrn1 \W_reg[5][13]  ( .D(n431), .CP(clk), .CDN(n306), .QN(n148) );
  dfcrn1 \W_reg[4][13]  ( .D(n430), .CP(clk), .CDN(n306), .QN(n28) );
  dfcrn1 \W_reg[3][13]  ( .D(n561), .CP(clk), .CDN(n307), .QN(n212) );
  dfcrn1 \W_reg[2][13]  ( .D(n560), .CP(clk), .CDN(n306), .QN(n244) );
  dfcrn1 \W_reg[1][13]  ( .D(n559), .CP(clk), .CDN(n307), .QN(n276) );
  dfcrn1 \W_reg[0][13]  ( .D(n558), .CP(clk), .CDN(n307), .QN(n27) );
  decrq1 \H_reg[0][12]  ( .D(H1[12]), .ENN(n339), .CP(clk), .CDN(n312), .Q(
        H0[12]) );
  dfcrn1 \W_reg[7][12]  ( .D(n437), .CP(clk), .CDN(n307), .QN(n85) );
  dfcrn1 \W_reg[6][12]  ( .D(n436), .CP(clk), .CDN(n305), .QN(n117) );
  dfcrn1 \W_reg[5][12]  ( .D(n435), .CP(clk), .CDN(n307), .QN(n149) );
  dfcrn1 \W_reg[4][12]  ( .D(n434), .CP(clk), .CDN(n307), .QN(n26) );
  dfcrn1 \W_reg[3][12]  ( .D(n565), .CP(clk), .CDN(n307), .QN(n213) );
  dfcrn1 \W_reg[2][12]  ( .D(n564), .CP(clk), .CDN(n306), .QN(n245) );
  dfcrn1 \W_reg[1][12]  ( .D(n563), .CP(clk), .CDN(n304), .QN(n277) );
  dfcrn1 \W_reg[0][12]  ( .D(n562), .CP(clk), .CDN(n306), .QN(n25) );
  decrq1 \H_reg[0][11]  ( .D(H1[11]), .ENN(n339), .CP(clk), .CDN(n312), .Q(
        H0[11]) );
  dfcrn1 \W_reg[7][11]  ( .D(n441), .CP(clk), .CDN(n305), .QN(n86) );
  dfcrn1 \W_reg[6][11]  ( .D(n440), .CP(clk), .CDN(n306), .QN(n118) );
  dfcrn1 \W_reg[5][11]  ( .D(n439), .CP(clk), .CDN(n305), .QN(n150) );
  dfcrn1 \W_reg[4][11]  ( .D(n438), .CP(clk), .CDN(n306), .QN(n24) );
  dfcrn1 \W_reg[3][11]  ( .D(n569), .CP(clk), .CDN(n305), .QN(n214) );
  dfcrn1 \W_reg[2][11]  ( .D(n568), .CP(clk), .CDN(n306), .QN(n246) );
  dfcrn1 \W_reg[1][11]  ( .D(n567), .CP(clk), .CDN(n305), .QN(n278) );
  dfcrn1 \W_reg[0][11]  ( .D(n566), .CP(clk), .CDN(n305), .QN(n23) );
  decrq1 \H_reg[0][10]  ( .D(H1[10]), .ENN(n339), .CP(clk), .CDN(n313), .Q(
        H0[10]) );
  dfcrn1 \W_reg[7][10]  ( .D(n445), .CP(clk), .CDN(n305), .QN(n87) );
  dfcrn1 \W_reg[6][10]  ( .D(n444), .CP(clk), .CDN(n305), .QN(n119) );
  dfcrn1 \W_reg[5][10]  ( .D(n443), .CP(clk), .CDN(n304), .QN(n151) );
  dfcrn1 \W_reg[4][10]  ( .D(n442), .CP(clk), .CDN(n305), .QN(n22) );
  dfcrn1 \W_reg[3][10]  ( .D(n573), .CP(clk), .CDN(n305), .QN(n215) );
  dfcrn1 \W_reg[2][10]  ( .D(n572), .CP(clk), .CDN(n304), .QN(n247) );
  dfcrn1 \W_reg[1][10]  ( .D(n571), .CP(clk), .CDN(n304), .QN(n279) );
  dfcrn1 \W_reg[0][10]  ( .D(n570), .CP(clk), .CDN(n304), .QN(n21) );
  decrq1 \H_reg[0][9]  ( .D(H1[9]), .ENN(n339), .CP(clk), .CDN(n313), .Q(H0[9]) );
  dfcrn1 \W_reg[7][9]  ( .D(n449), .CP(clk), .CDN(n304), .QN(n88) );
  dfcrn1 \W_reg[6][9]  ( .D(n448), .CP(clk), .CDN(n304), .QN(n120) );
  dfcrn1 \W_reg[5][9]  ( .D(n447), .CP(clk), .CDN(n304), .QN(n152) );
  dfcrn1 \W_reg[4][9]  ( .D(n446), .CP(clk), .CDN(n303), .QN(n20) );
  dfcrn1 \W_reg[3][9]  ( .D(n577), .CP(clk), .CDN(n303), .QN(n216) );
  dfcrn1 \W_reg[2][9]  ( .D(n576), .CP(clk), .CDN(n304), .QN(n248) );
  dfcrn1 \W_reg[1][9]  ( .D(n575), .CP(clk), .CDN(n304), .QN(n280) );
  dfcrn1 \W_reg[0][9]  ( .D(n574), .CP(clk), .CDN(n303), .QN(n19) );
  decrq1 \H_reg[0][8]  ( .D(H1[8]), .ENN(n339), .CP(clk), .CDN(n314), .Q(H0[8]) );
  dfcrn1 \W_reg[7][8]  ( .D(n453), .CP(clk), .CDN(n303), .QN(n89) );
  dfcrn1 \W_reg[6][8]  ( .D(n452), .CP(clk), .CDN(n303), .QN(n121) );
  dfcrn1 \W_reg[5][8]  ( .D(n451), .CP(clk), .CDN(n303), .QN(n153) );
  dfcrn1 \W_reg[4][8]  ( .D(n450), .CP(clk), .CDN(n303), .QN(n18) );
  dfcrn1 \W_reg[3][8]  ( .D(n581), .CP(clk), .CDN(n303), .QN(n217) );
  dfcrn1 \W_reg[2][8]  ( .D(n580), .CP(clk), .CDN(n303), .QN(n249) );
  dfcrn1 \W_reg[1][8]  ( .D(n579), .CP(clk), .CDN(n302), .QN(n281) );
  dfcrn1 \W_reg[0][8]  ( .D(n578), .CP(clk), .CDN(n302), .QN(n17) );
  decrq1 \H_reg[0][7]  ( .D(H1[7]), .ENN(n339), .CP(clk), .CDN(n314), .Q(H0[7]) );
  dfcrn1 \W_reg[7][7]  ( .D(n457), .CP(clk), .CDN(n302), .QN(n90) );
  dfcrn1 \W_reg[6][7]  ( .D(n456), .CP(clk), .CDN(n302), .QN(n122) );
  dfcrn1 \W_reg[5][7]  ( .D(n455), .CP(clk), .CDN(n302), .QN(n154) );
  dfcrn1 \W_reg[4][7]  ( .D(n454), .CP(clk), .CDN(n302), .QN(n16) );
  dfcrn1 \W_reg[3][7]  ( .D(n585), .CP(clk), .CDN(n302), .QN(n218) );
  dfcrn1 \W_reg[2][7]  ( .D(n584), .CP(clk), .CDN(n302), .QN(n250) );
  dfcrn1 \W_reg[1][7]  ( .D(n583), .CP(clk), .CDN(n302), .QN(n282) );
  dfcrn1 \W_reg[0][7]  ( .D(n582), .CP(clk), .CDN(n302), .QN(n15) );
  decrq1 \H_reg[0][6]  ( .D(H1[6]), .ENN(n339), .CP(clk), .CDN(n314), .Q(H0[6]) );
  dfcrn1 \W_reg[7][6]  ( .D(n461), .CP(clk), .CDN(n301), .QN(n91) );
  dfcrn1 \W_reg[6][6]  ( .D(n460), .CP(clk), .CDN(n301), .QN(n123) );
  dfcrn1 \W_reg[5][6]  ( .D(n459), .CP(clk), .CDN(n301), .QN(n155) );
  dfcrn1 \W_reg[4][6]  ( .D(n458), .CP(clk), .CDN(n301), .QN(n14) );
  dfcrn1 \W_reg[3][6]  ( .D(n589), .CP(clk), .CDN(n301), .QN(n219) );
  dfcrn1 \W_reg[2][6]  ( .D(n588), .CP(clk), .CDN(n301), .QN(n251) );
  dfcrn1 \W_reg[1][6]  ( .D(n587), .CP(clk), .CDN(n301), .QN(n283) );
  dfcrn1 \W_reg[0][6]  ( .D(n586), .CP(clk), .CDN(n301), .QN(n13) );
  decrq1 \H_reg[0][5]  ( .D(H1[5]), .ENN(n339), .CP(clk), .CDN(n313), .Q(H0[5]) );
  dfcrn1 \W_reg[7][5]  ( .D(n465), .CP(clk), .CDN(n301), .QN(n92) );
  dfcrn1 \W_reg[6][5]  ( .D(n464), .CP(clk), .CDN(n301), .QN(n124) );
  dfcrn1 \W_reg[5][5]  ( .D(n463), .CP(clk), .CDN(n300), .QN(n156) );
  dfcrn1 \W_reg[4][5]  ( .D(n462), .CP(clk), .CDN(n300), .QN(n12) );
  dfcrn1 \W_reg[3][5]  ( .D(n593), .CP(clk), .CDN(n300), .QN(n220) );
  dfcrn1 \W_reg[2][5]  ( .D(n592), .CP(clk), .CDN(n300), .QN(n252) );
  dfcrn1 \W_reg[1][5]  ( .D(n591), .CP(clk), .CDN(n300), .QN(n284) );
  dfcrn1 \W_reg[0][5]  ( .D(n590), .CP(clk), .CDN(n300), .QN(n11) );
  decrq1 \H_reg[0][4]  ( .D(H1[4]), .ENN(n339), .CP(clk), .CDN(n313), .Q(H0[4]) );
  dfcrn1 \W_reg[7][4]  ( .D(n469), .CP(clk), .CDN(n300), .QN(n93) );
  dfcrn1 \W_reg[6][4]  ( .D(n468), .CP(clk), .CDN(n300), .QN(n125) );
  dfcrn1 \W_reg[5][4]  ( .D(n467), .CP(clk), .CDN(n300), .QN(n157) );
  dfcrn1 \W_reg[4][4]  ( .D(n466), .CP(clk), .CDN(n300), .QN(n10) );
  dfcrn1 \W_reg[3][4]  ( .D(n597), .CP(clk), .CDN(n299), .QN(n221) );
  dfcrn1 \W_reg[2][4]  ( .D(n596), .CP(clk), .CDN(n299), .QN(n253) );
  dfcrn1 \W_reg[1][4]  ( .D(n595), .CP(clk), .CDN(n299), .QN(n285) );
  dfcrn1 \W_reg[0][4]  ( .D(n594), .CP(clk), .CDN(n299), .QN(n9) );
  decrq1 \H_reg[0][3]  ( .D(H1[3]), .ENN(n339), .CP(clk), .CDN(n312), .Q(H0[3]) );
  dfcrn1 \W_reg[7][3]  ( .D(n473), .CP(clk), .CDN(n299), .QN(n94) );
  dfcrn1 \W_reg[6][3]  ( .D(n472), .CP(clk), .CDN(n299), .QN(n126) );
  dfcrn1 \W_reg[5][3]  ( .D(n471), .CP(clk), .CDN(n299), .QN(n158) );
  dfcrn1 \W_reg[4][3]  ( .D(n470), .CP(clk), .CDN(n299), .QN(n8) );
  dfcrn1 \W_reg[3][3]  ( .D(n601), .CP(clk), .CDN(n299), .QN(n222) );
  dfcrn1 \W_reg[2][3]  ( .D(n600), .CP(clk), .CDN(n299), .QN(n254) );
  dfcrn1 \W_reg[1][3]  ( .D(n599), .CP(clk), .CDN(n298), .QN(n286) );
  dfcrn1 \W_reg[0][3]  ( .D(n598), .CP(clk), .CDN(n298), .QN(n7) );
  decrq1 \H_reg[0][2]  ( .D(H1[2]), .ENN(n339), .CP(clk), .CDN(n312), .Q(H0[2]) );
  dfcrn1 \W_reg[7][2]  ( .D(n477), .CP(clk), .CDN(n298), .QN(n95) );
  dfcrn1 \W_reg[6][2]  ( .D(n476), .CP(clk), .CDN(n298), .QN(n127) );
  dfcrn1 \W_reg[5][2]  ( .D(n475), .CP(clk), .CDN(n298), .QN(n159) );
  dfcrn1 \W_reg[4][2]  ( .D(n474), .CP(clk), .CDN(n298), .QN(n6) );
  dfcrn1 \W_reg[3][2]  ( .D(n605), .CP(clk), .CDN(n298), .QN(n223) );
  dfcrn1 \W_reg[2][2]  ( .D(n604), .CP(clk), .CDN(n298), .QN(n255) );
  dfcrn1 \W_reg[1][2]  ( .D(n603), .CP(clk), .CDN(n298), .QN(n287) );
  dfcrn1 \W_reg[0][2]  ( .D(n602), .CP(clk), .CDN(n298), .QN(n5) );
  decrq1 \H_reg[0][1]  ( .D(H1[1]), .ENN(n339), .CP(clk), .CDN(n312), .Q(H0[1]) );
  dfcrn1 \W_reg[7][1]  ( .D(n481), .CP(clk), .CDN(n297), .QN(n96) );
  dfcrn1 \W_reg[6][1]  ( .D(n480), .CP(clk), .CDN(n297), .QN(n128) );
  dfcrn1 \W_reg[5][1]  ( .D(n479), .CP(clk), .CDN(n297), .QN(n160) );
  dfcrn1 \W_reg[4][1]  ( .D(n478), .CP(clk), .CDN(n297), .QN(n4) );
  dfcrn1 \W_reg[3][1]  ( .D(n609), .CP(clk), .CDN(n297), .QN(n224) );
  dfcrn1 \W_reg[2][1]  ( .D(n608), .CP(clk), .CDN(n297), .QN(n256) );
  dfcrn1 \W_reg[1][1]  ( .D(n607), .CP(clk), .CDN(n297), .QN(n288) );
  dfcrn1 \W_reg[0][1]  ( .D(n606), .CP(clk), .CDN(n297), .QN(n3) );
  decrq1 \H_reg[0][0]  ( .D(H1[0]), .ENN(n339), .CP(clk), .CDN(n311), .Q(H0[0]) );
  dfcrn1 \W_reg[7][0]  ( .D(n485), .CP(clk), .CDN(n297), .QN(n97) );
  dfcrn1 \W_reg[6][0]  ( .D(n484), .CP(clk), .CDN(n297), .QN(n129) );
  dfcrn1 \W_reg[5][0]  ( .D(n483), .CP(clk), .CDN(n296), .QN(n161) );
  dfcrn1 \W_reg[4][0]  ( .D(n482), .CP(clk), .CDN(n296), .QN(n2) );
  dfcrn1 \W_reg[3][0]  ( .D(n613), .CP(clk), .CDN(n296), .QN(n225) );
  dfcrn1 \W_reg[2][0]  ( .D(n612), .CP(clk), .CDN(n296), .QN(n257) );
  dfcrn1 \W_reg[1][0]  ( .D(n611), .CP(clk), .CDN(n303), .QN(n289) );
  dfcrn1 \W_reg[0][0]  ( .D(n610), .CP(clk), .CDN(n187), .QN(n1) );
  oai22d1 U168 ( .A1(n185), .A2(n130), .B1(n172), .B2(n64), .ZN(n358) );
  oai22d1 U169 ( .A1(n186), .A2(n98), .B1(n167), .B2(n130), .ZN(n359) );
  oai22d1 U170 ( .A1(n184), .A2(n66), .B1(n175), .B2(n98), .ZN(n360) );
  oai222d1 U171 ( .A1(n341), .A2(n331), .B1(n64), .B2(n326), .C1(n167), .C2(
        n66), .ZN(n361) );
  oai22d1 U172 ( .A1(n185), .A2(n131), .B1(n168), .B2(n62), .ZN(n362) );
  oai22d1 U173 ( .A1(n183), .A2(n99), .B1(n171), .B2(n131), .ZN(n363) );
  oai22d1 U174 ( .A1(n181), .A2(n67), .B1(n175), .B2(n99), .ZN(n364) );
  oai222d1 U175 ( .A1(n335), .A2(n344), .B1(n326), .B2(n62), .C1(n171), .C2(
        n67), .ZN(n365) );
  oai22d1 U176 ( .A1(n180), .A2(n132), .B1(n169), .B2(n60), .ZN(n366) );
  oai22d1 U177 ( .A1(n179), .A2(n100), .B1(n170), .B2(n132), .ZN(n367) );
  oai22d1 U178 ( .A1(n178), .A2(n68), .B1(n174), .B2(n100), .ZN(n368) );
  oai222d1 U179 ( .A1(n335), .A2(n347), .B1(n326), .B2(n60), .C1(n172), .C2(
        n68), .ZN(n369) );
  oai22d1 U180 ( .A1(n177), .A2(n133), .B1(n169), .B2(n58), .ZN(n370) );
  oai22d1 U181 ( .A1(n176), .A2(n101), .B1(n171), .B2(n133), .ZN(n371) );
  oai22d1 U182 ( .A1(n180), .A2(n69), .B1(n172), .B2(n101), .ZN(n372) );
  oai222d1 U183 ( .A1(n335), .A2(n350), .B1(n326), .B2(n58), .C1(n170), .C2(
        n69), .ZN(n373) );
  oai22d1 U184 ( .A1(n186), .A2(n134), .B1(n167), .B2(n56), .ZN(n374) );
  oai22d1 U185 ( .A1(n185), .A2(n102), .B1(n171), .B2(n134), .ZN(n375) );
  oai22d1 U186 ( .A1(n184), .A2(n70), .B1(n173), .B2(n102), .ZN(n376) );
  oai222d1 U187 ( .A1(n335), .A2(n353), .B1(n326), .B2(n56), .C1(n172), .C2(
        n70), .ZN(n377) );
  oai22d1 U188 ( .A1(n183), .A2(n135), .B1(n172), .B2(n54), .ZN(n378) );
  oai22d1 U189 ( .A1(n182), .A2(n103), .B1(n175), .B2(n135), .ZN(n379) );
  oai22d1 U190 ( .A1(n180), .A2(n71), .B1(n174), .B2(n103), .ZN(n380) );
  oai222d1 U191 ( .A1(n335), .A2(n614), .B1(n326), .B2(n54), .C1(n174), .C2(
        n71), .ZN(n381) );
  oai22d1 U192 ( .A1(n179), .A2(n136), .B1(n171), .B2(n52), .ZN(n382) );
  oai22d1 U193 ( .A1(n178), .A2(n104), .B1(n168), .B2(n136), .ZN(n383) );
  oai22d1 U194 ( .A1(n177), .A2(n72), .B1(n167), .B2(n104), .ZN(n384) );
  oai222d1 U195 ( .A1(n335), .A2(n617), .B1(n326), .B2(n52), .C1(n171), .C2(
        n72), .ZN(n385) );
  oai22d1 U196 ( .A1(n176), .A2(n137), .B1(n175), .B2(n50), .ZN(n386) );
  oai22d1 U197 ( .A1(n185), .A2(n105), .B1(n175), .B2(n137), .ZN(n387) );
  oai22d1 U198 ( .A1(n186), .A2(n73), .B1(n167), .B2(n105), .ZN(n388) );
  oai222d1 U199 ( .A1(n335), .A2(n620), .B1(n326), .B2(n50), .C1(n168), .C2(
        n73), .ZN(n389) );
  oai22d1 U200 ( .A1(n185), .A2(n138), .B1(n174), .B2(n48), .ZN(n390) );
  oai22d1 U201 ( .A1(n176), .A2(n106), .B1(n171), .B2(n138), .ZN(n391) );
  oai22d1 U202 ( .A1(n184), .A2(n74), .B1(n173), .B2(n106), .ZN(n392) );
  oai222d1 U203 ( .A1(n335), .A2(n623), .B1(n326), .B2(n48), .C1(n175), .C2(
        n74), .ZN(n393) );
  oai22d1 U204 ( .A1(n183), .A2(n139), .B1(n170), .B2(n46), .ZN(n394) );
  oai22d1 U205 ( .A1(n182), .A2(n107), .B1(n171), .B2(n139), .ZN(n395) );
  oai22d1 U206 ( .A1(n180), .A2(n75), .B1(n172), .B2(n107), .ZN(n396) );
  oai222d1 U207 ( .A1(n334), .A2(n626), .B1(n326), .B2(n46), .C1(n169), .C2(
        n75), .ZN(n397) );
  oai22d1 U208 ( .A1(n179), .A2(n140), .B1(n172), .B2(n44), .ZN(n398) );
  oai22d1 U209 ( .A1(n178), .A2(n108), .B1(n173), .B2(n140), .ZN(n399) );
  oai22d1 U210 ( .A1(n177), .A2(n76), .B1(n174), .B2(n108), .ZN(n400) );
  oai222d1 U211 ( .A1(n335), .A2(n629), .B1(n326), .B2(n44), .C1(n173), .C2(
        n76), .ZN(n401) );
  oai22d1 U212 ( .A1(n176), .A2(n141), .B1(n164), .B2(n42), .ZN(n402) );
  oai22d1 U213 ( .A1(n181), .A2(n109), .B1(n172), .B2(n141), .ZN(n403) );
  oai22d1 U214 ( .A1(n186), .A2(n77), .B1(n167), .B2(n109), .ZN(n404) );
  oai222d1 U215 ( .A1(n334), .A2(n632), .B1(n327), .B2(n42), .C1(n175), .C2(
        n77), .ZN(n405) );
  oai22d1 U216 ( .A1(n185), .A2(n142), .B1(n168), .B2(n40), .ZN(n406) );
  oai22d1 U217 ( .A1(n184), .A2(n110), .B1(n169), .B2(n142), .ZN(n407) );
  oai22d1 U218 ( .A1(n183), .A2(n78), .B1(n170), .B2(n110), .ZN(n408) );
  oai222d1 U219 ( .A1(n334), .A2(n635), .B1(n327), .B2(n40), .C1(n172), .C2(
        n78), .ZN(n409) );
  oai22d1 U220 ( .A1(n182), .A2(n143), .B1(n169), .B2(n38), .ZN(n410) );
  oai22d1 U221 ( .A1(n181), .A2(n111), .B1(n170), .B2(n143), .ZN(n411) );
  oai22d1 U222 ( .A1(n180), .A2(n79), .B1(n172), .B2(n111), .ZN(n412) );
  oai222d1 U223 ( .A1(n334), .A2(n638), .B1(n327), .B2(n38), .C1(n164), .C2(
        n79), .ZN(n413) );
  oai22d1 U224 ( .A1(n179), .A2(n144), .B1(n164), .B2(n36), .ZN(n414) );
  oai22d1 U225 ( .A1(n178), .A2(n112), .B1(n171), .B2(n144), .ZN(n415) );
  oai22d1 U226 ( .A1(n177), .A2(n80), .B1(n173), .B2(n112), .ZN(n416) );
  oai222d1 U227 ( .A1(n335), .A2(n641), .B1(n327), .B2(n36), .C1(n174), .C2(
        n80), .ZN(n417) );
  oai22d1 U228 ( .A1(n176), .A2(n145), .B1(n166), .B2(n34), .ZN(n418) );
  oai22d1 U229 ( .A1(n182), .A2(n113), .B1(n172), .B2(n145), .ZN(n419) );
  oai22d1 U230 ( .A1(n186), .A2(n81), .B1(n171), .B2(n113), .ZN(n420) );
  oai222d1 U231 ( .A1(n334), .A2(n644), .B1(n327), .B2(n34), .C1(n172), .C2(
        n81), .ZN(n421) );
  oai22d1 U232 ( .A1(n185), .A2(n146), .B1(n173), .B2(n32), .ZN(n422) );
  oai22d1 U233 ( .A1(n184), .A2(n114), .B1(n174), .B2(n146), .ZN(n423) );
  oai22d1 U234 ( .A1(n183), .A2(n82), .B1(n175), .B2(n114), .ZN(n424) );
  oai222d1 U235 ( .A1(n334), .A2(n647), .B1(n328), .B2(n32), .C1(n164), .C2(
        n82), .ZN(n425) );
  oai22d1 U236 ( .A1(n182), .A2(n147), .B1(n173), .B2(n30), .ZN(n426) );
  oai22d1 U237 ( .A1(n181), .A2(n115), .B1(n174), .B2(n147), .ZN(n427) );
  oai22d1 U238 ( .A1(n180), .A2(n83), .B1(n175), .B2(n115), .ZN(n428) );
  oai222d1 U239 ( .A1(n334), .A2(n650), .B1(n327), .B2(n30), .C1(n172), .C2(
        n83), .ZN(n429) );
  oai22d1 U240 ( .A1(n179), .A2(n148), .B1(n168), .B2(n28), .ZN(n430) );
  oai22d1 U241 ( .A1(n178), .A2(n116), .B1(n169), .B2(n148), .ZN(n431) );
  oai22d1 U242 ( .A1(n177), .A2(n84), .B1(n170), .B2(n116), .ZN(n432) );
  oai222d1 U243 ( .A1(n334), .A2(n653), .B1(n327), .B2(n28), .C1(n173), .C2(
        n84), .ZN(n433) );
  oai22d1 U244 ( .A1(n176), .A2(n149), .B1(n169), .B2(n26), .ZN(n434) );
  oai22d1 U245 ( .A1(n179), .A2(n117), .B1(n171), .B2(n149), .ZN(n435) );
  oai22d1 U246 ( .A1(n186), .A2(n85), .B1(n172), .B2(n117), .ZN(n436) );
  oai222d1 U247 ( .A1(n334), .A2(n656), .B1(n327), .B2(n26), .C1(n167), .C2(
        n85), .ZN(n437) );
  oai22d1 U248 ( .A1(n185), .A2(n150), .B1(n167), .B2(n24), .ZN(n438) );
  oai22d1 U249 ( .A1(n184), .A2(n118), .B1(n168), .B2(n150), .ZN(n439) );
  oai22d1 U250 ( .A1(n183), .A2(n86), .B1(n171), .B2(n118), .ZN(n440) );
  oai222d1 U251 ( .A1(n334), .A2(n659), .B1(n327), .B2(n24), .C1(n169), .C2(
        n86), .ZN(n441) );
  oai22d1 U252 ( .A1(n182), .A2(n151), .B1(n172), .B2(n22), .ZN(n442) );
  oai22d1 U253 ( .A1(n181), .A2(n119), .B1(n172), .B2(n151), .ZN(n443) );
  oai22d1 U254 ( .A1(n178), .A2(n87), .B1(n170), .B2(n119), .ZN(n444) );
  oai222d1 U255 ( .A1(n334), .A2(n662), .B1(n327), .B2(n22), .C1(n168), .C2(
        n87), .ZN(n445) );
  oai22d1 U256 ( .A1(n177), .A2(n152), .B1(n172), .B2(n20), .ZN(n446) );
  oai22d1 U257 ( .A1(n176), .A2(n120), .B1(n171), .B2(n152), .ZN(n447) );
  oai22d1 U258 ( .A1(n184), .A2(n88), .B1(n168), .B2(n120), .ZN(n448) );
  oai222d1 U259 ( .A1(n334), .A2(n665), .B1(n327), .B2(n20), .C1(n170), .C2(
        n88), .ZN(n449) );
  oai22d1 U260 ( .A1(n186), .A2(n153), .B1(n167), .B2(n18), .ZN(n450) );
  oai22d1 U261 ( .A1(n185), .A2(n121), .B1(n173), .B2(n153), .ZN(n451) );
  oai22d1 U262 ( .A1(n184), .A2(n89), .B1(n168), .B2(n121), .ZN(n452) );
  oai222d1 U263 ( .A1(n333), .A2(n668), .B1(n327), .B2(n18), .C1(n175), .C2(
        n89), .ZN(n453) );
  oai22d1 U264 ( .A1(n183), .A2(n154), .B1(n175), .B2(n16), .ZN(n454) );
  oai22d1 U265 ( .A1(n178), .A2(n122), .B1(n172), .B2(n154), .ZN(n455) );
  oai22d1 U266 ( .A1(n182), .A2(n90), .B1(n171), .B2(n122), .ZN(n456) );
  oai222d1 U267 ( .A1(n334), .A2(n671), .B1(n327), .B2(n16), .C1(n168), .C2(
        n90), .ZN(n457) );
  oai22d1 U268 ( .A1(n177), .A2(n155), .B1(n172), .B2(n14), .ZN(n458) );
  oai22d1 U269 ( .A1(n181), .A2(n123), .B1(n170), .B2(n155), .ZN(n459) );
  oai22d1 U270 ( .A1(n181), .A2(n91), .B1(n173), .B2(n123), .ZN(n460) );
  oai222d1 U271 ( .A1(n333), .A2(n674), .B1(n327), .B2(n14), .C1(n170), .C2(
        n91), .ZN(n461) );
  oai22d1 U272 ( .A1(n180), .A2(n156), .B1(n174), .B2(n12), .ZN(n462) );
  oai22d1 U273 ( .A1(n183), .A2(n124), .B1(n167), .B2(n156), .ZN(n463) );
  oai22d1 U274 ( .A1(n179), .A2(n92), .B1(n168), .B2(n124), .ZN(n464) );
  oai222d1 U275 ( .A1(n333), .A2(n677), .B1(n328), .B2(n12), .C1(n174), .C2(
        n92), .ZN(n465) );
  oai22d1 U276 ( .A1(n182), .A2(n157), .B1(n167), .B2(n10), .ZN(n466) );
  oai22d1 U277 ( .A1(n177), .A2(n125), .B1(n167), .B2(n157), .ZN(n467) );
  oai22d1 U278 ( .A1(n186), .A2(n93), .B1(n168), .B2(n125), .ZN(n468) );
  oai222d1 U279 ( .A1(n335), .A2(n680), .B1(n328), .B2(n10), .C1(n175), .C2(
        n93), .ZN(n469) );
  oai22d1 U280 ( .A1(n185), .A2(n158), .B1(n169), .B2(n8), .ZN(n470) );
  oai22d1 U281 ( .A1(n184), .A2(n126), .B1(n170), .B2(n158), .ZN(n471) );
  oai22d1 U282 ( .A1(n181), .A2(n94), .B1(n171), .B2(n126), .ZN(n472) );
  oai222d1 U283 ( .A1(n333), .A2(n683), .B1(n328), .B2(n8), .C1(n173), .C2(n94), .ZN(n473) );
  oai22d1 U284 ( .A1(n180), .A2(n159), .B1(n172), .B2(n6), .ZN(n474) );
  oai22d1 U285 ( .A1(n179), .A2(n127), .B1(n168), .B2(n159), .ZN(n475) );
  oai22d1 U286 ( .A1(n183), .A2(n95), .B1(n171), .B2(n127), .ZN(n476) );
  oai222d1 U287 ( .A1(n333), .A2(n686), .B1(n328), .B2(n6), .C1(n169), .C2(n95), .ZN(n477) );
  oai22d1 U288 ( .A1(n182), .A2(n160), .B1(n167), .B2(n4), .ZN(n478) );
  oai22d1 U289 ( .A1(n181), .A2(n128), .B1(n168), .B2(n160), .ZN(n479) );
  oai22d1 U290 ( .A1(n180), .A2(n96), .B1(n169), .B2(n128), .ZN(n480) );
  oai222d1 U291 ( .A1(n333), .A2(n689), .B1(n328), .B2(n4), .C1(n167), .C2(n96), .ZN(n481) );
  oai22d1 U292 ( .A1(n179), .A2(n161), .B1(n170), .B2(n2), .ZN(n482) );
  oai22d1 U293 ( .A1(n178), .A2(n129), .B1(n171), .B2(n161), .ZN(n483) );
  oai22d1 U294 ( .A1(n177), .A2(n97), .B1(n170), .B2(n129), .ZN(n484) );
  oai222d1 U295 ( .A1(n333), .A2(n692), .B1(n328), .B2(n2), .C1(n175), .C2(n97), .ZN(n485) );
  oai22d1 U296 ( .A1(n176), .A2(n258), .B1(n171), .B2(n63), .ZN(n486) );
  oai22d1 U297 ( .A1(n165), .A2(n226), .B1(n172), .B2(n258), .ZN(n487) );
  oai22d1 U298 ( .A1(n186), .A2(n194), .B1(n171), .B2(n226), .ZN(n488) );
  oai222d1 U299 ( .A1(n64), .A2(n331), .B1(n328), .B2(n63), .C1(n171), .C2(
        n194), .ZN(n489) );
  oai22d1 U300 ( .A1(n185), .A2(n259), .B1(n164), .B2(n61), .ZN(n490) );
  oai22d1 U301 ( .A1(n184), .A2(n227), .B1(n173), .B2(n259), .ZN(n491) );
  oai22d1 U302 ( .A1(n183), .A2(n195), .B1(n174), .B2(n227), .ZN(n492) );
  oai222d1 U303 ( .A1(n333), .A2(n62), .B1(n328), .B2(n61), .C1(n169), .C2(
        n195), .ZN(n493) );
  oai22d1 U304 ( .A1(n182), .A2(n260), .B1(n175), .B2(n59), .ZN(n494) );
  oai22d1 U305 ( .A1(n181), .A2(n228), .B1(n167), .B2(n260), .ZN(n495) );
  oai22d1 U306 ( .A1(n180), .A2(n196), .B1(n171), .B2(n228), .ZN(n496) );
  oai222d1 U307 ( .A1(n333), .A2(n60), .B1(n328), .B2(n59), .C1(n167), .C2(
        n196), .ZN(n497) );
  oai22d1 U308 ( .A1(n179), .A2(n261), .B1(n172), .B2(n57), .ZN(n498) );
  oai22d1 U309 ( .A1(n178), .A2(n229), .B1(n164), .B2(n261), .ZN(n499) );
  oai22d1 U310 ( .A1(n177), .A2(n197), .B1(n171), .B2(n229), .ZN(n500) );
  oai222d1 U311 ( .A1(n333), .A2(n58), .B1(n328), .B2(n57), .C1(n170), .C2(
        n197), .ZN(n501) );
  oai22d1 U312 ( .A1(n176), .A2(n262), .B1(n167), .B2(n55), .ZN(n502) );
  oai22d1 U313 ( .A1(n176), .A2(n230), .B1(n168), .B2(n262), .ZN(n503) );
  oai22d1 U314 ( .A1(n186), .A2(n198), .B1(n169), .B2(n230), .ZN(n504) );
  oai222d1 U315 ( .A1(n333), .A2(n56), .B1(n328), .B2(n55), .C1(n168), .C2(
        n198), .ZN(n505) );
  oai22d1 U316 ( .A1(n185), .A2(n263), .B1(n170), .B2(n53), .ZN(n506) );
  oai22d1 U317 ( .A1(n184), .A2(n231), .B1(n171), .B2(n263), .ZN(n507) );
  oai22d1 U318 ( .A1(n183), .A2(n199), .B1(n172), .B2(n231), .ZN(n508) );
  oai222d1 U319 ( .A1(n332), .A2(n54), .B1(n328), .B2(n53), .C1(n174), .C2(
        n199), .ZN(n509) );
  oai22d1 U320 ( .A1(n182), .A2(n264), .B1(n172), .B2(n51), .ZN(n510) );
  oai22d1 U321 ( .A1(n181), .A2(n232), .B1(n172), .B2(n264), .ZN(n511) );
  oai22d1 U322 ( .A1(n180), .A2(n200), .B1(n173), .B2(n232), .ZN(n512) );
  oai222d1 U323 ( .A1(n333), .A2(n52), .B1(n328), .B2(n51), .C1(n172), .C2(
        n200), .ZN(n513) );
  oai22d1 U324 ( .A1(n179), .A2(n265), .B1(n174), .B2(n49), .ZN(n514) );
  oai22d1 U325 ( .A1(n178), .A2(n233), .B1(n175), .B2(n265), .ZN(n515) );
  oai22d1 U326 ( .A1(n177), .A2(n201), .B1(n169), .B2(n233), .ZN(n516) );
  oai222d1 U327 ( .A1(n332), .A2(n50), .B1(n329), .B2(n49), .C1(n173), .C2(
        n201), .ZN(n517) );
  oai22d1 U328 ( .A1(n176), .A2(n266), .B1(n173), .B2(n47), .ZN(n518) );
  oai22d1 U329 ( .A1(n186), .A2(n234), .B1(n174), .B2(n266), .ZN(n519) );
  oai22d1 U330 ( .A1(n186), .A2(n202), .B1(n175), .B2(n234), .ZN(n520) );
  oai222d1 U331 ( .A1(n333), .A2(n48), .B1(n329), .B2(n47), .C1(n171), .C2(
        n202), .ZN(n521) );
  oai22d1 U332 ( .A1(n185), .A2(n267), .B1(n170), .B2(n45), .ZN(n522) );
  oai22d1 U333 ( .A1(n184), .A2(n235), .B1(n167), .B2(n267), .ZN(n523) );
  oai22d1 U334 ( .A1(n183), .A2(n203), .B1(n168), .B2(n235), .ZN(n524) );
  oai222d1 U335 ( .A1(n332), .A2(n46), .B1(n329), .B2(n45), .C1(n164), .C2(
        n203), .ZN(n525) );
  oai22d1 U336 ( .A1(n182), .A2(n268), .B1(n169), .B2(n43), .ZN(n526) );
  oai22d1 U337 ( .A1(n181), .A2(n236), .B1(n170), .B2(n268), .ZN(n527) );
  oai22d1 U338 ( .A1(n180), .A2(n204), .B1(n167), .B2(n236), .ZN(n528) );
  oai222d1 U339 ( .A1(n332), .A2(n44), .B1(n329), .B2(n43), .C1(n174), .C2(
        n204), .ZN(n529) );
  oai22d1 U340 ( .A1(n179), .A2(n269), .B1(n168), .B2(n41), .ZN(n530) );
  oai22d1 U341 ( .A1(n178), .A2(n237), .B1(n169), .B2(n269), .ZN(n531) );
  oai22d1 U342 ( .A1(n177), .A2(n205), .B1(n171), .B2(n237), .ZN(n532) );
  oai222d1 U343 ( .A1(n332), .A2(n42), .B1(n329), .B2(n41), .C1(n175), .C2(
        n205), .ZN(n533) );
  oai22d1 U344 ( .A1(n176), .A2(n270), .B1(n172), .B2(n39), .ZN(n534) );
  oai22d1 U345 ( .A1(n183), .A2(n238), .B1(n164), .B2(n270), .ZN(n535) );
  oai22d1 U346 ( .A1(n186), .A2(n206), .B1(n171), .B2(n238), .ZN(n536) );
  oai222d1 U347 ( .A1(n332), .A2(n40), .B1(n329), .B2(n39), .C1(n173), .C2(
        n206), .ZN(n537) );
  oai22d1 U348 ( .A1(n185), .A2(n271), .B1(n167), .B2(n37), .ZN(n538) );
  oai22d1 U349 ( .A1(n184), .A2(n239), .B1(n169), .B2(n271), .ZN(n539) );
  oai22d1 U350 ( .A1(n183), .A2(n207), .B1(n170), .B2(n239), .ZN(n540) );
  oai222d1 U351 ( .A1(n332), .A2(n38), .B1(n329), .B2(n37), .C1(n173), .C2(
        n207), .ZN(n541) );
  oai22d1 U352 ( .A1(n182), .A2(n272), .B1(n171), .B2(n35), .ZN(n542) );
  oai22d1 U353 ( .A1(n181), .A2(n240), .B1(n172), .B2(n272), .ZN(n543) );
  oai22d1 U354 ( .A1(n180), .A2(n208), .B1(n172), .B2(n240), .ZN(n544) );
  oai222d1 U355 ( .A1(n332), .A2(n36), .B1(n329), .B2(n35), .C1(n171), .C2(
        n208), .ZN(n545) );
  oai22d1 U356 ( .A1(n179), .A2(n273), .B1(n172), .B2(n33), .ZN(n546) );
  oai22d1 U357 ( .A1(n178), .A2(n241), .B1(n173), .B2(n273), .ZN(n547) );
  oai22d1 U358 ( .A1(n177), .A2(n209), .B1(n174), .B2(n241), .ZN(n548) );
  oai222d1 U359 ( .A1(n332), .A2(n34), .B1(n329), .B2(n33), .C1(n166), .C2(
        n209), .ZN(n549) );
  oai22d1 U360 ( .A1(n176), .A2(n274), .B1(n175), .B2(n31), .ZN(n550) );
  oai22d1 U361 ( .A1(n178), .A2(n242), .B1(n173), .B2(n274), .ZN(n551) );
  oai22d1 U362 ( .A1(n186), .A2(n210), .B1(n173), .B2(n242), .ZN(n552) );
  oai222d1 U363 ( .A1(n332), .A2(n32), .B1(n329), .B2(n31), .C1(n174), .C2(
        n210), .ZN(n553) );
  oai22d1 U364 ( .A1(n185), .A2(n275), .B1(n174), .B2(n29), .ZN(n554) );
  oai22d1 U365 ( .A1(n184), .A2(n243), .B1(n175), .B2(n275), .ZN(n555) );
  oai22d1 U366 ( .A1(n183), .A2(n211), .B1(n171), .B2(n243), .ZN(n556) );
  oai222d1 U367 ( .A1(n332), .A2(n30), .B1(n329), .B2(n29), .C1(n170), .C2(
        n211), .ZN(n557) );
  oai22d1 U368 ( .A1(n182), .A2(n276), .B1(n167), .B2(n27), .ZN(n558) );
  oai22d1 U369 ( .A1(n181), .A2(n244), .B1(n168), .B2(n276), .ZN(n559) );
  oai22d1 U370 ( .A1(n180), .A2(n212), .B1(n169), .B2(n244), .ZN(n560) );
  oai222d1 U371 ( .A1(n332), .A2(n28), .B1(n329), .B2(n27), .C1(n168), .C2(
        n212), .ZN(n561) );
  oai22d1 U372 ( .A1(n179), .A2(n277), .B1(n170), .B2(n25), .ZN(n562) );
  oai22d1 U373 ( .A1(n178), .A2(n245), .B1(n167), .B2(n277), .ZN(n563) );
  oai22d1 U374 ( .A1(n177), .A2(n213), .B1(n168), .B2(n245), .ZN(n564) );
  oai222d1 U375 ( .A1(n331), .A2(n26), .B1(n329), .B2(n25), .C1(n167), .C2(
        n213), .ZN(n565) );
  oai22d1 U376 ( .A1(n176), .A2(n278), .B1(n169), .B2(n23), .ZN(n566) );
  oai22d1 U377 ( .A1(n186), .A2(n246), .B1(n170), .B2(n278), .ZN(n567) );
  oai22d1 U378 ( .A1(n186), .A2(n214), .B1(n171), .B2(n246), .ZN(n568) );
  oai222d1 U379 ( .A1(n332), .A2(n24), .B1(n329), .B2(n23), .C1(n169), .C2(
        n214), .ZN(n569) );
  oai22d1 U380 ( .A1(n185), .A2(n279), .B1(n172), .B2(n21), .ZN(n570) );
  oai22d1 U381 ( .A1(n184), .A2(n247), .B1(n171), .B2(n279), .ZN(n571) );
  oai22d1 U382 ( .A1(n183), .A2(n215), .B1(n171), .B2(n247), .ZN(n572) );
  oai222d1 U383 ( .A1(n331), .A2(n22), .B1(n330), .B2(n21), .C1(n171), .C2(
        n215), .ZN(n573) );
  oai22d1 U384 ( .A1(n182), .A2(n280), .B1(n173), .B2(n19), .ZN(n574) );
  oai22d1 U385 ( .A1(n181), .A2(n248), .B1(n174), .B2(n280), .ZN(n575) );
  oai22d1 U386 ( .A1(n180), .A2(n216), .B1(n175), .B2(n248), .ZN(n576) );
  oai222d1 U387 ( .A1(n332), .A2(n20), .B1(n330), .B2(n19), .C1(n169), .C2(
        n216), .ZN(n577) );
  oai22d1 U388 ( .A1(n179), .A2(n281), .B1(n166), .B2(n17), .ZN(n578) );
  oai22d1 U389 ( .A1(n178), .A2(n249), .B1(n171), .B2(n281), .ZN(n579) );
  oai22d1 U390 ( .A1(n177), .A2(n217), .B1(n172), .B2(n249), .ZN(n580) );
  oai222d1 U391 ( .A1(n331), .A2(n18), .B1(n330), .B2(n17), .C1(n168), .C2(
        n217), .ZN(n581) );
  oai22d1 U392 ( .A1(n176), .A2(n282), .B1(n168), .B2(n15), .ZN(n582) );
  oai22d1 U393 ( .A1(n183), .A2(n250), .B1(n172), .B2(n282), .ZN(n583) );
  oai22d1 U394 ( .A1(n186), .A2(n218), .B1(n167), .B2(n250), .ZN(n584) );
  oai222d1 U395 ( .A1(n333), .A2(n16), .B1(n330), .B2(n15), .C1(n173), .C2(
        n218), .ZN(n585) );
  oai22d1 U396 ( .A1(n185), .A2(n283), .B1(n168), .B2(n13), .ZN(n586) );
  oai22d1 U397 ( .A1(n184), .A2(n251), .B1(n169), .B2(n283), .ZN(n587) );
  oai22d1 U398 ( .A1(n183), .A2(n219), .B1(n170), .B2(n251), .ZN(n588) );
  oai222d1 U399 ( .A1(n331), .A2(n14), .B1(n330), .B2(n13), .C1(n171), .C2(
        n219), .ZN(n589) );
  oai22d1 U400 ( .A1(n182), .A2(n284), .B1(n171), .B2(n11), .ZN(n590) );
  oai22d1 U401 ( .A1(n181), .A2(n252), .B1(n172), .B2(n284), .ZN(n591) );
  oai22d1 U402 ( .A1(n180), .A2(n220), .B1(n169), .B2(n252), .ZN(n592) );
  oai222d1 U403 ( .A1(n331), .A2(n12), .B1(n330), .B2(n11), .C1(n174), .C2(
        n220), .ZN(n593) );
  oai22d1 U404 ( .A1(n179), .A2(n285), .B1(n171), .B2(n9), .ZN(n594) );
  oai22d1 U405 ( .A1(n178), .A2(n253), .B1(n173), .B2(n285), .ZN(n595) );
  oai22d1 U406 ( .A1(n177), .A2(n221), .B1(n174), .B2(n253), .ZN(n596) );
  oai222d1 U407 ( .A1(n331), .A2(n10), .B1(n330), .B2(n9), .C1(n172), .C2(n221), .ZN(n597) );
  oai22d1 U408 ( .A1(n176), .A2(n286), .B1(n175), .B2(n7), .ZN(n598) );
  oai22d1 U409 ( .A1(n184), .A2(n254), .B1(n172), .B2(n286), .ZN(n599) );
  oai22d1 U410 ( .A1(n186), .A2(n222), .B1(n173), .B2(n254), .ZN(n600) );
  oai222d1 U411 ( .A1(n331), .A2(n8), .B1(n330), .B2(n7), .C1(n172), .C2(n222), 
        .ZN(n601) );
  oai22d1 U412 ( .A1(n185), .A2(n287), .B1(n174), .B2(n5), .ZN(n602) );
  oai22d1 U413 ( .A1(n184), .A2(n255), .B1(n172), .B2(n287), .ZN(n603) );
  oai22d1 U414 ( .A1(n182), .A2(n223), .B1(n169), .B2(n255), .ZN(n604) );
  oai222d1 U415 ( .A1(n331), .A2(n6), .B1(n330), .B2(n5), .C1(n170), .C2(n223), 
        .ZN(n605) );
  oai22d1 U416 ( .A1(n181), .A2(n288), .B1(n173), .B2(n3), .ZN(n606) );
  oai22d1 U417 ( .A1(n180), .A2(n256), .B1(n173), .B2(n288), .ZN(n607) );
  oai22d1 U418 ( .A1(n179), .A2(n224), .B1(n174), .B2(n256), .ZN(n608) );
  oai222d1 U419 ( .A1(n331), .A2(n4), .B1(n330), .B2(n3), .C1(n167), .C2(n224), 
        .ZN(n609) );
  oai22d1 U420 ( .A1(n178), .A2(n289), .B1(n175), .B2(n1), .ZN(n610) );
  oai22d1 U421 ( .A1(n177), .A2(n257), .B1(n168), .B2(n289), .ZN(n611) );
  oai22d1 U422 ( .A1(n176), .A2(n225), .B1(n169), .B2(n257), .ZN(n612) );
  oai222d1 U423 ( .A1(n334), .A2(n2), .B1(n326), .B2(n1), .C1(n175), .C2(n225), 
        .ZN(n613) );
  buffd1 U3 ( .I(n65), .Z(n177) );
  buffd1 U4 ( .I(n163), .Z(n182) );
  buffd1 U5 ( .I(n65), .Z(n180) );
  buffd1 U6 ( .I(n65), .Z(n179) );
  buffd1 U7 ( .I(n65), .Z(n178) );
  buffd1 U8 ( .I(n65), .Z(n181) );
  buffd1 U9 ( .I(n65), .Z(n176) );
  buffd1 U10 ( .I(n165), .Z(n185) );
  buffd1 U11 ( .I(n163), .Z(n184) );
  buffd1 U12 ( .I(n163), .Z(n183) );
  buffd1 U13 ( .I(n165), .Z(n186) );
  buffd3 U14 ( .I(n162), .Z(n171) );
  buffd3 U15 ( .I(n164), .Z(n173) );
  buffd3 U16 ( .I(n162), .Z(n172) );
  buffd3 U17 ( .I(n164), .Z(n167) );
  buffd3 U18 ( .I(n164), .Z(n169) );
  buffd3 U19 ( .I(n164), .Z(n168) );
  buffd1 U20 ( .I(n162), .Z(n170) );
  buffd1 U21 ( .I(n166), .Z(n175) );
  buffd1 U22 ( .I(n166), .Z(n174) );
  clk2d2 U23 ( .CLK(n356), .CN(n65), .C(n162) );
  clk2d2 U24 ( .CLK(n356), .CN(n163), .C(n164) );
  clk2d2 U25 ( .CLK(n356), .CN(n165), .C(n166) );
  nd02d0 U26 ( .A1(n331), .A2(n326), .ZN(n356) );
  inv0d0 U27 ( .I(LoadWeights), .ZN(n340) );
  inv0d0 U28 ( .I(rst), .ZN(n695) );
  buffd1 U29 ( .I(n340), .Z(n331) );
  buffd1 U30 ( .I(n340), .Z(n339) );
  buffd1 U31 ( .I(n340), .Z(n338) );
  buffd1 U32 ( .I(n340), .Z(n337) );
  buffd1 U33 ( .I(n340), .Z(n336) );
  buffd1 U34 ( .I(n340), .Z(n335) );
  buffd1 U35 ( .I(n340), .Z(n334) );
  buffd1 U36 ( .I(n340), .Z(n332) );
  buffd1 U37 ( .I(n340), .Z(n333) );
  buffd1 U38 ( .I(n320), .Z(n297) );
  buffd1 U39 ( .I(n320), .Z(n298) );
  buffd1 U40 ( .I(n320), .Z(n299) );
  buffd1 U41 ( .I(n319), .Z(n300) );
  buffd1 U42 ( .I(n319), .Z(n301) );
  buffd1 U43 ( .I(n319), .Z(n302) );
  buffd1 U44 ( .I(n318), .Z(n303) );
  buffd1 U45 ( .I(n318), .Z(n304) );
  buffd1 U46 ( .I(n318), .Z(n305) );
  buffd1 U47 ( .I(n317), .Z(n307) );
  buffd1 U48 ( .I(n317), .Z(n306) );
  buffd1 U49 ( .I(n325), .Z(n187) );
  buffd1 U50 ( .I(n325), .Z(n188) );
  buffd1 U51 ( .I(n324), .Z(n189) );
  buffd1 U52 ( .I(n324), .Z(n190) );
  buffd1 U53 ( .I(n324), .Z(n191) );
  buffd1 U54 ( .I(n323), .Z(n192) );
  buffd1 U55 ( .I(n323), .Z(n193) );
  buffd1 U56 ( .I(n323), .Z(n290) );
  buffd1 U57 ( .I(n322), .Z(n291) );
  buffd1 U58 ( .I(n322), .Z(n292) );
  buffd1 U59 ( .I(n322), .Z(n293) );
  buffd1 U60 ( .I(n321), .Z(n294) );
  buffd1 U61 ( .I(n321), .Z(n295) );
  buffd1 U62 ( .I(n321), .Z(n296) );
  buffd1 U63 ( .I(n315), .Z(n312) );
  buffd1 U64 ( .I(n316), .Z(n310) );
  buffd1 U65 ( .I(n316), .Z(n311) );
  buffd1 U66 ( .I(n316), .Z(n309) );
  buffd1 U67 ( .I(n315), .Z(n313) );
  buffd1 U68 ( .I(n317), .Z(n308) );
  buffd1 U69 ( .I(n315), .Z(n314) );
  buffd1 U70 ( .I(n357), .Z(n326) );
  buffd1 U71 ( .I(n357), .Z(n329) );
  buffd1 U72 ( .I(n357), .Z(n328) );
  buffd1 U73 ( .I(n357), .Z(n327) );
  buffd1 U74 ( .I(n357), .Z(n330) );
  buffd1 U75 ( .I(n695), .Z(n320) );
  buffd1 U76 ( .I(n695), .Z(n319) );
  buffd1 U77 ( .I(n695), .Z(n318) );
  buffd1 U78 ( .I(n695), .Z(n324) );
  buffd1 U79 ( .I(n695), .Z(n323) );
  buffd1 U80 ( .I(n695), .Z(n322) );
  buffd1 U81 ( .I(n695), .Z(n321) );
  buffd1 U82 ( .I(n695), .Z(n317) );
  buffd1 U83 ( .I(n695), .Z(n316) );
  buffd1 U84 ( .I(n695), .Z(n315) );
  buffd1 U85 ( .I(n695), .Z(n325) );
  inv0d0 U86 ( .I(n4), .ZN(WA[1]) );
  inv0d0 U87 ( .I(n36), .ZN(WA[17]) );
  inv0d0 U88 ( .I(n6), .ZN(WA[2]) );
  inv0d0 U89 ( .I(n10), .ZN(WA[4]) );
  inv0d0 U90 ( .I(n38), .ZN(WA[18]) );
  inv0d0 U91 ( .I(n42), .ZN(WA[20]) );
  inv0d0 U92 ( .I(n8), .ZN(WA[3]) );
  inv0d0 U93 ( .I(n52), .ZN(WA[25]) );
  inv0d0 U94 ( .I(n40), .ZN(WA[19]) );
  inv0d0 U95 ( .I(n20), .ZN(WA[9]) );
  inv0d0 U96 ( .I(n54), .ZN(WA[26]) );
  inv0d0 U97 ( .I(n58), .ZN(WA[28]) );
  inv0d0 U98 ( .I(n22), .ZN(WA[10]) );
  inv0d0 U99 ( .I(n26), .ZN(WA[12]) );
  inv0d0 U100 ( .I(n56), .ZN(WA[27]) );
  inv0d0 U101 ( .I(n24), .ZN(WA[11]) );
  inv0d0 U102 ( .I(n3), .ZN(WB[1]) );
  inv0d0 U103 ( .I(n35), .ZN(WB[17]) );
  inv0d0 U104 ( .I(n5), .ZN(WB[2]) );
  inv0d0 U105 ( .I(n37), .ZN(WB[18]) );
  inv0d0 U106 ( .I(n9), .ZN(WB[4]) );
  inv0d0 U107 ( .I(n41), .ZN(WB[20]) );
  inv0d0 U108 ( .I(n7), .ZN(WB[3]) );
  inv0d0 U109 ( .I(n19), .ZN(WB[9]) );
  inv0d0 U110 ( .I(n39), .ZN(WB[19]) );
  inv0d0 U111 ( .I(n51), .ZN(WB[25]) );
  inv0d0 U112 ( .I(n21), .ZN(WB[10]) );
  inv0d0 U113 ( .I(n53), .ZN(WB[26]) );
  inv0d0 U114 ( .I(n25), .ZN(WB[12]) );
  inv0d0 U115 ( .I(n57), .ZN(WB[28]) );
  inv0d0 U116 ( .I(n23), .ZN(WB[11]) );
  inv0d0 U117 ( .I(n55), .ZN(WB[27]) );
  inv0d0 U118 ( .I(n2), .ZN(WA[0]) );
  inv0d0 U119 ( .I(n34), .ZN(WA[16]) );
  inv0d0 U120 ( .I(n50), .ZN(WA[24]) );
  inv0d0 U121 ( .I(n18), .ZN(WA[8]) );
  inv0d0 U122 ( .I(n1), .ZN(WB[0]) );
  inv0d0 U123 ( .I(n33), .ZN(WB[16]) );
  inv0d0 U124 ( .I(n17), .ZN(WB[8]) );
  inv0d0 U125 ( .I(n49), .ZN(WB[24]) );
  inv0d0 U126 ( .I(n14), .ZN(WA[6]) );
  inv0d0 U127 ( .I(n46), .ZN(WA[22]) );
  inv0d0 U128 ( .I(n62), .ZN(WA[30]) );
  inv0d0 U129 ( .I(n30), .ZN(WA[14]) );
  inv0d0 U130 ( .I(n12), .ZN(WA[5]) );
  inv0d0 U131 ( .I(n44), .ZN(WA[21]) );
  inv0d0 U132 ( .I(n13), .ZN(WB[6]) );
  inv0d0 U133 ( .I(n45), .ZN(WB[22]) );
  inv0d0 U134 ( .I(n60), .ZN(WA[29]) );
  inv0d0 U135 ( .I(n28), .ZN(WA[13]) );
  inv0d0 U136 ( .I(n29), .ZN(WB[14]) );
  inv0d0 U137 ( .I(n61), .ZN(WB[30]) );
  inv0d0 U138 ( .I(n11), .ZN(WB[5]) );
  inv0d0 U139 ( .I(n43), .ZN(WB[21]) );
  inv0d0 U140 ( .I(n27), .ZN(WB[13]) );
  inv0d0 U141 ( .I(n59), .ZN(WB[29]) );
  nd02d1 U142 ( .A1(RotateWeights), .A2(n331), .ZN(n357) );
  inv0d0 U143 ( .I(H0[13]), .ZN(n653) );
  inv0d0 U144 ( .I(H0[14]), .ZN(n650) );
  inv0d0 U145 ( .I(H0[15]), .ZN(n647) );
  inv0d0 U146 ( .I(H0[16]), .ZN(n644) );
  inv0d0 U147 ( .I(H0[17]), .ZN(n641) );
  inv0d0 U148 ( .I(H0[18]), .ZN(n638) );
  inv0d0 U149 ( .I(H0[19]), .ZN(n635) );
  inv0d0 U150 ( .I(H0[20]), .ZN(n632) );
  inv0d0 U151 ( .I(H0[21]), .ZN(n629) );
  inv0d0 U152 ( .I(H0[22]), .ZN(n626) );
  inv0d0 U153 ( .I(H0[23]), .ZN(n623) );
  inv0d0 U154 ( .I(H0[24]), .ZN(n620) );
  inv0d0 U155 ( .I(H0[25]), .ZN(n617) );
  inv0d0 U156 ( .I(H0[26]), .ZN(n614) );
  inv0d0 U157 ( .I(H0[27]), .ZN(n353) );
  inv0d0 U158 ( .I(H0[28]), .ZN(n350) );
  inv0d0 U159 ( .I(H0[29]), .ZN(n347) );
  inv0d0 U160 ( .I(H0[30]), .ZN(n344) );
  inv0d0 U161 ( .I(H0[31]), .ZN(n341) );
  inv0d0 U162 ( .I(H0[0]), .ZN(n692) );
  inv0d0 U163 ( .I(H0[1]), .ZN(n689) );
  inv0d0 U164 ( .I(H0[2]), .ZN(n686) );
  inv0d0 U165 ( .I(H0[3]), .ZN(n683) );
  inv0d0 U166 ( .I(H0[4]), .ZN(n680) );
  inv0d0 U167 ( .I(H0[5]), .ZN(n677) );
  inv0d0 U424 ( .I(H0[6]), .ZN(n674) );
  inv0d0 U425 ( .I(H0[7]), .ZN(n671) );
  inv0d0 U426 ( .I(H0[8]), .ZN(n668) );
  inv0d0 U427 ( .I(H0[9]), .ZN(n665) );
  inv0d0 U428 ( .I(H0[10]), .ZN(n662) );
  inv0d0 U429 ( .I(H0[11]), .ZN(n659) );
  inv0d0 U430 ( .I(H0[12]), .ZN(n656) );
  inv0d0 U431 ( .I(n48), .ZN(WA[23]) );
  inv0d0 U432 ( .I(n32), .ZN(WA[15]) );
  inv0d0 U433 ( .I(n47), .ZN(WB[23]) );
  inv0d0 U434 ( .I(n31), .ZN(WB[15]) );
  inv0d0 U435 ( .I(n63), .ZN(WB[31]) );
  inv0d0 U436 ( .I(n16), .ZN(WA[7]) );
  inv0d0 U437 ( .I(n64), .ZN(WA[31]) );
  inv0d0 U438 ( .I(n15), .ZN(WB[7]) );
endmodule


module CNeuron_0_DW_mult_uns_3 ( a, b, product );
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


module CNeuron_0_DW_mult_uns_2 ( a, b, product );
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


module CNeuron_0_DW_mult_uns_1 ( a, b, product );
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


module CNeuron_0_DW_mult_uns_0 ( a, b, product );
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


module CNeuron_0_DW01_add_2 ( A, B, CI, SUM, CO );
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


module CNeuron_0_DW01_add_1 ( A, B, CI, SUM, CO );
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


module CNeuron_0_DW01_add_0 ( A, B, CI, SUM, CO );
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

  CNeuron_0_DW_mult_uns_3 mult_22_2_I3 ( .a({\pixels[3][7] , \pixels[3][6] , 
        \pixels[3][5] , \pixels[3][4] , \pixels[3][3] , \pixels[3][2] , 
        \pixels[3][1] , \pixels[3][0] }), .b(H[31:24]), .product({
        SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7, N47, N46, N45, N44, 
        N43, N42, N41, N40}) );
  CNeuron_0_DW_mult_uns_2 mult_22_2_I2 ( .a({\pixels[2][7] , \pixels[2][6] , 
        \pixels[2][5] , \pixels[2][4] , \pixels[2][3] , \pixels[2][2] , 
        \pixels[2][1] , \pixels[2][0] }), .b(H[23:16]), .product({
        SYNOPSYS_UNCONNECTED__8, SYNOPSYS_UNCONNECTED__9, 
        SYNOPSYS_UNCONNECTED__10, SYNOPSYS_UNCONNECTED__11, 
        SYNOPSYS_UNCONNECTED__12, SYNOPSYS_UNCONNECTED__13, 
        SYNOPSYS_UNCONNECTED__14, SYNOPSYS_UNCONNECTED__15, N31, N30, N29, N28, 
        N27, N26, N25, N24}) );
  CNeuron_0_DW_mult_uns_1 mult_22_2 ( .a({\pixels[1][7] , \pixels[1][6] , 
        \pixels[1][5] , \pixels[1][4] , \pixels[1][3] , \pixels[1][2] , 
        \pixels[1][1] , \pixels[1][0] }), .b(H[15:8]), .product({
        SYNOPSYS_UNCONNECTED__16, SYNOPSYS_UNCONNECTED__17, 
        SYNOPSYS_UNCONNECTED__18, SYNOPSYS_UNCONNECTED__19, 
        SYNOPSYS_UNCONNECTED__20, SYNOPSYS_UNCONNECTED__21, 
        SYNOPSYS_UNCONNECTED__22, SYNOPSYS_UNCONNECTED__23, N15, N14, N13, N12, 
        N11, N10, N9, N8}) );
  CNeuron_0_DW_mult_uns_0 mult_20 ( .a({\pixels[0][7] , \pixels[0][6] , 
        \pixels[0][5] , \pixels[0][4] , \pixels[0][3] , \pixels[0][2] , 
        \pixels[0][1] , \pixels[0][0] }), .b(H[7:0]), .product({
        SYNOPSYS_UNCONNECTED__24, SYNOPSYS_UNCONNECTED__25, 
        SYNOPSYS_UNCONNECTED__26, SYNOPSYS_UNCONNECTED__27, 
        SYNOPSYS_UNCONNECTED__28, SYNOPSYS_UNCONNECTED__29, 
        SYNOPSYS_UNCONNECTED__30, SYNOPSYS_UNCONNECTED__31, N7, N6, N5, N4, N3, 
        N2, N1, N0}) );
  CNeuron_0_DW01_add_2 add_2_root_add_0_root_add_22_2_I3 ( .A({N7, N6, N5, N4, 
        N3, N2, N1, N0}), .B({N31, N30, N29, N28, N27, N26, N25, N24}), .CI(
        1'b0), .SUM({N39, N38, N37, N36, N35, N34, N33, N32}) );
  CNeuron_0_DW01_add_1 add_1_root_add_0_root_add_22_2_I3 ( .A({N15, N14, N13, 
        N12, N11, N10, N9, N8}), .B({N47, N46, N45, N44, N43, N42, N41, N40}), 
        .CI(1'b0), .SUM({N23, N22, N21, N20, N19, N18, N17, N16}) );
  CNeuron_0_DW01_add_0 add_0_root_add_0_root_add_22_2_I3 ( .A({N39, N38, N37, 
        N36, N35, N34, N33, N32}), .B({N23, N22, N21, N20, N19, N18, N17, N16}), .CI(1'b0), .SUM(ConvResult) );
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
  denrq1 \pixels_reg[1][5]  ( .D(InData[13]), .ENN(n2), .CP(clk), .Q(
        \pixels[1][5] ) );
  denrq1 \pixels_reg[2][3]  ( .D(InData[19]), .ENN(n3), .CP(clk), .Q(
        \pixels[2][3] ) );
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


module CNeuron_1_DW_mult_uns_3_DW_mult_uns_7 ( a, b, product );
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


module CNeuron_1_DW_mult_uns_2_DW_mult_uns_6 ( a, b, product );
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


module CNeuron_1_DW_mult_uns_1_DW_mult_uns_5 ( a, b, product );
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


module CNeuron_1_DW_mult_uns_0_DW_mult_uns_4 ( a, b, product );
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


module CNeuron_1_DW01_add_2_DW01_add_5 ( A, B, CI, SUM, CO );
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


module CNeuron_1_DW01_add_1_DW01_add_4 ( A, B, CI, SUM, CO );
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


module CNeuron_1_DW01_add_0_DW01_add_3 ( A, B, CI, SUM, CO );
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

  CNeuron_1_DW_mult_uns_3_DW_mult_uns_7 mult_22_2_I3 ( .a({\pixels[3][7] , 
        \pixels[3][6] , \pixels[3][5] , \pixels[3][4] , \pixels[3][3] , 
        \pixels[3][2] , \pixels[3][1] , \pixels[3][0] }), .b(H[31:24]), 
        .product({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7, N47, N46, N45, N44, 
        N43, N42, N41, N40}) );
  CNeuron_1_DW_mult_uns_2_DW_mult_uns_6 mult_22_2_I2 ( .a({\pixels[2][7] , 
        \pixels[2][6] , \pixels[2][5] , \pixels[2][4] , \pixels[2][3] , 
        \pixels[2][2] , \pixels[2][1] , \pixels[2][0] }), .b(H[23:16]), 
        .product({SYNOPSYS_UNCONNECTED__8, SYNOPSYS_UNCONNECTED__9, 
        SYNOPSYS_UNCONNECTED__10, SYNOPSYS_UNCONNECTED__11, 
        SYNOPSYS_UNCONNECTED__12, SYNOPSYS_UNCONNECTED__13, 
        SYNOPSYS_UNCONNECTED__14, SYNOPSYS_UNCONNECTED__15, N31, N30, N29, N28, 
        N27, N26, N25, N24}) );
  CNeuron_1_DW_mult_uns_1_DW_mult_uns_5 mult_22_2 ( .a({\pixels[1][7] , 
        \pixels[1][6] , \pixels[1][5] , \pixels[1][4] , \pixels[1][3] , 
        \pixels[1][2] , \pixels[1][1] , \pixels[1][0] }), .b(H[15:8]), 
        .product({SYNOPSYS_UNCONNECTED__16, SYNOPSYS_UNCONNECTED__17, 
        SYNOPSYS_UNCONNECTED__18, SYNOPSYS_UNCONNECTED__19, 
        SYNOPSYS_UNCONNECTED__20, SYNOPSYS_UNCONNECTED__21, 
        SYNOPSYS_UNCONNECTED__22, SYNOPSYS_UNCONNECTED__23, N15, N14, N13, N12, 
        N11, N10, N9, N8}) );
  CNeuron_1_DW_mult_uns_0_DW_mult_uns_4 mult_20 ( .a({\pixels[0][7] , 
        \pixels[0][6] , \pixels[0][5] , \pixels[0][4] , \pixels[0][3] , 
        \pixels[0][2] , \pixels[0][1] , \pixels[0][0] }), .b(H[7:0]), 
        .product({SYNOPSYS_UNCONNECTED__24, SYNOPSYS_UNCONNECTED__25, 
        SYNOPSYS_UNCONNECTED__26, SYNOPSYS_UNCONNECTED__27, 
        SYNOPSYS_UNCONNECTED__28, SYNOPSYS_UNCONNECTED__29, 
        SYNOPSYS_UNCONNECTED__30, SYNOPSYS_UNCONNECTED__31, N7, N6, N5, N4, N3, 
        N2, N1, N0}) );
  CNeuron_1_DW01_add_2_DW01_add_5 add_2_root_add_0_root_add_22_2_I3 ( .A({N7, 
        N6, N5, N4, N3, N2, N1, N0}), .B({N31, N30, N29, N28, N27, N26, N25, 
        N24}), .CI(1'b0), .SUM({N39, N38, N37, N36, N35, N34, N33, N32}) );
  CNeuron_1_DW01_add_1_DW01_add_4 add_1_root_add_0_root_add_22_2_I3 ( .A({N15, 
        N14, N13, N12, N11, N10, N9, N8}), .B({N47, N46, N45, N44, N43, N42, 
        N41, N40}), .CI(1'b0), .SUM({N23, N22, N21, N20, N19, N18, N17, N16})
         );
  CNeuron_1_DW01_add_0_DW01_add_3 add_0_root_add_0_root_add_22_2_I3 ( .A({N39, 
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
  denrq1 \PooledReg_reg[1][7]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][7] ) );
  denrq1 \PooledReg_reg[3][7]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][7] ) );
  denrq1 \PooledReg_reg[2][7]  ( .D(n19), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[2][7] ) );
  denrq1 \PooledReg_reg[0][7]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][7] ) );
  denrq1 \PooledReg_reg[1][6]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][6] ) );
  denrq1 \PooledReg_reg[3][6]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][6] ) );
  denrq1 \PooledReg_reg[2][6]  ( .D(n19), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[2][6] ) );
  denrq1 \PooledReg_reg[0][6]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][6] ) );
  denrq1 \PooledReg_reg[1][3]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][3] ) );
  denrq1 \PooledReg_reg[3][3]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][3] ) );
  denrq1 \PooledReg_reg[1][5]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][5] ) );
  denrq1 \PooledReg_reg[3][5]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][5] ) );
  denrq1 \PooledReg_reg[2][3]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][3] ) );
  denrq1 \PooledReg_reg[0][3]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][3] ) );
  denrq1 \PooledReg_reg[1][4]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][4] ) );
  denrq1 \PooledReg_reg[3][4]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][4] ) );
  denrq1 \PooledReg_reg[2][5]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][5] ) );
  denrq1 \PooledReg_reg[0][5]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][5] ) );
  denrq1 \PooledReg_reg[2][4]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][4] ) );
  denrq1 \PooledReg_reg[0][4]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][4] ) );
  denrq1 \PooledReg_reg[1][1]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][1] ) );
  denrq1 \PooledReg_reg[3][1]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][1] ) );
  denrq1 \PooledReg_reg[2][1]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][1] ) );
  denrq1 \PooledReg_reg[0][1]  ( .D(n17), .ENN(n5), .CP(clk), .Q(
        \PooledPixels[0][1] ) );
  denrq1 \PooledReg_reg[1][2]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][2] ) );
  denrq1 \PooledReg_reg[3][2]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][2] ) );
  denrq1 \PooledReg_reg[2][2]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][2] ) );
  denrq1 \PooledReg_reg[0][2]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][2] ) );
  dfnrq1 \PooledReg_reg[1][0]  ( .D(n2), .CP(clk), .Q(\PooledPixels[1][0] ) );
  dfnrq1 \PooledReg_reg[3][0]  ( .D(n4), .CP(clk), .Q(\PooledPixels[3][0] ) );
  dfnrq1 \PooledReg_reg[2][0]  ( .D(n3), .CP(clk), .Q(\PooledPixels[2][0] ) );
  dfnrq1 \PooledReg_reg[0][0]  ( .D(n1), .CP(clk), .Q(\PooledPixels[0][0] ) );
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
  denrq1 \PooledReg_reg[3][7]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][7] ) );
  denrq1 \PooledReg_reg[1][7]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][7] ) );
  denrq1 \PooledReg_reg[2][7]  ( .D(n19), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[2][7] ) );
  denrq1 \PooledReg_reg[0][7]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][7] ) );
  denrq1 \PooledReg_reg[3][6]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][6] ) );
  denrq1 \PooledReg_reg[1][6]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][6] ) );
  denrq1 \PooledReg_reg[2][6]  ( .D(n19), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[2][6] ) );
  denrq1 \PooledReg_reg[0][6]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][6] ) );
  denrq1 \PooledReg_reg[3][3]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][3] ) );
  denrq1 \PooledReg_reg[1][3]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][3] ) );
  denrq1 \PooledReg_reg[3][5]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][5] ) );
  denrq1 \PooledReg_reg[1][5]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][5] ) );
  denrq1 \PooledReg_reg[2][3]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][3] ) );
  denrq1 \PooledReg_reg[0][3]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][3] ) );
  denrq1 \PooledReg_reg[3][4]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][4] ) );
  denrq1 \PooledReg_reg[1][4]  ( .D(n18), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[1][4] ) );
  denrq1 \PooledReg_reg[2][5]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][5] ) );
  denrq1 \PooledReg_reg[0][5]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][5] ) );
  denrq1 \PooledReg_reg[2][4]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][4] ) );
  denrq1 \PooledReg_reg[0][4]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][4] ) );
  denrq1 \PooledReg_reg[3][1]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][1] ) );
  denrq1 \PooledReg_reg[1][1]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][1] ) );
  denrq1 \PooledReg_reg[2][1]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][1] ) );
  denrq1 \PooledReg_reg[0][1]  ( .D(n17), .ENN(n5), .CP(clk), .Q(
        \PooledPixels[0][1] ) );
  denrq1 \PooledReg_reg[3][2]  ( .D(n20), .ENN(n6), .CP(clk), .Q(
        \PooledPixels[3][2] ) );
  denrq1 \PooledReg_reg[1][2]  ( .D(n18), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[1][2] ) );
  denrq1 \PooledReg_reg[2][2]  ( .D(n19), .ENN(n7), .CP(clk), .Q(
        \PooledPixels[2][2] ) );
  denrq1 \PooledReg_reg[0][2]  ( .D(n17), .ENN(n8), .CP(clk), .Q(
        \PooledPixels[0][2] ) );
  dfnrq1 \PooledReg_reg[3][0]  ( .D(n21), .CP(clk), .Q(\PooledPixels[3][0] )
         );
  dfnrq1 \PooledReg_reg[1][0]  ( .D(n23), .CP(clk), .Q(\PooledPixels[1][0] )
         );
  dfnrq1 \PooledReg_reg[2][0]  ( .D(n22), .CP(clk), .Q(\PooledPixels[2][0] )
         );
  dfnrq1 \PooledReg_reg[0][0]  ( .D(n24), .CP(clk), .Q(\PooledPixels[0][0] )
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


module FCNeuron_DW_mult_uns_7_DW_mult_uns_15 ( a, b, product );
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
  inv0d0 U85 ( .I(b[4]), .ZN(n139) );
  inv0d0 U86 ( .I(b[3]), .ZN(n140) );
  inv0d0 U87 ( .I(b[0]), .ZN(n143) );
  inv0d0 U88 ( .I(b[5]), .ZN(n138) );
  inv0d0 U89 ( .I(b[2]), .ZN(n141) );
  inv0d0 U90 ( .I(a[0]), .ZN(n136) );
  inv0d0 U91 ( .I(a[2]), .ZN(n134) );
  inv0d0 U92 ( .I(a[1]), .ZN(n135) );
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


module FCNeuron_DW_mult_uns_6_DW_mult_uns_14 ( a, b, product );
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
  inv0d0 U85 ( .I(b[4]), .ZN(n139) );
  inv0d0 U86 ( .I(b[3]), .ZN(n140) );
  inv0d0 U87 ( .I(b[0]), .ZN(n143) );
  inv0d0 U88 ( .I(b[5]), .ZN(n138) );
  inv0d0 U89 ( .I(b[2]), .ZN(n141) );
  inv0d0 U90 ( .I(a[0]), .ZN(n136) );
  inv0d0 U91 ( .I(a[2]), .ZN(n134) );
  inv0d0 U92 ( .I(a[1]), .ZN(n135) );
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


module FCNeuron_DW_mult_uns_5_DW_mult_uns_13 ( a, b, product );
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
  inv0d0 U85 ( .I(b[4]), .ZN(n139) );
  inv0d0 U86 ( .I(b[3]), .ZN(n140) );
  inv0d0 U87 ( .I(b[0]), .ZN(n143) );
  inv0d0 U88 ( .I(b[5]), .ZN(n138) );
  inv0d0 U89 ( .I(b[2]), .ZN(n141) );
  inv0d0 U90 ( .I(a[0]), .ZN(n136) );
  inv0d0 U91 ( .I(a[2]), .ZN(n134) );
  inv0d0 U92 ( .I(a[1]), .ZN(n135) );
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


module FCNeuron_DW_mult_uns_4_DW_mult_uns_12 ( a, b, product );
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
  inv0d0 U85 ( .I(b[4]), .ZN(n139) );
  inv0d0 U86 ( .I(b[3]), .ZN(n140) );
  inv0d0 U87 ( .I(b[0]), .ZN(n143) );
  inv0d0 U88 ( .I(b[5]), .ZN(n138) );
  inv0d0 U89 ( .I(b[2]), .ZN(n141) );
  inv0d0 U90 ( .I(a[0]), .ZN(n136) );
  inv0d0 U91 ( .I(a[2]), .ZN(n134) );
  inv0d0 U92 ( .I(a[1]), .ZN(n135) );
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


module FCNeuron_DW_mult_uns_3_DW_mult_uns_11 ( a, b, product );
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
  inv0d0 U85 ( .I(b[4]), .ZN(n139) );
  inv0d0 U86 ( .I(b[3]), .ZN(n140) );
  inv0d0 U87 ( .I(b[0]), .ZN(n143) );
  inv0d0 U88 ( .I(b[5]), .ZN(n138) );
  inv0d0 U89 ( .I(b[2]), .ZN(n141) );
  inv0d0 U90 ( .I(a[0]), .ZN(n136) );
  inv0d0 U91 ( .I(a[2]), .ZN(n134) );
  inv0d0 U92 ( .I(a[1]), .ZN(n135) );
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


module FCNeuron_DW_mult_uns_2_DW_mult_uns_10 ( a, b, product );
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
  inv0d0 U85 ( .I(b[4]), .ZN(n139) );
  inv0d0 U86 ( .I(b[3]), .ZN(n140) );
  inv0d0 U87 ( .I(b[0]), .ZN(n143) );
  inv0d0 U88 ( .I(b[5]), .ZN(n138) );
  inv0d0 U89 ( .I(b[2]), .ZN(n141) );
  inv0d0 U90 ( .I(a[0]), .ZN(n136) );
  inv0d0 U91 ( .I(a[2]), .ZN(n134) );
  inv0d0 U92 ( .I(a[1]), .ZN(n135) );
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


module FCNeuron_DW_mult_uns_1_DW_mult_uns_9 ( a, b, product );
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
  inv0d0 U85 ( .I(b[4]), .ZN(n139) );
  inv0d0 U86 ( .I(b[3]), .ZN(n140) );
  inv0d0 U87 ( .I(b[0]), .ZN(n143) );
  inv0d0 U88 ( .I(b[5]), .ZN(n138) );
  inv0d0 U89 ( .I(b[2]), .ZN(n141) );
  inv0d0 U90 ( .I(a[0]), .ZN(n136) );
  inv0d0 U91 ( .I(a[2]), .ZN(n134) );
  inv0d0 U92 ( .I(a[1]), .ZN(n135) );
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


module FCNeuron_DW_mult_uns_0_DW_mult_uns_8 ( a, b, product );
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
  inv0d0 U85 ( .I(b[4]), .ZN(n139) );
  inv0d0 U86 ( .I(b[3]), .ZN(n140) );
  inv0d0 U87 ( .I(b[0]), .ZN(n143) );
  inv0d0 U88 ( .I(b[5]), .ZN(n138) );
  inv0d0 U89 ( .I(b[2]), .ZN(n141) );
  inv0d0 U90 ( .I(a[0]), .ZN(n136) );
  inv0d0 U91 ( .I(a[2]), .ZN(n134) );
  inv0d0 U92 ( .I(a[1]), .ZN(n135) );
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


module FCNeuron_DW01_add_6_DW01_add_12 ( A, B, CI, SUM, CO );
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


module FCNeuron_DW01_add_5_DW01_add_11 ( A, B, CI, SUM, CO );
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


module FCNeuron_DW01_add_4_DW01_add_10 ( A, B, CI, SUM, CO );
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


module FCNeuron_DW01_add_3_DW01_add_9 ( A, B, CI, SUM, CO );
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


module FCNeuron_DW01_add_2_DW01_add_8 ( A, B, CI, SUM, CO );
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


module FCNeuron_DW01_add_1_DW01_add_7 ( A, B, CI, SUM, CO );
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


module FCNeuron_DW01_add_0_DW01_add_6 ( A, B, CI, SUM, CO );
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

  FCNeuron_DW_mult_uns_7_DW_mult_uns_15 mult_12 ( .a(PooledPixelsA[31:24]), 
        .b(WA[31:24]), .product({SYNOPSYS_UNCONNECTED__0, 
        SYNOPSYS_UNCONNECTED__1, SYNOPSYS_UNCONNECTED__2, 
        SYNOPSYS_UNCONNECTED__3, SYNOPSYS_UNCONNECTED__4, 
        SYNOPSYS_UNCONNECTED__5, SYNOPSYS_UNCONNECTED__6, 
        SYNOPSYS_UNCONNECTED__7, N7, N6, N5, N4, N3, N2, N1, N0}) );
  FCNeuron_DW_mult_uns_6_DW_mult_uns_14 mult_12_2 ( .a(PooledPixelsA[23:16]), 
        .b(WA[23:16]), .product({SYNOPSYS_UNCONNECTED__8, 
        SYNOPSYS_UNCONNECTED__9, SYNOPSYS_UNCONNECTED__10, 
        SYNOPSYS_UNCONNECTED__11, SYNOPSYS_UNCONNECTED__12, 
        SYNOPSYS_UNCONNECTED__13, SYNOPSYS_UNCONNECTED__14, 
        SYNOPSYS_UNCONNECTED__15, N15, N14, N13, N12, N11, N10, N9, N8}) );
  FCNeuron_DW_mult_uns_5_DW_mult_uns_13 mult_12_3 ( .a(PooledPixelsA[15:8]), 
        .b(WA[15:8]), .product({SYNOPSYS_UNCONNECTED__16, 
        SYNOPSYS_UNCONNECTED__17, SYNOPSYS_UNCONNECTED__18, 
        SYNOPSYS_UNCONNECTED__19, SYNOPSYS_UNCONNECTED__20, 
        SYNOPSYS_UNCONNECTED__21, SYNOPSYS_UNCONNECTED__22, 
        SYNOPSYS_UNCONNECTED__23, N31, N30, N29, N28, N27, N26, N25, N24}) );
  FCNeuron_DW_mult_uns_4_DW_mult_uns_12 mult_12_4 ( .a(PooledPixelsA[7:0]), 
        .b(WA[7:0]), .product({SYNOPSYS_UNCONNECTED__24, 
        SYNOPSYS_UNCONNECTED__25, SYNOPSYS_UNCONNECTED__26, 
        SYNOPSYS_UNCONNECTED__27, SYNOPSYS_UNCONNECTED__28, 
        SYNOPSYS_UNCONNECTED__29, SYNOPSYS_UNCONNECTED__30, 
        SYNOPSYS_UNCONNECTED__31, N47, N46, N45, N44, N43, N42, N41, N40}) );
  FCNeuron_DW_mult_uns_3_DW_mult_uns_11 mult_12_5 ( .a(PooledPixelsB[31:24]), 
        .b(WB[31:24]), .product({SYNOPSYS_UNCONNECTED__32, 
        SYNOPSYS_UNCONNECTED__33, SYNOPSYS_UNCONNECTED__34, 
        SYNOPSYS_UNCONNECTED__35, SYNOPSYS_UNCONNECTED__36, 
        SYNOPSYS_UNCONNECTED__37, SYNOPSYS_UNCONNECTED__38, 
        SYNOPSYS_UNCONNECTED__39, N63, N62, N61, N60, N59, N58, N57, N56}) );
  FCNeuron_DW_mult_uns_2_DW_mult_uns_10 mult_12_6 ( .a(PooledPixelsB[23:16]), 
        .b(WB[23:16]), .product({SYNOPSYS_UNCONNECTED__40, 
        SYNOPSYS_UNCONNECTED__41, SYNOPSYS_UNCONNECTED__42, 
        SYNOPSYS_UNCONNECTED__43, SYNOPSYS_UNCONNECTED__44, 
        SYNOPSYS_UNCONNECTED__45, SYNOPSYS_UNCONNECTED__46, 
        SYNOPSYS_UNCONNECTED__47, N79, N78, N77, N76, N75, N74, N73, N72}) );
  FCNeuron_DW_mult_uns_1_DW_mult_uns_9 mult_12_7 ( .a(PooledPixelsB[15:8]), 
        .b(WB[15:8]), .product({SYNOPSYS_UNCONNECTED__48, 
        SYNOPSYS_UNCONNECTED__49, SYNOPSYS_UNCONNECTED__50, 
        SYNOPSYS_UNCONNECTED__51, SYNOPSYS_UNCONNECTED__52, 
        SYNOPSYS_UNCONNECTED__53, SYNOPSYS_UNCONNECTED__54, 
        SYNOPSYS_UNCONNECTED__55, N95, N94, N93, N92, N91, N90, N89, N88}) );
  FCNeuron_DW_mult_uns_0_DW_mult_uns_8 mult_12_8 ( .a(PooledPixelsB[7:0]), .b(
        WB[7:0]), .product({SYNOPSYS_UNCONNECTED__56, SYNOPSYS_UNCONNECTED__57, 
        SYNOPSYS_UNCONNECTED__58, SYNOPSYS_UNCONNECTED__59, 
        SYNOPSYS_UNCONNECTED__60, SYNOPSYS_UNCONNECTED__61, 
        SYNOPSYS_UNCONNECTED__62, SYNOPSYS_UNCONNECTED__63, N111, N110, N109, 
        N108, N107, N106, N105, N104}) );
  FCNeuron_DW01_add_6_DW01_add_12 add_6_root_add_0_root_add_12_7 ( .A({N63, 
        N62, N61, N60, N59, N58, N57, N56}), .B({N95, N94, N93, N92, N91, N90, 
        N89, N88}), .CI(1'b0), .SUM({N71, N70, N69, N68, N67, N66, N65, N64})
         );
  FCNeuron_DW01_add_5_DW01_add_11 add_5_root_add_0_root_add_12_7 ( .A({N79, 
        N78, N77, N76, N75, N74, N73, N72}), .B({N111, N110, N109, N108, N107, 
        N106, N105, N104}), .CI(1'b0), .SUM({N55, N54, N53, N52, N51, N50, N49, 
        N48}) );
  FCNeuron_DW01_add_4_DW01_add_10 add_2_root_add_0_root_add_12_7 ( .A({N71, 
        N70, N69, N68, N67, N66, N65, N64}), .B({N55, N54, N53, N52, N51, N50, 
        N49, N48}), .CI(1'b0), .SUM({N23, N22, N21, N20, N19, N18, N17, N16})
         );
  FCNeuron_DW01_add_3_DW01_add_9 add_3_root_add_0_root_add_12_7 ( .A({N15, N14, 
        N13, N12, N11, N10, N9, N8}), .B({N47, N46, N45, N44, N43, N42, N41, 
        N40}), .CI(1'b0), .SUM({N39, N38, N37, N36, N35, N34, N33, N32}) );
  FCNeuron_DW01_add_2_DW01_add_8 add_4_root_add_0_root_add_12_7 ( .A({N31, N30, 
        N29, N28, N27, N26, N25, N24}), .B({N7, N6, N5, N4, N3, N2, N1, N0}), 
        .CI(1'b0), .SUM({N103, N102, N101, N100, N99, N98, N97, N96}) );
  FCNeuron_DW01_add_1_DW01_add_7 add_1_root_add_0_root_add_12_7 ( .A({N103, 
        N102, N101, N100, N99, N98, N97, N96}), .B({N39, N38, N37, N36, N35, 
        N34, N33, N32}), .CI(1'b0), .SUM({N87, N86, N85, N84, N83, N82, N81, 
        N80}) );
  FCNeuron_DW01_add_0_DW01_add_6 add_0_root_add_0_root_add_12_7 ( .A({N23, N22, 
        N21, N20, N19, N18, N17, N16}), .B({N87, N86, N85, N84, N83, N82, N81, 
        N80}), .CI(1'b0), .SUM(sum) );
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
         n1;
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
  buffd1 U1 ( .I(LoadWeights), .Z(n1) );
endmodule

