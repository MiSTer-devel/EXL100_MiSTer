module TMS5220
  (input  I_OSC,
   input  I_ENA,
   input  I_WSn,
   input  I_RSn,
   input  I_DATA,
   input  I_TEST,
   input  [7:0] I_DBUS,
   output [7:0] O_DBUS,
   output O_RDYn,
   output O_INTn,
   output O_M0,
   output O_M1,
   output O_ADD8,
   output O_ADD4,
   output O_ADD2,
   output O_ADD1,
   output O_ROMCLK,
   output O_T11,
   output O_IO,
   output O_PRMOUT,
   output [13:0] O_SPKR);
  reg [2:0] m_ic;
  reg [3:0] m_pc;
  reg [4:0] m_t;
  reg [7:0] m_fifo_ptr;
  reg [8:0] m_pitch_count;
  reg [3:0] m_new_frame_energy_idx;
  reg [6:0] m_new_frame_pitch_idx;
  reg [49:0] m_new_frame_k_idx;
  reg [3:0] tmp_new_frame_energy_idx;
  reg [6:0] tmp_new_frame_pitch_idx;
  reg [49:0] tmp_new_frame_k_idx;
  reg [142:0] m_u;
  reg [129:0] m_x;
  reg m_cyca;
  reg m_rst;
  reg m_clk;
  reg m_ddis;
  reg m_ena;
  reg m_olde;
  reg m_oldp;
  reg m_rdb_clr;
  reg m_rdb_cmd;
  reg m_rdb_flag;
  reg m_rst_cmd;
  reg m_sxt_cmd;
  reg m_rsn;
  reg m_rsn_last;
  reg m_spen;
  reg m_t11;
  reg m_talk;
  reg m_talk_last;
  reg m_talkd;
  reg m_talkd_last;
  reg m_uf;
  reg m_wsn;
  reg m_wsn_last;
  reg m_wr_pending;
  reg m_buffer_empty;
  reg m_buffer_empty_last;
  reg m_buffer_low;
  reg m_buffer_low_last;
  reg m_cycb;
  reg m_inhibit;
  reg m_io_ready;
  reg m_irq_pin;
  reg m_irq_pin_clr;
  reg m_new_frame_voiced;
  reg m_new_frame_unvoiced;
  reg m_new_frame_repeat;
  reg m_new_frame_zero;
  reg m_new_frame_stop;
  reg m_pitch_zero;
  reg m_zpar;
  reg m_uv_zpar;
  reg [1:0] phictr;
  reg [3:0] m_phi;
  reg [7:0] m_wr_reg;
  reg [7:0] m_dbo;
  reg [7:0] m_dbi;
  reg [13:0] m_speech;
  reg [13:0] m_shift;
  reg [12:0] m_rng;
  reg [13:0] m_excitation_data;
  reg [13:0] m_previous_energy;
  reg [13:0] m_current_energy;
  reg [13:0] m_current_pitch;
  reg [13:0] this_sample;
  reg [99:0] m_current_k;
  reg [127:0] m_fifo;
  wire n83;
  wire n84;
  wire n85;
  wire n86;
  localparam n88 = 1'b1;
  localparam n89 = 1'b1;
  localparam n90 = 1'b1;
  localparam n91 = 1'b1;
  localparam n92 = 1'b1;
  localparam n93 = 1'b1;
  wire n94;
  wire n95;
  localparam n96 = 1'b1;
  wire [31:0] n98;
  wire n100;
  wire n101;
  wire [31:0] n104;
  wire n106;
  wire n107;
  wire [1:0] n112;
  wire n114;
  wire [31:0] n115;
  wire n117;
  wire [31:0] n118;
  wire [31:0] n120;
  wire [4:0] n121;
  wire [4:0] n123;
  wire [31:0] n124;
  wire n126;
  wire [31:0] n127;
  wire n129;
  wire n130;
  wire n131;
  wire [31:0] n134;
  wire n136;
  wire n137;
  wire [31:0] n138;
  wire n140;
  wire n141;
  wire [31:0] n142;
  wire n144;
  wire [31:0] n145;
  wire [31:0] n147;
  wire [2:0] n148;
  wire [2:0] n150;
  wire [31:0] n151;
  wire n153;
  wire n154;
  wire [31:0] n155;
  wire [31:0] n157;
  wire [3:0] n158;
  wire [3:0] n159;
  wire [3:0] n162;
  wire n163;
  wire n166;
  wire n167;
  wire n168;
  wire n169;
  wire n170;
  wire n171;
  wire n172;
  wire n181;
  wire n182;
  wire n183;
  wire n184;
  wire n185;
  wire n186;
  wire n187;
  wire n188;
  wire n189;
  wire n190;
  wire n194;
  wire n195;
  wire [31:0] n196;
  wire n198;
  wire [12:0] n199;
  wire [13:0] n201;
  wire n204;
  wire [13:0] n205;
  wire n211;
  wire n212;
  wire n213;
  wire n214;
  wire [31:0] n217;
  wire n219;
  wire n222;
  wire n228;
  wire n230;
  wire n232;
  wire n238;
  wire n239;
  wire n240;
  wire n241;
  wire n242;
  wire n243;
  wire n244;
  wire n245;
  wire n246;
  wire n248;
  wire n250;
  wire n263;
  wire n264;
  wire [11:0] n265;
  wire n266;
  wire n267;
  wire n268;
  wire n269;
  wire n270;
  wire n271;
  wire n272;
  wire [12:0] n273;
  wire [12:0] n274;
  wire [12:0] n276;
  wire [31:0] n282;
  wire n284;
  wire n285;
  wire [31:0] n286;
  wire n288;
  wire n289;
  wire [31:0] n290;
  wire n292;
  wire n293;
  wire n294;
  wire n295;
  wire n296;
  wire n297;
  wire [31:0] n298;
  wire n300;
  wire n301;
  wire [31:0] n302;
  wire n304;
  wire n305;
  wire [31:0] n306;
  wire n308;
  wire n309;
  wire n310;
  wire n311;
  wire n312;
  wire n314;
  wire n316;
  wire n318;
  wire [31:0] n319;
  wire n321;
  wire n322;
  wire [31:0] n323;
  wire [31:0] n325;
  wire [31:0] n326;
  wire n327;
  wire n328;
  wire n329;
  wire [31:0] n330;
  wire [31:0] n332;
  wire [8:0] n333;
  wire [8:0] n335;
  wire n337;
  wire n339;
  wire n340;
  wire n346;
  wire n347;
  wire n348;
  wire [1:0] n349;
  wire [2:0] n350;
  wire [7:0] n352;
  wire n355;
  wire n358;
  wire [7:0] n360;
  wire n363;
  wire n366;
  wire n369;
  wire [31:0] n377;
  wire n379;
  wire n380;
  wire n381;
  wire n382;
  wire n383;
  wire [13:0] n386;
  wire [31:0] n387;
  wire n389;
  wire [5:0] n390;
  wire [13:0] n396;
  wire [13:0] n398;
  wire [13:0] n399;
  wire n401;
  wire n406;
  wire n407;
  wire [31:0] n408;
  wire n410;
  wire n411;
  wire [31:0] n412;
  wire n414;
  wire n415;
  wire [31:0] n416;
  wire n418;
  wire n419;
  wire n420;
  wire n421;
  wire n422;
  wire n423;
  wire n424;
  wire n425;
  wire n426;
  wire n428;
  wire n430;
  wire n432;
  wire n438;
  wire n439;
  wire n440;
  wire n441;
  wire n442;
  wire n443;
  wire n444;
  wire n445;
  wire n446;
  wire [31:0] n447;
  wire n449;
  wire n450;
  wire [31:0] n451;
  wire n453;
  wire n454;
  wire [31:0] n455;
  wire n457;
  wire n458;
  wire n459;
  wire n460;
  wire n461;
  wire [31:0] n462;
  wire n464;
  wire n467;
  wire [31:0] n468;
  wire n470;
  wire n473;
  wire n474;
  wire n475;
  wire n477;
  wire n479;
  wire [31:0] n487;
  wire n489;
  wire n490;
  wire [31:0] n491;
  wire n493;
  wire n494;
  wire [31:0] n495;
  wire n497;
  wire n498;
  wire n499;
  wire n500;
  wire n501;
  wire n502;
  wire n503;
  wire n505;
  wire [31:0] n506;
  wire n508;
  wire [31:0] n509;
  wire n511;
  wire n512;
  wire n513;
  wire n514;
  wire n516;
  wire n517;
  wire n518;
  wire n520;
  wire n522;
  wire [31:0] n530;
  wire n532;
  wire n533;
  wire n534;
  wire n535;
  wire n536;
  wire n537;
  wire n538;
  wire [31:0] n539;
  wire n541;
  wire n542;
  wire [31:0] n543;
  wire [31:0] n549;
  wire [31:0] n550;
  wire [31:0] n551;
  wire [11:0] n552;
  wire [30:0] n558;
  wire [11:0] n559;
  wire [31:0] n560;
  wire [31:0] n561;
  wire [13:0] n562;
  wire [13:0] n563;
  wire [13:0] n565;
  wire n567;
  wire n568;
  wire [31:0] n569;
  wire n571;
  wire n572;
  wire [31:0] n573;
  wire [5:0] n574;
  wire [31:0] n580;
  wire [31:0] n581;
  wire [31:0] n582;
  wire [11:0] n583;
  wire [30:0] n589;
  wire [11:0] n590;
  wire [31:0] n591;
  wire [31:0] n592;
  wire [13:0] n593;
  wire [13:0] n594;
  wire [13:0] n596;
  wire n598;
  wire n599;
  wire [31:0] n600;
  wire n602;
  wire n603;
  wire [31:0] n604;
  wire [31:0] n606;
  wire [3:0] n607;
  wire [3:0] n609;
  wire [31:0] n611;
  wire [31:0] n613;
  wire [3:0] n614;
  wire [3:0] n616;
  wire [31:0] n619;
  wire [31:0] n620;
  wire [31:0] n622;
  wire [3:0] n623;
  wire [3:0] n625;
  wire [4:0] n629;
  wire [31:0] n631;
  wire [31:0] n633;
  wire [3:0] n634;
  wire [3:0] n636;
  wire [31:0] n641;
  wire [31:0] n642;
  wire [31:0] n644;
  wire [3:0] n645;
  wire [3:0] n647;
  wire [31:0] n650;
  wire [31:0] n651;
  wire [11:0] n652;
  wire [30:0] n658;
  wire [11:0] n659;
  wire [31:0] n660;
  wire [31:0] n661;
  wire [9:0] n662;
  wire [99:0] n664;
  wire n667;
  wire n668;
  wire n669;
  wire [31:0] n670;
  wire [31:0] n672;
  wire [3:0] n673;
  wire [3:0] n675;
  wire n679;
  wire [31:0] n680;
  wire n682;
  wire n683;
  wire [31:0] n684;
  wire [31:0] n686;
  wire [3:0] n687;
  wire [3:0] n689;
  wire [31:0] n691;
  wire [31:0] n693;
  wire [3:0] n694;
  wire [3:0] n696;
  wire [31:0] n699;
  wire [31:0] n700;
  wire [31:0] n702;
  wire [3:0] n703;
  wire [3:0] n705;
  wire [4:0] n709;
  wire [31:0] n711;
  wire [31:0] n713;
  wire [3:0] n714;
  wire [3:0] n716;
  wire [31:0] n721;
  wire [31:0] n722;
  wire [31:0] n724;
  wire [3:0] n725;
  wire [3:0] n727;
  wire [31:0] n730;
  wire [31:0] n731;
  wire [11:0] n732;
  wire [30:0] n738;
  wire [11:0] n739;
  wire [31:0] n740;
  wire [31:0] n741;
  wire [9:0] n742;
  wire [99:0] n744;
  wire [99:0] n745;
  wire n748;
  wire n749;
  wire n750;
  wire [3:0] n751;
  reg [13:0] n752;
  reg [13:0] n753;
  reg [99:0] n754;
  wire [13:0] n755;
  wire [13:0] n756;
  wire [99:0] n757;
  wire [13:0] n759;
  wire [13:0] n761;
  wire [99:0] n762;
  wire n772;
  wire n773;
  wire n774;
  wire [31:0] n775;
  wire [31:0] n776;
  wire [31:0] n777;
  wire [21:0] n778;
  wire [21:0] n780;
  wire [12:0] n782;
  wire n784;
  wire [12:0] n785;
  wire [31:0] n786;
  wire [9:0] n787;
  wire [31:0] n788;
  wire [12:0] n789;
  wire [31:0] n790;
  wire [31:0] n791;
  wire [21:0] n792;
  wire [21:0] n794;
  wire [31:0] n795;
  wire [31:0] n796;
  wire [12:0] n797;
  wire n799;
  wire [12:0] n800;
  wire [31:0] n801;
  wire [9:0] n802;
  wire [31:0] n803;
  wire [12:0] n804;
  wire [31:0] n805;
  wire [31:0] n806;
  wire [21:0] n807;
  wire [21:0] n809;
  wire [31:0] n810;
  wire [31:0] n811;
  wire [12:0] n812;
  wire n814;
  wire [12:0] n815;
  wire [31:0] n816;
  wire [9:0] n817;
  wire [31:0] n818;
  wire [12:0] n819;
  wire [31:0] n820;
  wire [31:0] n821;
  wire [21:0] n822;
  wire [21:0] n824;
  wire [31:0] n825;
  wire [31:0] n826;
  wire [12:0] n827;
  wire [12:0] n828;
  wire [31:0] n829;
  wire [9:0] n830;
  wire [31:0] n831;
  wire [12:0] n832;
  wire [31:0] n833;
  wire [31:0] n834;
  wire [21:0] n835;
  wire [21:0] n837;
  wire [31:0] n838;
  wire [31:0] n839;
  wire [12:0] n840;
  wire n842;
  wire [12:0] n843;
  wire [31:0] n844;
  wire [9:0] n845;
  wire [31:0] n846;
  wire [12:0] n847;
  wire [31:0] n848;
  wire [31:0] n849;
  wire [21:0] n850;
  wire [21:0] n852;
  wire [31:0] n853;
  wire [31:0] n854;
  wire [12:0] n855;
  wire [12:0] n856;
  wire [31:0] n857;
  wire [9:0] n858;
  wire [31:0] n859;
  wire [12:0] n860;
  wire [31:0] n861;
  wire [31:0] n862;
  wire [21:0] n863;
  wire [21:0] n865;
  wire [31:0] n866;
  wire [31:0] n867;
  wire [12:0] n868;
  wire n870;
  wire [12:0] n871;
  wire [31:0] n872;
  wire [9:0] n873;
  wire [31:0] n874;
  wire [12:0] n875;
  wire [31:0] n876;
  wire [31:0] n877;
  wire [21:0] n878;
  wire [21:0] n880;
  wire [31:0] n881;
  wire [31:0] n882;
  wire [12:0] n883;
  wire [12:0] n884;
  wire [31:0] n885;
  wire [9:0] n886;
  wire [31:0] n887;
  wire [12:0] n888;
  wire [31:0] n889;
  wire [31:0] n890;
  wire [21:0] n891;
  wire [21:0] n893;
  wire [31:0] n894;
  wire [31:0] n895;
  wire [12:0] n896;
  wire n898;
  wire [12:0] n899;
  wire [31:0] n900;
  wire [9:0] n901;
  wire [31:0] n902;
  wire [12:0] n903;
  wire [31:0] n904;
  wire [31:0] n905;
  wire [21:0] n906;
  wire [21:0] n908;
  wire [31:0] n909;
  wire [31:0] n910;
  wire [12:0] n911;
  wire [12:0] n912;
  wire [31:0] n913;
  wire [9:0] n914;
  wire [31:0] n915;
  wire [12:0] n916;
  wire [31:0] n917;
  wire [31:0] n918;
  wire [21:0] n919;
  wire [21:0] n921;
  wire [31:0] n922;
  wire [31:0] n923;
  wire [12:0] n924;
  wire n926;
  wire [12:0] n927;
  wire [31:0] n928;
  wire [9:0] n929;
  wire [31:0] n930;
  wire [12:0] n931;
  wire [31:0] n932;
  wire [31:0] n933;
  wire [21:0] n934;
  wire [21:0] n936;
  wire [31:0] n937;
  wire [31:0] n938;
  wire [12:0] n939;
  wire [12:0] n940;
  wire [31:0] n941;
  wire [9:0] n942;
  wire [31:0] n943;
  wire [12:0] n944;
  wire [31:0] n945;
  wire [31:0] n946;
  wire [21:0] n947;
  wire [21:0] n949;
  wire [31:0] n950;
  wire [31:0] n951;
  wire [12:0] n952;
  wire n954;
  wire [12:0] n955;
  wire [31:0] n956;
  wire [9:0] n957;
  wire [31:0] n958;
  wire [12:0] n959;
  wire [31:0] n960;
  wire [31:0] n961;
  wire [21:0] n962;
  wire [21:0] n964;
  wire [31:0] n965;
  wire [31:0] n966;
  wire [12:0] n967;
  wire [12:0] n968;
  wire [31:0] n969;
  wire [9:0] n970;
  wire [31:0] n971;
  wire [12:0] n972;
  wire [31:0] n973;
  wire [31:0] n974;
  wire [21:0] n975;
  wire [21:0] n977;
  wire [31:0] n978;
  wire [31:0] n979;
  wire [12:0] n980;
  wire n982;
  wire [12:0] n983;
  wire [31:0] n984;
  wire [9:0] n985;
  wire [31:0] n986;
  wire [12:0] n987;
  wire [31:0] n988;
  wire [31:0] n989;
  wire [21:0] n990;
  wire [21:0] n992;
  wire [31:0] n993;
  wire [31:0] n994;
  wire [12:0] n995;
  wire [12:0] n996;
  wire [31:0] n997;
  wire [9:0] n998;
  wire [31:0] n999;
  wire [12:0] n1000;
  wire [31:0] n1001;
  wire [31:0] n1002;
  wire [21:0] n1003;
  wire [21:0] n1005;
  wire [31:0] n1006;
  wire [31:0] n1007;
  wire [12:0] n1008;
  wire n1010;
  wire [12:0] n1011;
  wire [31:0] n1012;
  wire [9:0] n1013;
  wire [31:0] n1014;
  wire [12:0] n1015;
  wire [31:0] n1016;
  wire [31:0] n1017;
  wire [21:0] n1018;
  wire [21:0] n1020;
  wire [31:0] n1021;
  wire [31:0] n1022;
  wire [12:0] n1023;
  wire [12:0] n1024;
  wire [31:0] n1025;
  wire [9:0] n1026;
  wire [31:0] n1027;
  wire [12:0] n1028;
  wire [31:0] n1029;
  wire [31:0] n1030;
  wire [21:0] n1031;
  wire [21:0] n1033;
  wire [31:0] n1034;
  wire [31:0] n1035;
  wire [12:0] n1036;
  wire n1038;
  wire [12:0] n1039;
  wire [31:0] n1040;
  wire [9:0] n1041;
  wire [31:0] n1042;
  wire [12:0] n1043;
  wire [31:0] n1044;
  wire [31:0] n1045;
  wire [21:0] n1046;
  wire [21:0] n1048;
  wire [31:0] n1049;
  wire [31:0] n1050;
  wire [12:0] n1051;
  wire [12:0] n1052;
  wire [12:0] n1053;
  wire [13:0] n1054;
  wire n1056;
  wire [11:0] n1057;
  wire [12:0] n1058;
  reg [12:0] n1059;
  wire [12:0] n1060;
  reg [12:0] n1061;
  wire [12:0] n1062;
  reg [12:0] n1063;
  wire [12:0] n1064;
  reg [12:0] n1065;
  wire [12:0] n1066;
  reg [12:0] n1067;
  wire [12:0] n1068;
  reg [12:0] n1069;
  wire [12:0] n1070;
  reg [12:0] n1071;
  wire [12:0] n1072;
  reg [12:0] n1073;
  wire [12:0] n1074;
  reg [12:0] n1075;
  wire [12:0] n1076;
  reg [12:0] n1077;
  wire [12:0] n1078;
  reg [12:0] n1079;
  wire [12:0] n1080;
  reg [12:0] n1081;
  wire [12:0] n1082;
  reg [12:0] n1083;
  wire [12:0] n1084;
  reg [12:0] n1085;
  wire [12:0] n1086;
  reg [12:0] n1087;
  wire [12:0] n1088;
  reg [12:0] n1089;
  wire [12:0] n1090;
  reg [12:0] n1091;
  wire [12:0] n1092;
  reg [12:0] n1093;
  wire [12:0] n1094;
  reg [12:0] n1095;
  wire [12:0] n1096;
  reg [12:0] n1097;
  wire [12:0] n1098;
  reg [12:0] n1099;
  reg [13:0] n1100;
  reg [13:0] n1101;
  wire [142:0] n1102;
  wire [142:0] n1103;
  wire [129:0] n1104;
  wire [129:0] n1105;
  wire [13:0] n1106;
  wire [13:0] n1107;
  wire [142:0] n1109;
  wire [129:0] n1111;
  wire [13:0] n1113;
  wire [13:0] n1114;
  wire n1126;
  wire n1127;
  wire n1128;
  wire n1129;
  wire [2:0] n1130;
  wire n1132;
  wire n1134;
  wire n1136;
  wire n1138;
  wire n1140;
  wire n1142;
  wire n1144;
  wire n1146;
  wire [7:0] n1147;
  reg n1150;
  reg n1153;
  reg n1156;
  wire n1158;
  wire n1161;
  wire n1164;
  wire n1169;
  wire n1170;
  wire n1171;
  wire n1178;
  wire n1179;
  wire n1180;
  wire n1182;
  wire n1184;
  wire [31:0] n1192;
  wire n1194;
  wire n1195;
  wire [31:0] n1196;
  wire n1198;
  wire n1199;
  wire [31:0] n1200;
  wire n1202;
  wire n1203;
  wire n1204;
  wire n1205;
  wire n1206;
  wire n1207;
  wire n1208;
  wire [31:0] n1209;
  wire n1211;
  wire n1212;
  wire [31:0] n1213;
  wire n1215;
  wire n1216;
  wire n1217;
  wire [31:0] n1218;
  wire n1220;
  wire n1221;
  wire n1222;
  wire [31:0] n1223;
  wire n1225;
  wire n1226;
  wire n1227;
  wire n1230;
  wire n1231;
  wire n1233;
  wire n1239;
  wire n1241;
  wire n1242;
  wire n1243;
  wire n1244;
  wire n1245;
  wire n1246;
  wire n1247;
  wire n1248;
  wire n1249;
  wire [31:0] n1250;
  wire n1252;
  wire n1253;
  wire [31:0] n1254;
  wire n1256;
  wire n1257;
  wire n1258;
  wire n1260;
  wire n1262;
  wire [31:0] n1263;
  wire n1265;
  wire n1266;
  wire [31:0] n1267;
  wire n1269;
  wire n1270;
  wire [31:0] n1271;
  wire n1273;
  wire n1274;
  wire n1275;
  wire n1276;
  wire n1277;
  wire n1278;
  wire [31:0] n1279;
  wire n1281;
  wire [31:0] n1282;
  wire n1284;
  wire n1285;
  wire [31:0] n1286;
  wire n1288;
  wire n1289;
  wire n1292;
  wire n1294;
  wire n1295;
  wire n1303;
  wire n1305;
  wire n1306;
  wire n1307;
  wire n1308;
  wire n1309;
  wire n1310;
  wire n1311;
  wire [31:0] n1312;
  wire n1314;
  wire n1315;
  wire n1316;
  wire n1317;
  wire [1:0] n1318;
  wire n1319;
  wire [2:0] n1320;
  wire n1321;
  wire [3:0] n1322;
  wire n1323;
  wire [4:0] n1324;
  wire n1325;
  wire [5:0] n1326;
  wire n1327;
  wire [6:0] n1328;
  wire n1329;
  wire [7:0] n1330;
  wire n1332;
  wire [7:0] n1333;
  wire [7:0] n1335;
  wire n1336;
  wire [7:0] n1337;
  wire [127:0] n1339;
  wire n1340;
  wire n1342;
  wire n1343;
  wire n1344;
  wire n1345;
  wire n1346;
  wire n1347;
  wire n1348;
  wire n1349;
  wire n1350;
  wire [31:0] n1351;
  wire n1353;
  wire n1354;
  wire [31:0] n1355;
  wire n1357;
  wire n1358;
  wire n1359;
  wire [31:0] n1360;
  wire n1362;
  wire n1363;
  wire [31:0] n1364;
  wire n1366;
  wire n1367;
  wire n1368;
  wire n1369;
  wire n1370;
  wire n1371;
  wire [31:0] n1372;
  wire n1374;
  wire [31:0] n1375;
  wire [31:0] n1377;
  wire [7:0] n1378;
  wire [123:0] n1379;
  wire [127:0] n1381;
  wire [3:0] n1382;
  wire [3:0] n1384;
  wire n1386;
  wire [3:0] n1387;
  wire n1389;
  wire n1391;
  wire n1393;
  wire n1396;
  wire n1397;
  wire n1399;
  wire n1400;
  wire [7:0] n1401;
  wire [3:0] n1402;
  wire n1405;
  wire n1406;
  wire n1407;
  wire n1408;
  wire [127:0] n1409;
  wire n1411;
  wire n1412;
  wire n1413;
  wire n1414;
  wire [31:0] n1415;
  wire n1417;
  wire [31:0] n1418;
  wire [31:0] n1420;
  wire [31:0] n1422;
  wire [7:0] n1423;
  wire [120:0] n1424;
  wire [127:0] n1426;
  wire n1427;
  wire [5:0] n1428;
  wire [6:0] n1430;
  wire [5:0] n1431;
  wire n1433;
  wire n1435;
  wire n1437;
  wire [7:0] n1438;
  wire [6:0] n1439;
  wire n1442;
  wire n1443;
  wire n1444;
  wire n1445;
  wire [127:0] n1446;
  wire n1447;
  wire n1448;
  wire n1450;
  wire n1451;
  wire n1452;
  wire n1453;
  wire n1454;
  wire n1456;
  wire n1457;
  wire n1458;
  wire n1459;
  wire [31:0] n1460;
  wire [31:0] n1461;
  wire [31:0] n1463;
  wire [3:0] n1464;
  wire [31:0] n1470;
  wire [31:0] n1472;
  wire n1473;
  wire [31:0] n1474;
  wire [31:0] n1475;
  wire [31:0] n1477;
  wire [3:0] n1478;
  wire [31:0] n1484;
  wire [31:0] n1485;
  wire [7:0] n1486;
  wire [31:0] n1487;
  wire [31:0] n1489;
  wire [3:0] n1490;
  wire [122:0] n1496;
  wire [127:0] n1498;
  wire [31:0] n1499;
  wire [31:0] n1501;
  wire [3:0] n1502;
  wire [3:0] n1504;
  wire [4:0] n1506;
  wire n1510;
  wire [123:0] n1511;
  wire [127:0] n1513;
  wire [31:0] n1514;
  wire [31:0] n1516;
  wire [3:0] n1517;
  wire [3:0] n1519;
  wire [3:0] n1521;
  wire [4:0] n1523;
  wire n1526;
  wire [124:0] n1527;
  wire [127:0] n1529;
  wire [31:0] n1530;
  wire [31:0] n1532;
  wire [3:0] n1533;
  wire [3:0] n1535;
  wire [2:0] n1537;
  wire [4:0] n1539;
  wire [1:0] n1541;
  reg [49:0] n1542;
  reg [127:0] n1543;
  wire [7:0] n1544;
  wire [49:0] n1545;
  wire n1548;
  wire [127:0] n1549;
  wire n1550;
  wire n1551;
  wire n1553;
  wire n1554;
  wire n1557;
  wire n1558;
  wire n1559;
  wire n1560;
  wire n1561;
  wire [31:0] n1562;
  wire [31:0] n1563;
  wire [31:0] n1565;
  wire [3:0] n1566;
  wire [31:0] n1572;
  wire [31:0] n1574;
  wire n1575;
  wire [31:0] n1576;
  wire [31:0] n1577;
  wire [31:0] n1579;
  wire [3:0] n1580;
  wire [31:0] n1586;
  wire [31:0] n1587;
  wire [7:0] n1588;
  wire [31:0] n1589;
  wire [31:0] n1591;
  wire [3:0] n1592;
  wire [122:0] n1598;
  wire [127:0] n1600;
  wire [31:0] n1601;
  wire [31:0] n1603;
  wire [3:0] n1604;
  wire [3:0] n1606;
  wire [4:0] n1608;
  wire n1612;
  wire [123:0] n1613;
  wire [127:0] n1615;
  wire [31:0] n1616;
  wire [31:0] n1618;
  wire [3:0] n1619;
  wire [3:0] n1621;
  wire [3:0] n1623;
  wire [4:0] n1625;
  wire n1628;
  wire [124:0] n1629;
  wire [127:0] n1631;
  wire [31:0] n1632;
  wire [31:0] n1634;
  wire [3:0] n1635;
  wire [3:0] n1637;
  wire [2:0] n1639;
  wire [4:0] n1641;
  wire [1:0] n1643;
  reg [49:0] n1644;
  reg [127:0] n1645;
  wire [7:0] n1646;
  wire [49:0] n1647;
  wire n1650;
  wire [127:0] n1651;
  wire n1652;
  wire n1653;
  wire n1655;
  wire n1656;
  wire n1659;
  wire n1660;
  wire n1661;
  wire [4:0] n1662;
  wire [4:0] n1663;
  wire [4:0] n1664;
  wire [4:0] n1665;
  wire [4:0] n1666;
  wire [4:0] n1667;
  wire [4:0] n1668;
  wire [4:0] n1669;
  wire [4:0] n1670;
  wire [4:0] n1671;
  wire n1673;
  wire [4:0] n1674;
  reg [7:0] n1675;
  reg [3:0] n1676;
  reg [6:0] n1677;
  wire [4:0] n1678;
  reg [4:0] n1679;
  wire [4:0] n1680;
  reg [4:0] n1681;
  wire [4:0] n1682;
  reg [4:0] n1683;
  wire [4:0] n1684;
  reg [4:0] n1685;
  wire [4:0] n1686;
  reg [4:0] n1687;
  wire [4:0] n1688;
  reg [4:0] n1689;
  wire [4:0] n1690;
  reg [4:0] n1691;
  wire [4:0] n1692;
  reg [4:0] n1693;
  wire [4:0] n1694;
  reg [4:0] n1695;
  wire [4:0] n1696;
  reg [4:0] n1697;
  reg [3:0] n1698;
  reg [6:0] n1699;
  reg [49:0] n1700;
  reg n1702;
  reg n1704;
  reg n1706;
  reg n1707;
  reg n1709;
  reg n1711;
  reg [127:0] n1712;
  wire [6:0] n1719;
  wire [6:0] n1721;
  wire [31:0] n1724;
  wire [31:0] n1726;
  wire [7:0] n1727;
  wire [7:0] n1728;
  wire n1730;
  wire [127:0] n1731;
  wire [7:0] n1732;
  wire [3:0] n1733;
  wire [6:0] n1734;
  wire [49:0] n1735;
  wire [49:0] n1736;
  wire [3:0] n1737;
  wire [6:0] n1738;
  wire [49:0] n1739;
  wire n1741;
  wire n1742;
  wire n1743;
  wire n1744;
  wire n1745;
  wire n1746;
  wire n1747;
  wire [127:0] n1748;
  wire [7:0] n1749;
  wire [3:0] n1751;
  wire [6:0] n1753;
  wire [49:0] n1755;
  wire [3:0] n1756;
  wire [6:0] n1757;
  wire [49:0] n1759;
  wire n1761;
  wire n1763;
  wire n1764;
  wire n1765;
  wire n1766;
  wire n1768;
  wire n1770;
  wire [127:0] n1771;
  wire [2:0] n1807;
  reg [2:0] n1808;
  wire [3:0] n1809;
  reg [3:0] n1810;
  wire [4:0] n1811;
  reg [4:0] n1812;
  wire [7:0] n1813;
  reg [7:0] n1814;
  wire [8:0] n1815;
  reg [8:0] n1816;
  wire [3:0] n1817;
  reg [3:0] n1818;
  wire [6:0] n1819;
  reg [6:0] n1820;
  wire [49:0] n1821;
  reg [49:0] n1822;
  wire [3:0] n1823;
  reg [3:0] n1824;
  wire [6:0] n1825;
  reg [6:0] n1826;
  wire [49:0] n1827;
  reg [49:0] n1828;
  wire [142:0] n1829;
  reg [142:0] n1830;
  wire [129:0] n1831;
  reg [129:0] n1832;
  wire n1833;
  reg n1834;
  wire n1835;
  reg n1836;
  wire n1837;
  reg n1838;
  wire n1839;
  reg n1840;
  wire n1841;
  reg n1842;
  wire n1843;
  reg n1844;
  wire n1845;
  reg n1846;
  wire n1847;
  reg n1848;
  wire n1849;
  reg n1850;
  wire n1851;
  reg n1852;
  wire n1853;
  reg n1854;
  wire n1855;
  reg n1856;
  wire n1857;
  reg n1858;
  wire n1859;
  reg n1860;
  wire n1861;
  reg n1862;
  wire n1863;
  reg n1864;
  wire n1865;
  reg n1866;
  wire n1867;
  reg n1868;
  wire n1869;
  reg n1870;
  wire n1871;
  reg n1872;
  wire n1873;
  reg n1874;
  wire n1875;
  reg n1876;
  wire n1877;
  reg n1878;
  wire n1879;
  reg n1880;
  wire n1881;
  reg n1882;
  wire n1883;
  reg n1884;
  wire n1885;
  reg n1886;
  wire n1887;
  reg n1888;
  wire n1889;
  reg n1890;
  wire n1891;
  reg n1892;
  wire n1893;
  reg n1894;
  wire n1895;
  reg n1896;
  wire n1897;
  reg n1898;
  wire n1899;
  reg n1900;
  wire [1:0] n1901;
  reg [1:0] n1902;
  wire [3:0] n1903;
  wire [7:0] n1904;
  reg [7:0] n1905;
  wire [7:0] n1906;
  reg [7:0] n1907;
  wire [13:0] n1908;
  reg [13:0] n1909;
  wire [12:0] n1910;
  reg [12:0] n1911;
  wire [13:0] n1912;
  reg [13:0] n1913;
  wire [13:0] n1914;
  reg [13:0] n1915;
  wire [13:0] n1916;
  reg [13:0] n1917;
  wire [13:0] n1918;
  reg [13:0] n1919;
  wire [13:0] n1920;
  reg [13:0] n1921;
  wire [99:0] n1922;
  reg [99:0] n1923;
  wire [127:0] n1924;
  reg [127:0] n1925;
  wire [6:0] n1928; // mem_rd
  wire [6:0] n1931; // mem_rd
  wire [1:0] n1934; // mem_rd
  wire [7:0] n1937; // mem_rd
  wire [1:0] n1940; // mem_rd
  wire [8:0] n1942;
  wire [9:0] n1943; // mem_rd
  wire [1:0] n1946; // mem_rd
  wire [8:0] n1948;
  wire [9:0] n1949; // mem_rd
  wire [1:0] n1952; // mem_rd
  wire [2:0] n1955; // mem_rd
  wire [2:0] n1958; // mem_rd
  wire [2:0] n1961; // mem_rd
  wire [2:0] n1964; // mem_rd
  wire [2:0] n1967; // mem_rd
  wire [2:0] n1970; // mem_rd
  wire [159:0] n1972;
  wire [9:0] n1973;
  wire [79:0] n1975;
  wire [4:0] n1976;
  wire [159:0] n1978;
  wire [9:0] n1979;
  wire n1980;
  wire n1981;
  wire n1982;
  wire n1983;
  wire n1984;
  wire n1985;
  wire n1986;
  wire n1987;
  wire n1988;
  wire n1989;
  wire n1990;
  wire n1991;
  wire n1992;
  wire n1993;
  wire n1994;
  wire n1995;
  wire n1996;
  wire n1997;
  wire n1998;
  wire n1999;
  wire n2000;
  wire n2001;
  wire n2002;
  wire n2003;
  wire n2004;
  wire n2005;
  wire [9:0] n2006;
  wire [9:0] n2007;
  wire [9:0] n2008;
  wire [9:0] n2009;
  wire [9:0] n2010;
  wire [9:0] n2011;
  wire [9:0] n2012;
  wire [9:0] n2013;
  wire [9:0] n2014;
  wire [9:0] n2015;
  wire [9:0] n2016;
  wire [9:0] n2017;
  wire [9:0] n2018;
  wire [9:0] n2019;
  wire [9:0] n2020;
  wire [9:0] n2021;
  wire [9:0] n2022;
  wire [9:0] n2023;
  wire [9:0] n2024;
  wire [9:0] n2025;
  wire [99:0] n2026;
  wire n2027;
  wire n2028;
  wire n2029;
  wire n2030;
  wire n2031;
  wire n2032;
  wire n2033;
  wire n2034;
  wire n2035;
  wire n2036;
  wire n2037;
  wire n2038;
  wire n2039;
  wire n2040;
  wire n2041;
  wire n2042;
  wire n2043;
  wire n2044;
  wire n2045;
  wire n2046;
  wire n2047;
  wire n2048;
  wire n2049;
  wire n2050;
  wire n2051;
  wire n2052;
  wire [9:0] n2053;
  wire [9:0] n2054;
  wire [9:0] n2055;
  wire [9:0] n2056;
  wire [9:0] n2057;
  wire [9:0] n2058;
  wire [9:0] n2059;
  wire [9:0] n2060;
  wire [9:0] n2061;
  wire [9:0] n2062;
  wire [9:0] n2063;
  wire [9:0] n2064;
  wire [9:0] n2065;
  wire [9:0] n2066;
  wire [9:0] n2067;
  wire [9:0] n2068;
  wire [9:0] n2069;
  wire [9:0] n2070;
  wire [9:0] n2071;
  wire [9:0] n2072;
  wire [99:0] n2073;
  wire [159:0] n2075;
  wire [9:0] n2076;
  wire [79:0] n2078;
  wire [4:0] n2079;
  wire [159:0] n2081;
  wire [9:0] n2082;
  wire n2083;
  wire n2084;
  wire n2085;
  wire n2086;
  wire n2087;
  wire n2088;
  wire n2089;
  wire n2090;
  wire n2091;
  wire n2092;
  wire n2093;
  wire n2094;
  wire n2095;
  wire n2096;
  wire n2097;
  wire n2098;
  wire n2099;
  wire n2100;
  wire n2101;
  wire n2102;
  wire n2103;
  wire n2104;
  wire n2105;
  wire n2106;
  wire n2107;
  wire n2108;
  wire [9:0] n2109;
  wire [9:0] n2110;
  wire [9:0] n2111;
  wire [9:0] n2112;
  wire [9:0] n2113;
  wire [9:0] n2114;
  wire [9:0] n2115;
  wire [9:0] n2116;
  wire [9:0] n2117;
  wire [9:0] n2118;
  wire [9:0] n2119;
  wire [9:0] n2120;
  wire [9:0] n2121;
  wire [9:0] n2122;
  wire [9:0] n2123;
  wire [9:0] n2124;
  wire [9:0] n2125;
  wire [9:0] n2126;
  wire [9:0] n2127;
  wire [9:0] n2128;
  wire [99:0] n2129;
  wire n2130;
  wire n2131;
  wire n2132;
  wire n2133;
  wire n2134;
  wire n2135;
  wire n2136;
  wire n2137;
  wire n2138;
  wire n2139;
  wire n2140;
  wire n2141;
  wire n2142;
  wire n2143;
  wire n2144;
  wire n2145;
  wire n2146;
  wire n2147;
  wire n2148;
  wire n2149;
  wire n2150;
  wire n2151;
  wire n2152;
  wire n2153;
  wire n2154;
  wire n2155;
  wire [4:0] n2156;
  wire [4:0] n2157;
  wire [4:0] n2158;
  wire [4:0] n2159;
  wire [4:0] n2160;
  wire [4:0] n2161;
  wire [4:0] n2162;
  wire [4:0] n2163;
  wire [4:0] n2164;
  wire [4:0] n2165;
  wire [4:0] n2166;
  wire [4:0] n2167;
  wire [4:0] n2168;
  wire [4:0] n2169;
  wire [4:0] n2170;
  wire [4:0] n2171;
  wire [4:0] n2172;
  wire [4:0] n2173;
  wire [4:0] n2174;
  wire [4:0] n2175;
  wire [49:0] n2176;
  wire n2177;
  wire n2178;
  wire n2179;
  wire n2180;
  wire n2181;
  wire n2182;
  wire n2183;
  wire n2184;
  wire n2185;
  wire n2186;
  wire n2187;
  wire n2188;
  wire n2189;
  wire n2190;
  wire n2191;
  wire n2192;
  wire n2193;
  wire n2194;
  wire n2195;
  wire n2196;
  wire n2197;
  wire n2198;
  wire n2199;
  wire n2200;
  wire n2201;
  wire n2202;
  wire [4:0] n2203;
  wire [4:0] n2204;
  wire [4:0] n2205;
  wire [4:0] n2206;
  wire [4:0] n2207;
  wire [4:0] n2208;
  wire [4:0] n2209;
  wire [4:0] n2210;
  wire [4:0] n2211;
  wire [4:0] n2212;
  wire [4:0] n2213;
  wire [4:0] n2214;
  wire [4:0] n2215;
  wire [4:0] n2216;
  wire [4:0] n2217;
  wire [4:0] n2218;
  wire [4:0] n2219;
  wire [4:0] n2220;
  wire [4:0] n2221;
  wire [4:0] n2222;
  wire [49:0] n2223;
  wire n2224;
  wire n2225;
  wire n2226;
  wire n2227;
  wire n2228;
  wire n2229;
  wire n2230;
  wire n2231;
  wire n2232;
  wire n2233;
  wire n2234;
  wire n2235;
  wire n2236;
  wire n2237;
  wire n2238;
  wire n2239;
  wire n2240;
  wire n2241;
  wire n2242;
  wire n2243;
  wire n2244;
  wire n2245;
  wire n2246;
  wire n2247;
  wire n2248;
  wire n2249;
  wire [4:0] n2250;
  wire [4:0] n2251;
  wire [4:0] n2252;
  wire [4:0] n2253;
  wire [4:0] n2254;
  wire [4:0] n2255;
  wire [4:0] n2256;
  wire [4:0] n2257;
  wire [4:0] n2258;
  wire [4:0] n2259;
  wire [4:0] n2260;
  wire [4:0] n2261;
  wire [4:0] n2262;
  wire [4:0] n2263;
  wire [4:0] n2264;
  wire [4:0] n2265;
  wire [4:0] n2266;
  wire [4:0] n2267;
  wire [4:0] n2268;
  wire [4:0] n2269;
  wire [49:0] n2270;
  wire n2271;
  wire n2272;
  wire n2273;
  wire n2274;
  wire n2275;
  wire n2276;
  wire n2277;
  wire n2278;
  wire n2279;
  wire n2280;
  wire n2281;
  wire n2282;
  wire n2283;
  wire n2284;
  wire n2285;
  wire n2286;
  wire n2287;
  wire n2288;
  wire n2289;
  wire n2290;
  wire n2291;
  wire n2292;
  wire n2293;
  wire n2294;
  wire n2295;
  wire n2296;
  wire [4:0] n2297;
  wire [4:0] n2298;
  wire [4:0] n2299;
  wire [4:0] n2300;
  wire [4:0] n2301;
  wire [4:0] n2302;
  wire [4:0] n2303;
  wire [4:0] n2304;
  wire [4:0] n2305;
  wire [4:0] n2306;
  wire [4:0] n2307;
  wire [4:0] n2308;
  wire [4:0] n2309;
  wire [4:0] n2310;
  wire [4:0] n2311;
  wire [4:0] n2312;
  wire [4:0] n2313;
  wire [4:0] n2314;
  wire [4:0] n2315;
  wire [4:0] n2316;
  wire [49:0] n2317;
  wire n2318;
  wire n2319;
  wire n2320;
  wire n2321;
  wire n2322;
  wire n2323;
  wire n2324;
  wire n2325;
  wire n2326;
  wire n2327;
  wire n2328;
  wire n2329;
  wire n2330;
  wire n2331;
  wire n2332;
  wire n2333;
  wire n2334;
  wire n2335;
  wire n2336;
  wire n2337;
  wire n2338;
  wire n2339;
  wire n2340;
  wire n2341;
  wire n2342;
  wire n2343;
  wire [4:0] n2344;
  wire [4:0] n2345;
  wire [4:0] n2346;
  wire [4:0] n2347;
  wire [4:0] n2348;
  wire [4:0] n2349;
  wire [4:0] n2350;
  wire [4:0] n2351;
  wire [4:0] n2352;
  wire [4:0] n2353;
  wire [4:0] n2354;
  wire [4:0] n2355;
  wire [4:0] n2356;
  wire [4:0] n2357;
  wire [4:0] n2358;
  wire [4:0] n2359;
  wire [4:0] n2360;
  wire [4:0] n2361;
  wire [4:0] n2362;
  wire [4:0] n2363;
  wire [49:0] n2364;
  wire n2365;
  wire n2366;
  wire n2367;
  wire n2368;
  wire n2369;
  wire n2370;
  wire n2371;
  wire n2372;
  wire n2373;
  wire n2374;
  wire n2375;
  wire n2376;
  wire n2377;
  wire n2378;
  wire n2379;
  wire n2380;
  wire n2381;
  wire n2382;
  wire n2383;
  wire n2384;
  wire n2385;
  wire n2386;
  wire n2387;
  wire n2388;
  wire n2389;
  wire n2390;
  wire [4:0] n2391;
  wire [4:0] n2392;
  wire [4:0] n2393;
  wire [4:0] n2394;
  wire [4:0] n2395;
  wire [4:0] n2396;
  wire [4:0] n2397;
  wire [4:0] n2398;
  wire [4:0] n2399;
  wire [4:0] n2400;
  wire [4:0] n2401;
  wire [4:0] n2402;
  wire [4:0] n2403;
  wire [4:0] n2404;
  wire [4:0] n2405;
  wire [4:0] n2406;
  wire [4:0] n2407;
  wire [4:0] n2408;
  wire [4:0] n2409;
  wire [4:0] n2410;
  wire [49:0] n2411;
  wire n2412;
  wire n2413;
  wire n2414;
  wire n2415;
  wire n2416;
  wire n2417;
  wire n2418;
  wire n2419;
  wire n2420;
  wire n2421;
  wire n2422;
  wire n2423;
  wire n2424;
  wire n2425;
  wire n2426;
  wire n2427;
  wire n2428;
  wire n2429;
  wire n2430;
  wire n2431;
  wire n2432;
  wire n2433;
  wire n2434;
  wire n2435;
  wire n2436;
  wire n2437;
  wire n2438;
  wire n2439;
  wire n2440;
  wire n2441;
  wire n2442;
  wire n2443;
  wire n2444;
  wire n2445;
  wire n2446;
  wire n2447;
  wire n2448;
  wire n2449;
  wire n2450;
  wire n2451;
  wire n2452;
  wire n2453;
  wire n2454;
  wire n2455;
  wire n2456;
  wire n2457;
  wire n2458;
  wire n2459;
  wire n2460;
  wire n2461;
  wire n2462;
  wire n2463;
  wire n2464;
  wire n2465;
  wire n2466;
  wire n2467;
  wire n2468;
  wire n2469;
  wire n2470;
  wire n2471;
  wire n2472;
  wire n2473;
  wire n2474;
  wire n2475;
  wire n2476;
  wire n2477;
  wire n2478;
  wire n2479;
  wire n2480;
  wire n2481;
  wire n2482;
  wire n2483;
  wire n2484;
  wire n2485;
  wire n2486;
  wire n2487;
  wire n2488;
  wire n2489;
  wire n2490;
  wire n2491;
  wire n2492;
  wire n2493;
  wire n2494;
  wire n2495;
  wire n2496;
  wire n2497;
  wire n2498;
  wire n2499;
  wire n2500;
  wire n2501;
  wire n2502;
  wire n2503;
  wire n2504;
  wire n2505;
  wire n2506;
  wire n2507;
  wire n2508;
  wire n2509;
  wire n2510;
  wire n2511;
  wire n2512;
  wire n2513;
  wire n2514;
  wire n2515;
  wire n2516;
  wire n2517;
  wire n2518;
  wire n2519;
  wire n2520;
  wire n2521;
  wire n2522;
  wire n2523;
  wire n2524;
  wire n2525;
  wire n2526;
  wire n2527;
  wire n2528;
  wire n2529;
  wire n2530;
  wire n2531;
  wire n2532;
  wire n2533;
  wire n2534;
  wire n2535;
  wire n2536;
  wire n2537;
  wire n2538;
  wire n2539;
  wire n2540;
  wire n2541;
  wire n2542;
  wire n2543;
  wire n2544;
  wire n2545;
  wire n2546;
  wire n2547;
  wire n2548;
  wire n2549;
  wire n2550;
  wire n2551;
  wire n2552;
  wire n2553;
  wire n2554;
  wire n2555;
  wire n2556;
  wire n2557;
  wire n2558;
  wire n2559;
  wire n2560;
  wire n2561;
  wire n2562;
  wire n2563;
  wire n2564;
  wire n2565;
  wire n2566;
  wire n2567;
  wire n2568;
  wire n2569;
  wire n2570;
  wire n2571;
  wire n2572;
  wire n2573;
  wire n2574;
  wire n2575;
  wire n2576;
  wire n2577;
  wire n2578;
  wire n2579;
  wire n2580;
  wire n2581;
  wire n2582;
  wire n2583;
  wire n2584;
  wire n2585;
  wire n2586;
  wire n2587;
  wire n2588;
  wire n2589;
  wire n2590;
  wire n2591;
  wire n2592;
  wire n2593;
  wire n2594;
  wire n2595;
  wire n2596;
  wire n2597;
  wire n2598;
  wire n2599;
  wire n2600;
  wire n2601;
  wire n2602;
  wire n2603;
  wire n2604;
  wire n2605;
  wire n2606;
  wire n2607;
  wire n2608;
  wire n2609;
  wire n2610;
  wire n2611;
  wire n2612;
  wire n2613;
  wire n2614;
  wire n2615;
  wire n2616;
  wire n2617;
  wire n2618;
  wire n2619;
  wire n2620;
  wire n2621;
  wire n2622;
  wire n2623;
  wire n2624;
  wire n2625;
  wire n2626;
  wire n2627;
  wire n2628;
  wire n2629;
  wire n2630;
  wire n2631;
  wire n2632;
  wire n2633;
  wire n2634;
  wire n2635;
  wire n2636;
  wire n2637;
  wire n2638;
  wire n2639;
  wire n2640;
  wire n2641;
  wire n2642;
  wire n2643;
  wire n2644;
  wire n2645;
  wire n2646;
  wire n2647;
  wire n2648;
  wire n2649;
  wire n2650;
  wire n2651;
  wire n2652;
  wire n2653;
  wire n2654;
  wire n2655;
  wire n2656;
  wire n2657;
  wire n2658;
  wire n2659;
  wire n2660;
  wire n2661;
  wire n2662;
  wire n2663;
  wire n2664;
  wire n2665;
  wire n2666;
  wire [7:0] n2667;
  wire [7:0] n2668;
  wire n2669;
  wire n2670;
  wire [6:0] n2671;
  wire [7:0] n2672;
  wire [7:0] n2673;
  wire n2674;
  wire n2675;
  wire [6:0] n2676;
  wire [7:0] n2677;
  wire [7:0] n2678;
  wire n2679;
  wire n2680;
  wire [6:0] n2681;
  wire [7:0] n2682;
  wire [7:0] n2683;
  wire n2684;
  wire n2685;
  wire [6:0] n2686;
  wire [7:0] n2687;
  wire [7:0] n2688;
  wire n2689;
  wire n2690;
  wire [6:0] n2691;
  wire [7:0] n2692;
  wire [7:0] n2693;
  wire n2694;
  wire n2695;
  wire [6:0] n2696;
  wire [7:0] n2697;
  wire [7:0] n2698;
  wire n2699;
  wire n2700;
  wire [6:0] n2701;
  wire [7:0] n2702;
  wire [7:0] n2703;
  wire n2704;
  wire n2705;
  wire [6:0] n2706;
  wire [7:0] n2707;
  wire [7:0] n2708;
  wire n2709;
  wire n2710;
  wire [6:0] n2711;
  wire [7:0] n2712;
  wire [7:0] n2713;
  wire n2714;
  wire n2715;
  wire [6:0] n2716;
  wire [7:0] n2717;
  wire [7:0] n2718;
  wire n2719;
  wire n2720;
  wire [6:0] n2721;
  wire [7:0] n2722;
  wire [7:0] n2723;
  wire n2724;
  wire n2725;
  wire [6:0] n2726;
  wire [7:0] n2727;
  wire [7:0] n2728;
  wire n2729;
  wire n2730;
  wire [6:0] n2731;
  wire [7:0] n2732;
  wire [7:0] n2733;
  wire n2734;
  wire n2735;
  wire [6:0] n2736;
  wire [7:0] n2737;
  wire [7:0] n2738;
  wire n2739;
  wire n2740;
  wire [6:0] n2741;
  wire [7:0] n2742;
  wire [7:0] n2743;
  wire n2744;
  wire n2745;
  wire [6:0] n2746;
  wire [7:0] n2747;
  wire [7:0] n2748;
  wire n2749;
  wire n2750;
  wire [6:0] n2751;
  wire [7:0] n2752;
  wire [7:0] n2753;
  wire n2754;
  wire n2755;
  wire [6:0] n2756;
  wire [7:0] n2757;
  wire [7:0] n2758;
  wire n2759;
  wire n2760;
  wire [6:0] n2761;
  wire [7:0] n2762;
  wire [7:0] n2763;
  wire n2764;
  wire n2765;
  wire [6:0] n2766;
  wire [7:0] n2767;
  wire [7:0] n2768;
  wire n2769;
  wire n2770;
  wire [6:0] n2771;
  wire [7:0] n2772;
  wire [7:0] n2773;
  wire n2774;
  wire n2775;
  wire [6:0] n2776;
  wire [7:0] n2777;
  wire [7:0] n2778;
  wire n2779;
  wire n2780;
  wire [6:0] n2781;
  wire [7:0] n2782;
  wire [7:0] n2783;
  wire n2784;
  wire n2785;
  wire [6:0] n2786;
  wire [7:0] n2787;
  wire [7:0] n2788;
  wire n2789;
  wire n2790;
  wire [6:0] n2791;
  wire [7:0] n2792;
  wire [7:0] n2793;
  wire n2794;
  wire n2795;
  wire [6:0] n2796;
  wire [7:0] n2797;
  wire [7:0] n2798;
  wire n2799;
  wire n2800;
  wire [6:0] n2801;
  wire [7:0] n2802;
  wire [7:0] n2803;
  wire n2804;
  wire n2805;
  wire [6:0] n2806;
  wire [7:0] n2807;
  wire [7:0] n2808;
  wire n2809;
  wire n2810;
  wire [6:0] n2811;
  wire [7:0] n2812;
  wire [7:0] n2813;
  wire n2814;
  wire n2815;
  wire [6:0] n2816;
  wire [7:0] n2817;
  wire [7:0] n2818;
  wire n2819;
  wire n2820;
  wire [6:0] n2821;
  wire [7:0] n2822;
  wire [7:0] n2823;
  wire n2824;
  wire n2825;
  wire [6:0] n2826;
  wire [7:0] n2827;
  wire [7:0] n2828;
  wire n2829;
  wire n2830;
  wire [6:0] n2831;
  wire [7:0] n2832;
  wire [7:0] n2833;
  wire n2834;
  wire n2835;
  wire [6:0] n2836;
  wire [7:0] n2837;
  wire [7:0] n2838;
  wire n2839;
  wire n2840;
  wire [6:0] n2841;
  wire [7:0] n2842;
  wire [7:0] n2843;
  wire n2844;
  wire n2845;
  wire [6:0] n2846;
  wire [7:0] n2847;
  wire [7:0] n2848;
  wire n2849;
  wire n2850;
  wire [6:0] n2851;
  wire [7:0] n2852;
  wire [7:0] n2853;
  wire n2854;
  wire n2855;
  wire [6:0] n2856;
  wire [7:0] n2857;
  wire [7:0] n2858;
  wire n2859;
  wire n2860;
  wire [6:0] n2861;
  wire [7:0] n2862;
  wire [7:0] n2863;
  wire n2864;
  wire n2865;
  wire [6:0] n2866;
  wire [7:0] n2867;
  wire [7:0] n2868;
  wire n2869;
  wire n2870;
  wire [6:0] n2871;
  wire [7:0] n2872;
  wire [7:0] n2873;
  wire n2874;
  wire n2875;
  wire [6:0] n2876;
  wire [7:0] n2877;
  wire [7:0] n2878;
  wire n2879;
  wire n2880;
  wire [6:0] n2881;
  wire [7:0] n2882;
  wire [7:0] n2883;
  wire n2884;
  wire n2885;
  wire [6:0] n2886;
  wire [7:0] n2887;
  wire [7:0] n2888;
  wire n2889;
  wire n2890;
  wire [6:0] n2891;
  wire [7:0] n2892;
  wire [7:0] n2893;
  wire n2894;
  wire n2895;
  wire [6:0] n2896;
  wire [7:0] n2897;
  wire [7:0] n2898;
  wire n2899;
  wire n2900;
  wire [6:0] n2901;
  wire [7:0] n2902;
  wire [7:0] n2903;
  wire n2904;
  wire n2905;
  wire [6:0] n2906;
  wire [7:0] n2907;
  wire [7:0] n2908;
  wire n2909;
  wire n2910;
  wire [6:0] n2911;
  wire [7:0] n2912;
  wire [7:0] n2913;
  wire n2914;
  wire n2915;
  wire [6:0] n2916;
  wire [7:0] n2917;
  wire [7:0] n2918;
  wire n2919;
  wire n2920;
  wire [6:0] n2921;
  wire [7:0] n2922;
  wire [7:0] n2923;
  wire n2924;
  wire n2925;
  wire [6:0] n2926;
  wire [7:0] n2927;
  wire [7:0] n2928;
  wire n2929;
  wire n2930;
  wire [6:0] n2931;
  wire [7:0] n2932;
  wire [7:0] n2933;
  wire n2934;
  wire n2935;
  wire [6:0] n2936;
  wire [7:0] n2937;
  wire [7:0] n2938;
  wire n2939;
  wire n2940;
  wire [6:0] n2941;
  wire [7:0] n2942;
  wire [7:0] n2943;
  wire n2944;
  wire n2945;
  wire [6:0] n2946;
  wire [7:0] n2947;
  wire [7:0] n2948;
  wire n2949;
  wire n2950;
  wire [6:0] n2951;
  wire [7:0] n2952;
  wire [7:0] n2953;
  wire n2954;
  wire n2955;
  wire [6:0] n2956;
  wire [7:0] n2957;
  wire [7:0] n2958;
  wire n2959;
  wire n2960;
  wire [6:0] n2961;
  wire [7:0] n2962;
  wire [7:0] n2963;
  wire n2964;
  wire n2965;
  wire [6:0] n2966;
  wire [7:0] n2967;
  wire [7:0] n2968;
  wire n2969;
  wire n2970;
  wire [6:0] n2971;
  wire [7:0] n2972;
  wire [7:0] n2973;
  wire n2974;
  wire n2975;
  wire [6:0] n2976;
  wire [7:0] n2977;
  wire [7:0] n2978;
  wire n2979;
  wire n2980;
  wire [6:0] n2981;
  wire [7:0] n2982;
  wire [7:0] n2983;
  wire n2984;
  wire n2985;
  wire [6:0] n2986;
  wire [7:0] n2987;
  wire [7:0] n2988;
  wire n2989;
  wire n2990;
  wire [6:0] n2991;
  wire [7:0] n2992;
  wire [7:0] n2993;
  wire n2994;
  wire n2995;
  wire [6:0] n2996;
  wire [7:0] n2997;
  wire [7:0] n2998;
  wire n2999;
  wire n3000;
  wire [6:0] n3001;
  wire [7:0] n3002;
  wire [7:0] n3003;
  wire n3004;
  wire n3005;
  wire [6:0] n3006;
  wire [7:0] n3007;
  wire [7:0] n3008;
  wire n3009;
  wire n3010;
  wire [6:0] n3011;
  wire [7:0] n3012;
  wire [7:0] n3013;
  wire n3014;
  wire n3015;
  wire [6:0] n3016;
  wire [7:0] n3017;
  wire [7:0] n3018;
  wire n3019;
  wire n3020;
  wire [6:0] n3021;
  wire [7:0] n3022;
  wire [7:0] n3023;
  wire n3024;
  wire n3025;
  wire [6:0] n3026;
  wire [7:0] n3027;
  wire [7:0] n3028;
  wire n3029;
  wire n3030;
  wire [6:0] n3031;
  wire [7:0] n3032;
  wire [7:0] n3033;
  wire n3034;
  wire n3035;
  wire [6:0] n3036;
  wire [7:0] n3037;
  wire [7:0] n3038;
  wire n3039;
  wire n3040;
  wire [6:0] n3041;
  wire [7:0] n3042;
  wire [7:0] n3043;
  wire n3044;
  wire n3045;
  wire [6:0] n3046;
  wire [7:0] n3047;
  wire [7:0] n3048;
  wire n3049;
  wire n3050;
  wire [6:0] n3051;
  wire [7:0] n3052;
  wire [7:0] n3053;
  wire n3054;
  wire n3055;
  wire [6:0] n3056;
  wire [7:0] n3057;
  wire [7:0] n3058;
  wire n3059;
  wire n3060;
  wire [6:0] n3061;
  wire [7:0] n3062;
  wire [7:0] n3063;
  wire n3064;
  wire n3065;
  wire [6:0] n3066;
  wire [7:0] n3067;
  wire [7:0] n3068;
  wire n3069;
  wire n3070;
  wire [6:0] n3071;
  wire [7:0] n3072;
  wire [7:0] n3073;
  wire n3074;
  wire n3075;
  wire [6:0] n3076;
  wire [7:0] n3077;
  wire [7:0] n3078;
  wire n3079;
  wire n3080;
  wire [6:0] n3081;
  wire [7:0] n3082;
  wire [7:0] n3083;
  wire n3084;
  wire n3085;
  wire [6:0] n3086;
  wire [7:0] n3087;
  wire [7:0] n3088;
  wire n3089;
  wire n3090;
  wire [6:0] n3091;
  wire [7:0] n3092;
  wire [7:0] n3093;
  wire n3094;
  wire n3095;
  wire [6:0] n3096;
  wire [7:0] n3097;
  wire [7:0] n3098;
  wire n3099;
  wire n3100;
  wire [6:0] n3101;
  wire [7:0] n3102;
  wire [7:0] n3103;
  wire n3104;
  wire n3105;
  wire [6:0] n3106;
  wire [7:0] n3107;
  wire [7:0] n3108;
  wire n3109;
  wire n3110;
  wire [6:0] n3111;
  wire [7:0] n3112;
  wire [7:0] n3113;
  wire n3114;
  wire n3115;
  wire [6:0] n3116;
  wire [7:0] n3117;
  wire [7:0] n3118;
  wire n3119;
  wire n3120;
  wire [6:0] n3121;
  wire [7:0] n3122;
  wire [7:0] n3123;
  wire n3124;
  wire n3125;
  wire [6:0] n3126;
  wire [7:0] n3127;
  wire [7:0] n3128;
  wire n3129;
  wire n3130;
  wire [6:0] n3131;
  wire [7:0] n3132;
  wire [7:0] n3133;
  wire n3134;
  wire n3135;
  wire [6:0] n3136;
  wire [7:0] n3137;
  wire [7:0] n3138;
  wire n3139;
  wire n3140;
  wire [6:0] n3141;
  wire [7:0] n3142;
  wire [7:0] n3143;
  wire n3144;
  wire n3145;
  wire [6:0] n3146;
  wire [7:0] n3147;
  wire [7:0] n3148;
  wire n3149;
  wire n3150;
  wire [6:0] n3151;
  wire [7:0] n3152;
  wire [7:0] n3153;
  wire n3154;
  wire n3155;
  wire [6:0] n3156;
  wire [7:0] n3157;
  wire [7:0] n3158;
  wire n3159;
  wire n3160;
  wire [6:0] n3161;
  wire [7:0] n3162;
  wire [7:0] n3163;
  wire n3164;
  wire n3165;
  wire [6:0] n3166;
  wire [7:0] n3167;
  wire [7:0] n3168;
  wire n3169;
  wire n3170;
  wire [6:0] n3171;
  wire [7:0] n3172;
  wire [7:0] n3173;
  wire n3174;
  wire n3175;
  wire [6:0] n3176;
  wire [7:0] n3177;
  wire [7:0] n3178;
  wire n3179;
  wire n3180;
  wire [6:0] n3181;
  wire [7:0] n3182;
  wire [7:0] n3183;
  wire n3184;
  wire n3185;
  wire [6:0] n3186;
  wire [7:0] n3187;
  wire [7:0] n3188;
  wire n3189;
  wire n3190;
  wire [6:0] n3191;
  wire [7:0] n3192;
  wire [7:0] n3193;
  wire n3194;
  wire n3195;
  wire [6:0] n3196;
  wire [7:0] n3197;
  wire [7:0] n3198;
  wire n3199;
  wire n3200;
  wire [6:0] n3201;
  wire [7:0] n3202;
  wire [7:0] n3203;
  wire n3204;
  wire n3205;
  wire [6:0] n3206;
  wire [7:0] n3207;
  wire [7:0] n3208;
  wire n3209;
  wire n3210;
  wire [6:0] n3211;
  wire [7:0] n3212;
  wire [7:0] n3213;
  wire n3214;
  wire n3215;
  wire [6:0] n3216;
  wire [7:0] n3217;
  wire [7:0] n3218;
  wire n3219;
  wire n3220;
  wire [6:0] n3221;
  wire [7:0] n3222;
  wire [7:0] n3223;
  wire n3224;
  wire n3225;
  wire [6:0] n3226;
  wire [7:0] n3227;
  wire [7:0] n3228;
  wire n3229;
  wire n3230;
  wire [6:0] n3231;
  wire [7:0] n3232;
  wire [7:0] n3233;
  wire n3234;
  wire n3235;
  wire [6:0] n3236;
  wire [7:0] n3237;
  wire [7:0] n3238;
  wire n3239;
  wire n3240;
  wire [6:0] n3241;
  wire [7:0] n3242;
  wire [7:0] n3243;
  wire n3244;
  wire n3245;
  wire [6:0] n3246;
  wire [7:0] n3247;
  wire [7:0] n3248;
  wire n3249;
  wire n3250;
  wire [6:0] n3251;
  wire [7:0] n3252;
  wire [7:0] n3253;
  wire n3254;
  wire n3255;
  wire [6:0] n3256;
  wire [7:0] n3257;
  wire [7:0] n3258;
  wire n3259;
  wire n3260;
  wire [6:0] n3261;
  wire [7:0] n3262;
  wire [7:0] n3263;
  wire n3264;
  wire n3265;
  wire [6:0] n3266;
  wire [7:0] n3267;
  wire [7:0] n3268;
  wire [127:0] n3269;
  assign O_DBUS = m_dbo; //(module output)
  assign O_RDYn = n85; //(module output)
  assign O_INTn = n86; //(module output)
  assign O_M0 = n88; //(module output)
  assign O_M1 = n89; //(module output)
  assign O_ADD8 = n90; //(module output)
  assign O_ADD4 = n91; //(module output)
  assign O_ADD2 = n92; //(module output)
  assign O_ADD1 = n93; //(module output)
  assign O_ROMCLK = n94; //(module output)
  assign O_T11 = m_t11; //(module output)
  assign O_IO = n95; //(module output)
  assign O_PRMOUT = n96; //(module output)
  assign O_SPKR = this_sample; //(module output)
  /* ../rtl/TMS5220.vhd:146:16  */
  always @*
    m_ic = n1808; // (isignal)
  initial
    m_ic = 3'b000;
  /* ../rtl/TMS5220.vhd:147:16  */
  always @*
    m_pc = n1810; // (isignal)
  initial
    m_pc = 4'b0000;
  /* ../rtl/TMS5220.vhd:148:16  */
  always @*
    m_t = n1812; // (isignal)
  initial
    m_t = 5'b00001;
  /* ../rtl/TMS5220.vhd:149:16  */
  always @*
    m_fifo_ptr = n1814; // (isignal)
  initial
    m_fifo_ptr = 8'b00000000;
  /* ../rtl/TMS5220.vhd:150:16  */
  always @*
    m_pitch_count = n1816; // (isignal)
  initial
    m_pitch_count = 9'b000000000;
  /* ../rtl/TMS5220.vhd:153:16  */
  always @*
    m_new_frame_energy_idx = n1818; // (isignal)
  initial
    m_new_frame_energy_idx = 4'b0000;
  /* ../rtl/TMS5220.vhd:154:16  */
  always @*
    m_new_frame_pitch_idx = n1820; // (isignal)
  initial
    m_new_frame_pitch_idx = 7'b0000000;
  /* ../rtl/TMS5220.vhd:155:16  */
  always @*
    m_new_frame_k_idx = n1822; // (isignal)
  initial
    m_new_frame_k_idx = 50'b00000000000000000000011110111101111001110011100111;
  /* ../rtl/TMS5220.vhd:157:16  */
  always @*
    tmp_new_frame_energy_idx = n1824; // (isignal)
  initial
    tmp_new_frame_energy_idx = 4'b0000;
  /* ../rtl/TMS5220.vhd:158:16  */
  always @*
    tmp_new_frame_pitch_idx = n1826; // (isignal)
  initial
    tmp_new_frame_pitch_idx = 7'b0000000;
  /* ../rtl/TMS5220.vhd:159:16  */
  always @*
    tmp_new_frame_k_idx = n1828; // (isignal)
  initial
    tmp_new_frame_k_idx = 50'b00000000000000000000011110111101111001110011100111;
  /* ../rtl/TMS5220.vhd:161:16  */
  always @*
    m_u = n1830; // (isignal)
  initial
    m_u = 143'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:162:16  */
  always @*
    m_x = n1832; // (isignal)
  initial
    m_x = 130'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:165:17  */
  always @*
    m_cyca = n1834; // (isignal)
  initial
    m_cyca = 1'b1;
  /* ../rtl/TMS5220.vhd:166:17  */
  always @*
    m_rst = n214; // (isignal)
  initial
    m_rst = 1'b1;
  /* ../rtl/TMS5220.vhd:169:17  */
  always @*
    m_clk = I_OSC; // (isignal)
  initial
    m_clk = 1'b0;
  /* ../rtl/TMS5220.vhd:170:17  */
  always @*
    m_ddis = n1836; // (isignal)
  initial
    m_ddis = 1'b0;
  /* ../rtl/TMS5220.vhd:171:17  */
  always @*
    m_ena = I_ENA; // (isignal)
  initial
    m_ena = 1'b0;
  /* ../rtl/TMS5220.vhd:172:17  */
  always @*
    m_olde = n1838; // (isignal)
  initial
    m_olde = 1'b0;
  /* ../rtl/TMS5220.vhd:173:17  */
  always @*
    m_oldp = n1840; // (isignal)
  initial
    m_oldp = 1'b0;
  /* ../rtl/TMS5220.vhd:174:17  */
  always @*
    m_rdb_clr = n1842; // (isignal)
  initial
    m_rdb_clr = 1'b0;
  /* ../rtl/TMS5220.vhd:175:17  */
  always @*
    m_rdb_cmd = n1844; // (isignal)
  initial
    m_rdb_cmd = 1'b0;
  /* ../rtl/TMS5220.vhd:176:17  */
  always @*
    m_rdb_flag = n1846; // (isignal)
  initial
    m_rdb_flag = 1'b0;
  /* ../rtl/TMS5220.vhd:177:17  */
  always @*
    m_rst_cmd = n1848; // (isignal)
  initial
    m_rst_cmd = 1'b0;
  /* ../rtl/TMS5220.vhd:178:17  */
  always @*
    m_sxt_cmd = n1850; // (isignal)
  initial
    m_sxt_cmd = 1'b0;
  /* ../rtl/TMS5220.vhd:179:17  */
  always @*
    m_rsn = I_RSn; // (isignal)
  initial
    m_rsn = 1'b0;
  /* ../rtl/TMS5220.vhd:180:17  */
  always @*
    m_rsn_last = n1852; // (isignal)
  initial
    m_rsn_last = 1'b0;
  /* ../rtl/TMS5220.vhd:181:17  */
  always @*
    m_spen = n1854; // (isignal)
  initial
    m_spen = 1'b0;
  /* ../rtl/TMS5220.vhd:182:17  */
  always @*
    m_t11 = n1856; // (isignal)
  initial
    m_t11 = 1'b0;
  /* ../rtl/TMS5220.vhd:183:17  */
  always @*
    m_talk = n1858; // (isignal)
  initial
    m_talk = 1'b0;
  /* ../rtl/TMS5220.vhd:184:17  */
  always @*
    m_talk_last = n1860; // (isignal)
  initial
    m_talk_last = 1'b0;
  /* ../rtl/TMS5220.vhd:185:17  */
  always @*
    m_talkd = n1862; // (isignal)
  initial
    m_talkd = 1'b0;
  /* ../rtl/TMS5220.vhd:186:17  */
  always @*
    m_talkd_last = n1864; // (isignal)
  initial
    m_talkd_last = 1'b0;
  /* ../rtl/TMS5220.vhd:187:17  */
  always @*
    m_uf = n1866; // (isignal)
  initial
    m_uf = 1'b0;
  /* ../rtl/TMS5220.vhd:188:17  */
  always @*
    m_wsn = I_WSn; // (isignal)
  initial
    m_wsn = 1'b0;
  /* ../rtl/TMS5220.vhd:189:17  */
  always @*
    m_wsn_last = n1868; // (isignal)
  initial
    m_wsn_last = 1'b0;
  /* ../rtl/TMS5220.vhd:190:17  */
  always @*
    m_wr_pending = n1870; // (isignal)
  initial
    m_wr_pending = 1'b0;
  /* ../rtl/TMS5220.vhd:191:17  */
  always @*
    m_buffer_empty = n107; // (isignal)
  initial
    m_buffer_empty = 1'b0;
  /* ../rtl/TMS5220.vhd:192:17  */
  always @*
    m_buffer_empty_last = n1872; // (isignal)
  initial
    m_buffer_empty_last = 1'b0;
  /* ../rtl/TMS5220.vhd:193:17  */
  always @*
    m_buffer_low = n101; // (isignal)
  initial
    m_buffer_low = 1'b0;
  /* ../rtl/TMS5220.vhd:194:17  */
  always @*
    m_buffer_low_last = n1874; // (isignal)
  initial
    m_buffer_low_last = 1'b0;
  /* ../rtl/TMS5220.vhd:195:17  */
  always @*
    m_cycb = n1876; // (isignal)
  initial
    m_cycb = 1'b0;
  /* ../rtl/TMS5220.vhd:196:17  */
  always @*
    m_inhibit = n1878; // (isignal)
  initial
    m_inhibit = 1'b0;
  /* ../rtl/TMS5220.vhd:197:17  */
  always @*
    m_io_ready = n1880; // (isignal)
  initial
    m_io_ready = 1'b0;
  /* ../rtl/TMS5220.vhd:198:17  */
  always @*
    m_irq_pin = n1882; // (isignal)
  initial
    m_irq_pin = 1'b0;
  /* ../rtl/TMS5220.vhd:199:17  */
  always @*
    m_irq_pin_clr = n1884; // (isignal)
  initial
    m_irq_pin_clr = 1'b0;
  /* ../rtl/TMS5220.vhd:200:17  */
  always @*
    m_new_frame_voiced = n1886; // (isignal)
  initial
    m_new_frame_voiced = 1'b0;
  /* ../rtl/TMS5220.vhd:201:17  */
  always @*
    m_new_frame_unvoiced = n1888; // (isignal)
  initial
    m_new_frame_unvoiced = 1'b0;
  /* ../rtl/TMS5220.vhd:202:17  */
  always @*
    m_new_frame_repeat = n1890; // (isignal)
  initial
    m_new_frame_repeat = 1'b0;
  /* ../rtl/TMS5220.vhd:203:17  */
  always @*
    m_new_frame_zero = n1892; // (isignal)
  initial
    m_new_frame_zero = 1'b0;
  /* ../rtl/TMS5220.vhd:204:17  */
  always @*
    m_new_frame_stop = n1894; // (isignal)
  initial
    m_new_frame_stop = 1'b0;
  /* ../rtl/TMS5220.vhd:205:17  */
  always @*
    m_pitch_zero = n1896; // (isignal)
  initial
    m_pitch_zero = 1'b0;
  /* ../rtl/TMS5220.vhd:206:17  */
  always @*
    m_zpar = n1898; // (isignal)
  initial
    m_zpar = 1'b0;
  /* ../rtl/TMS5220.vhd:207:17  */
  always @*
    m_uv_zpar = n1900; // (isignal)
  initial
    m_uv_zpar = 1'b0;
  /* ../rtl/TMS5220.vhd:210:17  */
  always @*
    phictr = n1902; // (isignal)
  initial
    phictr = 2'b00;
  /* ../rtl/TMS5220.vhd:213:17  */
  always @*
    m_phi = n1903; // (isignal)
  initial
    m_phi = 4'b0000;
  /* ../rtl/TMS5220.vhd:216:17  */
  always @*
    m_wr_reg = n1905; // (isignal)
  initial
    m_wr_reg = 8'b00000000;
  /* ../rtl/TMS5220.vhd:217:17  */
  always @*
    m_dbo = n1907; // (isignal)
  initial
    m_dbo = 8'b00000000;
  /* ../rtl/TMS5220.vhd:218:17  */
  always @*
    m_dbi = I_DBUS; // (isignal)
  initial
    m_dbi = 8'b00000000;
  /* ../rtl/TMS5220.vhd:221:17  */
  always @*
    m_speech = this_sample; // (isignal)
  initial
    m_speech = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:224:17  */
  always @*
    m_shift = n1909; // (isignal)
  initial
    m_shift = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:227:17  */
  always @*
    m_rng = n1911; // (isignal)
  initial
    m_rng = 13'b1111111111111;
  /* ../rtl/TMS5220.vhd:230:17  */
  always @*
    m_excitation_data = n1913; // (isignal)
  initial
    m_excitation_data = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:231:17  */
  always @*
    m_previous_energy = n1915; // (isignal)
  initial
    m_previous_energy = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:232:17  */
  always @*
    m_current_energy = n1917; // (isignal)
  initial
    m_current_energy = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:233:17  */
  always @*
    m_current_pitch = n1919; // (isignal)
  initial
    m_current_pitch = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:234:17  */
  always @*
    this_sample = n1921; // (isignal)
  initial
    this_sample = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:237:17  */
  always @*
    m_current_k = n1923; // (isignal)
  initial
    m_current_k = 100'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:240:17  */
  always @*
    m_fifo = n1925; // (isignal)
  initial
    m_fifo = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:252:41  */
  assign n83 = ~m_ddis;
  /* ../rtl/TMS5220.vhd:252:37  */
  assign n84 = m_io_ready | n83;
  /* ../rtl/TMS5220.vhd:252:21  */
  assign n85 = ~n84;
  /* ../rtl/TMS5220.vhd:253:21  */
  assign n86 = ~m_irq_pin;
  /* ../rtl/TMS5220.vhd:265:26  */
  assign n94 = m_phi[1]; // extract
  /* ../rtl/TMS5220.vhd:267:28  */
  assign n95 = m_shift[0]; // extract
  /* ../rtl/TMS5220.vhd:271:47  */
  assign n98 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:271:47  */
  assign n100 = $signed(n98) > $signed(32'b00000000000000000000000001000000);
  /* ../rtl/TMS5220.vhd:271:31  */
  assign n101 = n100 ? 1'b1 : 1'b0;
  /* ../rtl/TMS5220.vhd:272:47  */
  assign n104 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:272:47  */
  assign n106 = n104 == 32'b00000000000000000000000010000000;
  /* ../rtl/TMS5220.vhd:272:31  */
  assign n107 = n106 ? 1'b1 : 1'b0;
  /* ../rtl/TMS5220.vhd:279:50  */
  assign n112 = phictr + 2'b01;
  /* ../rtl/TMS5220.vhd:280:44  */
  assign n114 = phictr == 2'b11;
  /* ../rtl/TMS5220.vhd:282:49  */
  assign n115 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:282:49  */
  assign n117 = n115 == 32'b00000000000000000000000000010100;
  /* ../rtl/TMS5220.vhd:285:60  */
  assign n118 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:285:60  */
  assign n120 = n118 + 32'b00000000000000000000000000000001;
  /* ../rtl/TMS5220.vhd:285:56  */
  assign n121 = n120[4:0];  // trunc
  /* ../rtl/TMS5220.vhd:282:41  */
  assign n123 = n117 ? 5'b00001 : n121;
  /* ../rtl/TMS5220.vhd:289:49  */
  assign n124 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:289:49  */
  assign n126 = n124 == 32'b00000000000000000000000000010000;
  /* ../rtl/TMS5220.vhd:289:65  */
  assign n127 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:289:65  */
  assign n129 = n127 != 32'b00000000000000000000000000001100;
  /* ../rtl/TMS5220.vhd:289:55  */
  assign n130 = n129 & n126;
  /* ../rtl/TMS5220.vhd:290:59  */
  assign n131 = ~m_cyca;
  /* ../rtl/TMS5220.vhd:295:68  */
  assign n134 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:295:68  */
  assign n136 = n134 == 32'b00000000000000000000000000010000;
  /* ../rtl/TMS5220.vhd:295:59  */
  assign n137 = n136 & m_cyca;
  /* ../rtl/TMS5220.vhd:295:84  */
  assign n138 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:295:84  */
  assign n140 = n138 == 32'b00000000000000000000000000001100;
  /* ../rtl/TMS5220.vhd:295:74  */
  assign n141 = n140 & n137;
  /* ../rtl/TMS5220.vhd:298:58  */
  assign n142 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:298:58  */
  assign n144 = n142 == 32'b00000000000000000000000000000111;
  /* ../rtl/TMS5220.vhd:301:71  */
  assign n145 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:301:71  */
  assign n147 = n145 + 32'b00000000000000000000000000000001;
  /* ../rtl/TMS5220.vhd:301:65  */
  assign n148 = n147[2:0];  // trunc
  /* ../rtl/TMS5220.vhd:298:49  */
  assign n150 = n144 ? 3'b000 : n148;
  /* ../rtl/TMS5220.vhd:303:71  */
  assign n151 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:303:71  */
  assign n153 = n151 == 32'b00000000000000000000000000010000;
  /* ../rtl/TMS5220.vhd:303:62  */
  assign n154 = n153 & m_cycb;
  /* ../rtl/TMS5220.vhd:304:62  */
  assign n155 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:304:62  */
  assign n157 = n155 + 32'b00000000000000000000000000000001;
  /* ../rtl/TMS5220.vhd:304:57  */
  assign n158 = n157[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:303:41  */
  assign n159 = n154 ? n158 : m_pc;
  /* ../rtl/TMS5220.vhd:295:41  */
  assign n162 = n141 ? 4'b0000 : n159;
  /* ../rtl/TMS5220.vhd:280:33  */
  assign n163 = n141 & n114;
  /* ../rtl/TMS5220.vhd:280:33  */
  assign n166 = n130 & n114;
  /* ../rtl/TMS5220.vhd:280:33  */
  assign n167 = n130 & n114;
  /* ../rtl/TMS5220.vhd:278:25  */
  assign n168 = n163 & m_ena;
  /* ../rtl/TMS5220.vhd:278:25  */
  assign n169 = n114 & m_ena;
  /* ../rtl/TMS5220.vhd:278:25  */
  assign n170 = n114 & m_ena;
  /* ../rtl/TMS5220.vhd:278:25  */
  assign n171 = n166 & m_ena;
  /* ../rtl/TMS5220.vhd:278:25  */
  assign n172 = n167 & m_ena;
  /* ../rtl/TMS5220.vhd:312:32  */
  assign n181 = phictr[1]; // extract
  /* ../rtl/TMS5220.vhd:313:32  */
  assign n182 = phictr[1]; // extract
  /* ../rtl/TMS5220.vhd:313:22  */
  assign n183 = ~n182;
  /* ../rtl/TMS5220.vhd:314:32  */
  assign n184 = phictr[1]; // extract
  /* ../rtl/TMS5220.vhd:314:46  */
  assign n185 = phictr[0]; // extract
  /* ../rtl/TMS5220.vhd:314:37  */
  assign n186 = n184 | n185;
  /* ../rtl/TMS5220.vhd:315:32  */
  assign n187 = phictr[1]; // extract
  /* ../rtl/TMS5220.vhd:315:22  */
  assign n188 = ~n187;
  /* ../rtl/TMS5220.vhd:315:46  */
  assign n189 = phictr[0]; // extract
  /* ../rtl/TMS5220.vhd:315:37  */
  assign n190 = n188 | n189;
  /* ../rtl/TMS5220.vhd:328:26  */
  assign n194 = m_phi[2]; // extract
  /* ../rtl/TMS5220.vhd:328:30  */
  assign n195 = ~n194;
  /* ../rtl/TMS5220.vhd:330:33  */
  assign n196 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:330:33  */
  assign n198 = n196 == 32'b00000000000000000000000000001011;
  /* ../rtl/TMS5220.vhd:335:57  */
  assign n199 = m_shift[13:1]; // extract
  /* ../rtl/TMS5220.vhd:335:48  */
  assign n201 = {1'b0, n199};
  /* ../rtl/TMS5220.vhd:330:25  */
  assign n204 = n198 ? 1'b1 : 1'b0;
  /* ../rtl/TMS5220.vhd:330:25  */
  assign n205 = n198 ? m_speech : n201;
  /* ../rtl/TMS5220.vhd:341:35  */
  assign n211 = ~m_wsn;
  /* ../rtl/TMS5220.vhd:341:51  */
  assign n212 = ~m_rsn;
  /* ../rtl/TMS5220.vhd:341:46  */
  assign n213 = n211 & n212;
  /* ../rtl/TMS5220.vhd:341:30  */
  assign n214 = m_rst_cmd | n213;
  /* ../rtl/TMS5220.vhd:348:40  */
  assign n217 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:348:40  */
  assign n219 = $signed(n217) < $signed(32'b00000000000000000000000000001000);
  /* ../rtl/TMS5220.vhd:348:25  */
  assign n222 = n219 ? 1'b0 : 1'b1;
  /* ../rtl/TMS5220.vhd:361:46  */
  assign n228 = m_rdb_clr | m_rst;
  /* ../rtl/TMS5220.vhd:363:25  */
  assign n230 = m_rdb_cmd ? 1'b1 : m_rdb_flag;
  /* ../rtl/TMS5220.vhd:361:25  */
  assign n232 = n228 ? 1'b0 : n230;
  /* ../rtl/TMS5220.vhd:378:79  */
  assign n238 = ~m_talk;
  /* ../rtl/TMS5220.vhd:378:60  */
  assign n239 = n238 & m_talk_last;
  /* ../rtl/TMS5220.vhd:379:54  */
  assign n240 = ~m_buffer_low_last;
  /* ../rtl/TMS5220.vhd:379:60  */
  assign n241 = m_buffer_low & n240;
  /* ../rtl/TMS5220.vhd:378:86  */
  assign n242 = n239 | n241;
  /* ../rtl/TMS5220.vhd:380:54  */
  assign n243 = ~m_buffer_empty_last;
  /* ../rtl/TMS5220.vhd:380:60  */
  assign n244 = m_buffer_empty & n243;
  /* ../rtl/TMS5220.vhd:379:86  */
  assign n245 = n242 | n244;
  /* ../rtl/TMS5220.vhd:383:53  */
  assign n246 = m_irq_pin_clr | m_rst;
  /* ../rtl/TMS5220.vhd:383:25  */
  assign n248 = n246 ? 1'b0 : m_irq_pin;
  /* ../rtl/TMS5220.vhd:377:25  */
  assign n250 = n245 ? 1'b1 : n248;
  /* ../rtl/TMS5220.vhd:400:39  */
  assign n263 = phictr == 2'b11;
  /* ../rtl/TMS5220.vhd:400:47  */
  assign n264 = m_talkd & n263;
  /* ../rtl/TMS5220.vhd:401:47  */
  assign n265 = m_rng[11:0]; // extract
  /* ../rtl/TMS5220.vhd:401:69  */
  assign n266 = m_rng[12]; // extract
  /* ../rtl/TMS5220.vhd:401:83  */
  assign n267 = m_rng[3]; // extract
  /* ../rtl/TMS5220.vhd:401:74  */
  assign n268 = n266 ^ n267;
  /* ../rtl/TMS5220.vhd:401:96  */
  assign n269 = m_rng[2]; // extract
  /* ../rtl/TMS5220.vhd:401:87  */
  assign n270 = n268 ^ n269;
  /* ../rtl/TMS5220.vhd:401:109  */
  assign n271 = m_rng[0]; // extract
  /* ../rtl/TMS5220.vhd:401:100  */
  assign n272 = n270 ^ n271;
  /* ../rtl/TMS5220.vhd:401:61  */
  assign n273 = {n265, n272};
  /* ../rtl/TMS5220.vhd:400:25  */
  assign n274 = n264 ? n273 : m_rng;
  /* ../rtl/TMS5220.vhd:394:25  */
  assign n276 = m_rst ? 13'b1111111111111 : n274;
  /* ../rtl/TMS5220.vhd:412:64  */
  assign n282 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:412:64  */
  assign n284 = n282 == 32'b00000000000000000000000000000111;
  /* ../rtl/TMS5220.vhd:412:54  */
  assign n285 = n284 & m_cyca;
  /* ../rtl/TMS5220.vhd:412:79  */
  assign n286 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:412:79  */
  assign n288 = n286 == 32'b00000000000000000000000000001100;
  /* ../rtl/TMS5220.vhd:412:69  */
  assign n289 = n288 & n285;
  /* ../rtl/TMS5220.vhd:412:94  */
  assign n290 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:412:94  */
  assign n292 = n290 == 32'b00000000000000000000000000010100;
  /* ../rtl/TMS5220.vhd:412:85  */
  assign n293 = n292 & n289;
  /* ../rtl/TMS5220.vhd:412:110  */
  assign n294 = m_phi[2]; // extract
  /* ../rtl/TMS5220.vhd:412:114  */
  assign n295 = ~n294;
  /* ../rtl/TMS5220.vhd:412:100  */
  assign n296 = n295 & n293;
  /* ../rtl/TMS5220.vhd:412:121  */
  assign n297 = m_inhibit & n296;
  /* ../rtl/TMS5220.vhd:414:64  */
  assign n298 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:414:64  */
  assign n300 = n298 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:414:54  */
  assign n301 = n300 & m_cycb;
  /* ../rtl/TMS5220.vhd:414:79  */
  assign n302 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:414:79  */
  assign n304 = n302 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:414:69  */
  assign n305 = n304 & n301;
  /* ../rtl/TMS5220.vhd:414:94  */
  assign n306 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:414:94  */
  assign n308 = n306 == 32'b00000000000000000000000000010100;
  /* ../rtl/TMS5220.vhd:414:85  */
  assign n309 = n308 & n305;
  /* ../rtl/TMS5220.vhd:414:110  */
  assign n310 = m_phi[2]; // extract
  /* ../rtl/TMS5220.vhd:414:114  */
  assign n311 = ~n310;
  /* ../rtl/TMS5220.vhd:414:100  */
  assign n312 = n311 & n309;
  /* ../rtl/TMS5220.vhd:414:33  */
  assign n314 = n312 ? 1'b0 : m_pitch_zero;
  /* ../rtl/TMS5220.vhd:412:33  */
  assign n316 = n297 ? 1'b1 : n314;
  /* ../rtl/TMS5220.vhd:419:44  */
  assign n318 = phictr == 2'b11;
  /* ../rtl/TMS5220.vhd:419:61  */
  assign n319 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:419:61  */
  assign n321 = n319 == 32'b00000000000000000000000000010000;
  /* ../rtl/TMS5220.vhd:419:52  */
  assign n322 = n321 & n318;
  /* ../rtl/TMS5220.vhd:420:58  */
  assign n323 = {23'b0, m_pitch_count};  //  uext
  /* ../rtl/TMS5220.vhd:420:58  */
  assign n325 = n323 + 32'b00000000000000000000000000000001;
  /* ../rtl/TMS5220.vhd:420:61  */
  assign n326 = {{18{m_current_pitch[13]}}, m_current_pitch}; // sext
  /* ../rtl/TMS5220.vhd:420:61  */
  assign n327 = $signed(n325) < $signed(n326);
  /* ../rtl/TMS5220.vhd:420:98  */
  assign n328 = ~m_pitch_zero;
  /* ../rtl/TMS5220.vhd:420:80  */
  assign n329 = n328 & n327;
  /* ../rtl/TMS5220.vhd:421:80  */
  assign n330 = {23'b0, m_pitch_count};  //  uext
  /* ../rtl/TMS5220.vhd:421:80  */
  assign n332 = n330 + 32'b00000000000000000000000000000001;
  /* ../rtl/TMS5220.vhd:421:66  */
  assign n333 = n332[8:0];  // trunc
  /* ../rtl/TMS5220.vhd:420:41  */
  assign n335 = n329 ? n333 : 9'b000000000;
  /* ../rtl/TMS5220.vhd:411:25  */
  assign n337 = n322 & m_talkd;
  /* ../rtl/TMS5220.vhd:410:17  */
  assign n339 = n337 & m_ena;
  /* ../rtl/TMS5220.vhd:410:17  */
  assign n340 = m_talkd & m_ena;
  /* ../rtl/TMS5220.vhd:438:59  */
  assign n346 = ~m_rsn;
  /* ../rtl/TMS5220.vhd:438:48  */
  assign n347 = n346 & m_rsn_last;
  /* ../rtl/TMS5220.vhd:438:66  */
  assign n348 = m_wsn & n347;
  /* ../rtl/TMS5220.vhd:445:65  */
  assign n349 = {m_spen, m_buffer_low};
  /* ../rtl/TMS5220.vhd:445:80  */
  assign n350 = {n349, m_buffer_empty};
  /* ../rtl/TMS5220.vhd:445:97  */
  assign n352 = {n350, 5'b00000};
  /* ../rtl/TMS5220.vhd:439:33  */
  assign n355 = m_rdb_flag ? 1'b1 : 1'b0;
  /* ../rtl/TMS5220.vhd:439:33  */
  assign n358 = m_rdb_flag ? 1'b0 : 1'b1;
  /* ../rtl/TMS5220.vhd:439:33  */
  assign n360 = m_rdb_flag ? 8'b00000000 : n352;
  /* ../rtl/TMS5220.vhd:438:25  */
  assign n363 = n348 ? n358 : 1'b0;
  /* ../rtl/TMS5220.vhd:434:17  */
  assign n366 = n348 & m_ena;
  /* ../rtl/TMS5220.vhd:434:17  */
  assign n369 = n348 & m_ena;
  /* ../rtl/TMS5220.vhd:457:33  */
  assign n377 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:457:33  */
  assign n379 = n377 == 32'b00000000000000000000000000010001;
  /* ../rtl/TMS5220.vhd:457:49  */
  assign n380 = m_phi[2]; // extract
  /* ../rtl/TMS5220.vhd:457:53  */
  assign n381 = ~n380;
  /* ../rtl/TMS5220.vhd:457:39  */
  assign n382 = n381 & n379;
  /* ../rtl/TMS5220.vhd:459:50  */
  assign n383 = m_rng[0]; // extract
  /* ../rtl/TMS5220.vhd:459:41  */
  assign n386 = n383 ? 14'b11111111000000 : 14'b00000001000000;
  /* ../rtl/TMS5220.vhd:465:59  */
  assign n387 = {23'b0, m_pitch_count};  //  uext
  /* ../rtl/TMS5220.vhd:465:59  */
  assign n389 = $signed(n387) > $signed(32'b00000000000000000000000000110011);
  /* ../rtl/TMS5220.vhd:468:81  */
  assign n390 = m_pitch_count[5:0];  // trunc
  /* ../rtl/TMS5220.vhd:468:70  */
  assign n396 = {7'b0, n1928};  //  uext
  /* ../rtl/TMS5220.vhd:465:41  */
  assign n398 = n389 ? 14'b00000000000000 : n396;
  /* ../rtl/TMS5220.vhd:458:33  */
  assign n399 = m_oldp ? n386 : n398;
  /* ../rtl/TMS5220.vhd:455:17  */
  assign n401 = n382 & m_ena;
  /* ../rtl/TMS5220.vhd:480:42  */
  assign n406 = m_rst | m_uf;
  /* ../rtl/TMS5220.vhd:482:57  */
  assign n407 = m_cyca & m_new_frame_stop;
  /* ../rtl/TMS5220.vhd:482:86  */
  assign n408 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:482:86  */
  assign n410 = n408 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:482:76  */
  assign n411 = n410 & n407;
  /* ../rtl/TMS5220.vhd:482:101  */
  assign n412 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:482:101  */
  assign n414 = n412 == 32'b00000000000000000000000000001100;
  /* ../rtl/TMS5220.vhd:482:91  */
  assign n415 = n414 & n411;
  /* ../rtl/TMS5220.vhd:482:116  */
  assign n416 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:482:116  */
  assign n418 = n416 == 32'b00000000000000000000000000010011;
  /* ../rtl/TMS5220.vhd:482:107  */
  assign n419 = n418 & n415;
  /* ../rtl/TMS5220.vhd:482:132  */
  assign n420 = m_phi[2]; // extract
  /* ../rtl/TMS5220.vhd:482:136  */
  assign n421 = ~n420;
  /* ../rtl/TMS5220.vhd:482:122  */
  assign n422 = n421 & n419;
  /* ../rtl/TMS5220.vhd:485:75  */
  assign n423 = ~m_buffer_low;
  /* ../rtl/TMS5220.vhd:485:57  */
  assign n424 = n423 & m_buffer_low_last;
  /* ../rtl/TMS5220.vhd:485:94  */
  assign n425 = ~m_spen;
  /* ../rtl/TMS5220.vhd:485:82  */
  assign n426 = n425 & n424;
  /* ../rtl/TMS5220.vhd:485:25  */
  assign n428 = n426 ? 1'b1 : m_spen;
  /* ../rtl/TMS5220.vhd:482:25  */
  assign n430 = n422 ? 1'b0 : n428;
  /* ../rtl/TMS5220.vhd:480:25  */
  assign n432 = n406 ? 1'b0 : n430;
  /* ../rtl/TMS5220.vhd:497:42  */
  assign n438 = m_rst | m_sxt_cmd;
  /* ../rtl/TMS5220.vhd:497:89  */
  assign n439 = m_ddis & m_wr_pending;
  /* ../rtl/TMS5220.vhd:497:120  */
  assign n440 = ~m_spen;
  /* ../rtl/TMS5220.vhd:497:108  */
  assign n441 = n440 & n439;
  /* ../rtl/TMS5220.vhd:497:127  */
  assign n442 = m_buffer_low_last & n441;
  /* ../rtl/TMS5220.vhd:497:175  */
  assign n443 = ~m_buffer_low;
  /* ../rtl/TMS5220.vhd:497:157  */
  assign n444 = n443 & n442;
  /* ../rtl/TMS5220.vhd:497:63  */
  assign n445 = n438 | n444;
  /* ../rtl/TMS5220.vhd:500:47  */
  assign n446 = m_cyca & m_talkd;
  /* ../rtl/TMS5220.vhd:500:76  */
  assign n447 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:500:76  */
  assign n449 = n447 == 32'b00000000000000000000000000000111;
  /* ../rtl/TMS5220.vhd:500:66  */
  assign n450 = n449 & n446;
  /* ../rtl/TMS5220.vhd:500:91  */
  assign n451 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:500:91  */
  assign n453 = n451 == 32'b00000000000000000000000000001100;
  /* ../rtl/TMS5220.vhd:500:81  */
  assign n454 = n453 & n450;
  /* ../rtl/TMS5220.vhd:500:106  */
  assign n455 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:500:106  */
  assign n457 = n455 == 32'b00000000000000000000000000010100;
  /* ../rtl/TMS5220.vhd:500:97  */
  assign n458 = n457 & n454;
  /* ../rtl/TMS5220.vhd:500:122  */
  assign n459 = m_phi[3]; // extract
  /* ../rtl/TMS5220.vhd:500:126  */
  assign n460 = ~n459;
  /* ../rtl/TMS5220.vhd:500:112  */
  assign n461 = n460 & n458;
  /* ../rtl/TMS5220.vhd:501:60  */
  assign n462 = {28'b0, m_new_frame_energy_idx};  //  uext
  /* ../rtl/TMS5220.vhd:501:60  */
  assign n464 = n462 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:501:33  */
  assign n467 = n464 ? 1'b1 : 1'b0;
  /* ../rtl/TMS5220.vhd:507:59  */
  assign n468 = {25'b0, m_new_frame_pitch_idx};  //  uext
  /* ../rtl/TMS5220.vhd:507:59  */
  assign n470 = n468 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:507:33  */
  assign n473 = n470 ? 1'b1 : 1'b0;
  /* ../rtl/TMS5220.vhd:500:25  */
  assign n474 = n461 ? n467 : m_olde;
  /* ../rtl/TMS5220.vhd:500:25  */
  assign n475 = n461 ? n473 : m_oldp;
  /* ../rtl/TMS5220.vhd:497:25  */
  assign n477 = n445 ? 1'b1 : n474;
  /* ../rtl/TMS5220.vhd:497:25  */
  assign n479 = n445 ? 1'b1 : n475;
  /* ../rtl/TMS5220.vhd:525:56  */
  assign n487 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:525:56  */
  assign n489 = n487 == 32'b00000000000000000000000000000111;
  /* ../rtl/TMS5220.vhd:525:46  */
  assign n490 = n489 & m_cyca;
  /* ../rtl/TMS5220.vhd:525:71  */
  assign n491 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:525:71  */
  assign n493 = n491 == 32'b00000000000000000000000000001100;
  /* ../rtl/TMS5220.vhd:525:61  */
  assign n494 = n493 & n490;
  /* ../rtl/TMS5220.vhd:525:86  */
  assign n495 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:525:86  */
  assign n497 = n495 == 32'b00000000000000000000000000010000;
  /* ../rtl/TMS5220.vhd:525:77  */
  assign n498 = n497 & n494;
  /* ../rtl/TMS5220.vhd:525:102  */
  assign n499 = m_phi[2]; // extract
  /* ../rtl/TMS5220.vhd:525:106  */
  assign n500 = ~n499;
  /* ../rtl/TMS5220.vhd:525:92  */
  assign n501 = n500 & n498;
  /* ../rtl/TMS5220.vhd:528:44  */
  assign n502 = ~m_talk;
  /* ../rtl/TMS5220.vhd:528:51  */
  assign n503 = m_spen & n502;
  /* ../rtl/TMS5220.vhd:528:33  */
  assign n505 = n503 ? 1'b1 : m_talk;
  /* ../rtl/TMS5220.vhd:533:37  */
  assign n506 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:533:37  */
  assign n508 = n506 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:533:52  */
  assign n509 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:533:52  */
  assign n511 = n509 == 32'b00000000000000000000000000001100;
  /* ../rtl/TMS5220.vhd:533:42  */
  assign n512 = n511 & n508;
  /* ../rtl/TMS5220.vhd:533:70  */
  assign n513 = ~m_spen;
  /* ../rtl/TMS5220.vhd:533:58  */
  assign n514 = n513 & n512;
  /* ../rtl/TMS5220.vhd:533:25  */
  assign n516 = n514 ? 1'b0 : m_talk;
  /* ../rtl/TMS5220.vhd:525:25  */
  assign n517 = n501 ? n505 : n516;
  /* ../rtl/TMS5220.vhd:525:25  */
  assign n518 = n501 ? m_talk : m_talkd;
  /* ../rtl/TMS5220.vhd:522:25  */
  assign n520 = m_rst ? 1'b0 : n517;
  /* ../rtl/TMS5220.vhd:522:25  */
  assign n522 = m_rst ? 1'b0 : n518;
  /* ../rtl/TMS5220.vhd:547:55  */
  assign n530 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:547:55  */
  assign n532 = n530 == 32'b00000000000000000000000000010100;
  /* ../rtl/TMS5220.vhd:547:46  */
  assign n533 = n532 & m_cycb;
  /* ../rtl/TMS5220.vhd:547:71  */
  assign n534 = m_phi[2]; // extract
  /* ../rtl/TMS5220.vhd:547:75  */
  assign n535 = ~n534;
  /* ../rtl/TMS5220.vhd:547:61  */
  assign n536 = n535 & n533;
  /* ../rtl/TMS5220.vhd:547:82  */
  assign n537 = m_talkd & n536;
  /* ../rtl/TMS5220.vhd:553:66  */
  assign n538 = ~m_inhibit;
  /* ../rtl/TMS5220.vhd:553:82  */
  assign n539 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:553:82  */
  assign n541 = n539 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:553:73  */
  assign n542 = n538 | n541;
  /* ../rtl/TMS5220.vhd:554:94  */
  assign n543 = {{18{m_current_energy[13]}}, m_current_energy}; // sext
  /* ../rtl/TMS5220.vhd:555:126  */
  assign n549 = {25'b0, n1931};  //  uext
  /* ../rtl/TMS5220.vhd:555:126  */
  assign n550 = {{18{m_current_energy[13]}}, m_current_energy}; // sext
  /* ../rtl/TMS5220.vhd:555:126  */
  assign n551 = n549 - n550;
  /* ../rtl/TMS5220.vhd:555:80  */
  assign n552 = n551[11:0];  // trunc
  /* ../rtl/TMS5220.vhd:555:150  */
  assign n558 = {29'b0, n1934};  //  uext
  /* ../rtl/TMS5220.vhd:555:68  */
  assign n559 = $signed(n552) >>> n558;
  /* ../rtl/TMS5220.vhd:555:57  */
  assign n560 = {{20{n559[11]}}, n559}; // sext
  /* ../rtl/TMS5220.vhd:554:94  */
  assign n561 = n543 + n560;
  /* ../rtl/TMS5220.vhd:554:77  */
  assign n562 = n561[13:0];  // trunc
  /* ../rtl/TMS5220.vhd:553:49  */
  assign n563 = n542 ? n562 : m_current_energy;
  /* ../rtl/TMS5220.vhd:551:49  */
  assign n565 = m_zpar ? 14'b00000000000000 : n563;
  /* ../rtl/TMS5220.vhd:550:41  */
  assign n567 = m_pc == 4'b0000;
  /* ../rtl/TMS5220.vhd:560:66  */
  assign n568 = ~m_inhibit;
  /* ../rtl/TMS5220.vhd:560:82  */
  assign n569 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:560:82  */
  assign n571 = n569 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:560:73  */
  assign n572 = n568 | n571;
  /* ../rtl/TMS5220.vhd:561:92  */
  assign n573 = {{18{m_current_pitch[13]}}, m_current_pitch}; // sext
  /* ../rtl/TMS5220.vhd:562:101  */
  assign n574 = m_new_frame_pitch_idx[5:0];  // trunc
  /* ../rtl/TMS5220.vhd:562:124  */
  assign n580 = {24'b0, n1937};  //  uext
  /* ../rtl/TMS5220.vhd:562:124  */
  assign n581 = {{18{m_current_pitch[13]}}, m_current_pitch}; // sext
  /* ../rtl/TMS5220.vhd:562:124  */
  assign n582 = n580 - n581;
  /* ../rtl/TMS5220.vhd:562:80  */
  assign n583 = n582[11:0];  // trunc
  /* ../rtl/TMS5220.vhd:562:148  */
  assign n589 = {29'b0, n1940};  //  uext
  /* ../rtl/TMS5220.vhd:562:68  */
  assign n590 = $signed(n583) >>> n589;
  /* ../rtl/TMS5220.vhd:562:57  */
  assign n591 = {{20{n590[11]}}, n590}; // sext
  /* ../rtl/TMS5220.vhd:561:92  */
  assign n592 = n573 + n591;
  /* ../rtl/TMS5220.vhd:561:76  */
  assign n593 = n592[13:0];  // trunc
  /* ../rtl/TMS5220.vhd:560:49  */
  assign n594 = n572 ? n593 : m_current_pitch;
  /* ../rtl/TMS5220.vhd:558:49  */
  assign n596 = m_zpar ? 14'b00000000000000 : n594;
  /* ../rtl/TMS5220.vhd:557:41  */
  assign n598 = m_pc == 4'b0001;
  /* ../rtl/TMS5220.vhd:565:63  */
  assign n599 = ~m_inhibit;
  /* ../rtl/TMS5220.vhd:565:79  */
  assign n600 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:565:79  */
  assign n602 = n600 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:565:70  */
  assign n603 = n599 | n602;
  /* ../rtl/TMS5220.vhd:566:73  */
  assign n604 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:566:73  */
  assign n606 = n604 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:566:73  */
  assign n607 = n606[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:566:73  */
  assign n609 = 4'b1001 - n607;
  /* ../rtl/TMS5220.vhd:566:96  */
  assign n611 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:566:96  */
  assign n613 = n611 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:566:96  */
  assign n614 = n613[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:566:96  */
  assign n616 = 4'b1001 - n614;
  /* ../rtl/TMS5220.vhd:566:100  */
  assign n619 = {{22{n1973[9]}}, n1973}; // sext
  /* ../rtl/TMS5220.vhd:567:130  */
  assign n620 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:567:130  */
  assign n622 = n620 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:567:130  */
  assign n623 = n622[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:567:130  */
  assign n625 = 4'b1001 - n623;
  /* ../rtl/TMS5220.vhd:567:125  */
  assign n629 = 5'b11111 - n1976;
  /* ../rtl/TMS5220.vhd:567:103  */
  assign n631 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:567:103  */
  assign n633 = n631 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:567:103  */
  assign n634 = n633[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:567:103  */
  assign n636 = 4'b1001 - n634;
  /* ../rtl/TMS5220.vhd:567:136  */
  assign n641 = {{22{n1943[9]}}, n1943}; // sext
  /* ../rtl/TMS5220.vhd:567:154  */
  assign n642 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:567:154  */
  assign n644 = n642 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:567:154  */
  assign n645 = n644[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:567:154  */
  assign n647 = 4'b1001 - n645;
  /* ../rtl/TMS5220.vhd:567:136  */
  assign n650 = {{22{n1979[9]}}, n1979}; // sext
  /* ../rtl/TMS5220.vhd:567:136  */
  assign n651 = n641 - n650;
  /* ../rtl/TMS5220.vhd:567:80  */
  assign n652 = n651[11:0];  // trunc
  /* ../rtl/TMS5220.vhd:567:165  */
  assign n658 = {29'b0, n1946};  //  uext
  /* ../rtl/TMS5220.vhd:567:68  */
  assign n659 = $signed(n652) >>> n658;
  /* ../rtl/TMS5220.vhd:567:57  */
  assign n660 = {{20{n659[11]}}, n659}; // sext
  /* ../rtl/TMS5220.vhd:566:100  */
  assign n661 = n619 + n660;
  /* ../rtl/TMS5220.vhd:566:80  */
  assign n662 = n661[9:0];  // trunc
  /* ../rtl/TMS5220.vhd:565:49  */
  assign n664 = n603 ? n2026 : m_current_k;
  /* ../rtl/TMS5220.vhd:564:41  */
  assign n667 = $unsigned(m_pc) >= $unsigned(4'b0010);
  /* ../rtl/TMS5220.vhd:564:41  */
  assign n668 = $unsigned(m_pc) <= $unsigned(4'b0101);
  /* ../rtl/TMS5220.vhd:564:41  */
  assign n669 = n667 & n668;
  /* ../rtl/TMS5220.vhd:571:73  */
  assign n670 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:571:73  */
  assign n672 = n670 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:571:73  */
  assign n673 = n672[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:571:73  */
  assign n675 = 4'b1001 - n673;
  /* ../rtl/TMS5220.vhd:573:71  */
  assign n679 = ~m_inhibit;
  /* ../rtl/TMS5220.vhd:573:87  */
  assign n680 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:573:87  */
  assign n682 = n680 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:573:78  */
  assign n683 = n679 | n682;
  /* ../rtl/TMS5220.vhd:574:81  */
  assign n684 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:574:81  */
  assign n686 = n684 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:574:81  */
  assign n687 = n686[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:574:81  */
  assign n689 = 4'b1001 - n687;
  /* ../rtl/TMS5220.vhd:574:104  */
  assign n691 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:574:104  */
  assign n693 = n691 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:574:104  */
  assign n694 = n693[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:574:104  */
  assign n696 = 4'b1001 - n694;
  /* ../rtl/TMS5220.vhd:574:108  */
  assign n699 = {{22{n2076[9]}}, n2076}; // sext
  /* ../rtl/TMS5220.vhd:575:138  */
  assign n700 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:575:138  */
  assign n702 = n700 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:575:138  */
  assign n703 = n702[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:575:138  */
  assign n705 = 4'b1001 - n703;
  /* ../rtl/TMS5220.vhd:575:133  */
  assign n709 = 5'b11111 - n2079;
  /* ../rtl/TMS5220.vhd:575:111  */
  assign n711 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:575:111  */
  assign n713 = n711 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:575:111  */
  assign n714 = n713[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:575:111  */
  assign n716 = 4'b1001 - n714;
  /* ../rtl/TMS5220.vhd:575:144  */
  assign n721 = {{22{n1949[9]}}, n1949}; // sext
  /* ../rtl/TMS5220.vhd:575:162  */
  assign n722 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:575:162  */
  assign n724 = n722 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:575:162  */
  assign n725 = n724[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:575:162  */
  assign n727 = 4'b1001 - n725;
  /* ../rtl/TMS5220.vhd:575:144  */
  assign n730 = {{22{n2082[9]}}, n2082}; // sext
  /* ../rtl/TMS5220.vhd:575:144  */
  assign n731 = n721 - n730;
  /* ../rtl/TMS5220.vhd:575:88  */
  assign n732 = n731[11:0];  // trunc
  /* ../rtl/TMS5220.vhd:575:173  */
  assign n738 = {29'b0, n1952};  //  uext
  /* ../rtl/TMS5220.vhd:575:76  */
  assign n739 = $signed(n732) >>> n738;
  /* ../rtl/TMS5220.vhd:575:65  */
  assign n740 = {{20{n739[11]}}, n739}; // sext
  /* ../rtl/TMS5220.vhd:574:108  */
  assign n741 = n699 + n740;
  /* ../rtl/TMS5220.vhd:574:88  */
  assign n742 = n741[9:0];  // trunc
  /* ../rtl/TMS5220.vhd:573:57  */
  assign n744 = n683 ? n2129 : m_current_k;
  /* ../rtl/TMS5220.vhd:570:49  */
  assign n745 = m_uv_zpar ? n2073 : n744;
  /* ../rtl/TMS5220.vhd:569:41  */
  assign n748 = $unsigned(m_pc) >= $unsigned(4'b0110);
  /* ../rtl/TMS5220.vhd:569:41  */
  assign n749 = $unsigned(m_pc) <= $unsigned(4'b1011);
  /* ../rtl/TMS5220.vhd:569:41  */
  assign n750 = n748 & n749;
  assign n751 = {n750, n669, n598, n567};
  /* ../rtl/TMS5220.vhd:549:33  */
  always @*
    case (n751)
      4'b1000: n752 = m_current_energy;
      4'b0100: n752 = m_current_energy;
      4'b0010: n752 = m_current_energy;
      4'b0001: n752 = n565;
      default: n752 = m_current_energy;
    endcase
  /* ../rtl/TMS5220.vhd:549:33  */
  always @*
    case (n751)
      4'b1000: n753 = m_current_pitch;
      4'b0100: n753 = m_current_pitch;
      4'b0010: n753 = n596;
      4'b0001: n753 = m_current_pitch;
      default: n753 = m_current_pitch;
    endcase
  /* ../rtl/TMS5220.vhd:549:33  */
  always @*
    case (n751)
      4'b1000: n754 = n745;
      4'b0100: n754 = n664;
      4'b0010: n754 = m_current_k;
      4'b0001: n754 = m_current_k;
      default: n754 = m_current_k;
    endcase
  /* ../rtl/TMS5220.vhd:547:25  */
  assign n755 = n537 ? n752 : m_current_energy;
  /* ../rtl/TMS5220.vhd:547:25  */
  assign n756 = n537 ? n753 : m_current_pitch;
  /* ../rtl/TMS5220.vhd:547:25  */
  assign n757 = n537 ? n754 : m_current_k;
  /* ../rtl/TMS5220.vhd:544:25  */
  assign n759 = m_rst ? 14'b00000000000000 : n755;
  /* ../rtl/TMS5220.vhd:544:25  */
  assign n761 = m_rst ? 14'b00000000000000 : n756;
  /* ../rtl/TMS5220.vhd:544:25  */
  assign n762 = m_rst ? m_current_k : n757;
  /* ../rtl/TMS5220.vhd:594:58  */
  assign n772 = m_phi[3]; // extract
  /* ../rtl/TMS5220.vhd:594:62  */
  assign n773 = ~n772;
  /* ../rtl/TMS5220.vhd:594:48  */
  assign n774 = n773 & m_talkd;
  /* ../rtl/TMS5220.vhd:598:111  */
  assign n775 = {{18{m_previous_energy[13]}}, m_previous_energy}; // sext
  /* ../rtl/TMS5220.vhd:598:111  */
  assign n776 = {{18{m_excitation_data[13]}}, m_excitation_data}; // sext
  /* ../rtl/TMS5220.vhd:598:111  */
  assign n777 = $signed(n775) * $signed(n776); // smul
  /* ../rtl/TMS5220.vhd:598:83  */
  assign n778 = n777[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:598:71  */
  assign n780 = $signed(n778) >>> 31'b0000000000000000000000000000011;
  /* ../rtl/TMS5220.vhd:598:60  */
  assign n782 = n780[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:597:41  */
  assign n784 = m_t == 5'b00001;
  /* ../rtl/TMS5220.vhd:600:63  */
  assign n785 = m_u[12:0]; // extract
  /* ../rtl/TMS5220.vhd:600:68  */
  assign n786 = {{19{n785[12]}}, n785}; // sext
  /* ../rtl/TMS5220.vhd:600:114  */
  assign n787 = m_current_k[9:0]; // extract
  /* ../rtl/TMS5220.vhd:600:119  */
  assign n788 = {{22{n787[9]}}, n787}; // sext
  /* ../rtl/TMS5220.vhd:600:124  */
  assign n789 = m_x[12:0]; // extract
  /* ../rtl/TMS5220.vhd:600:119  */
  assign n790 = {{19{n789[12]}}, n789}; // sext
  /* ../rtl/TMS5220.vhd:600:119  */
  assign n791 = $signed(n788) * $signed(n790); // smul
  /* ../rtl/TMS5220.vhd:600:93  */
  assign n792 = n791[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:600:81  */
  assign n794 = $signed(n792) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:600:70  */
  assign n795 = {{10{n794[21]}}, n794}; // sext
  /* ../rtl/TMS5220.vhd:600:68  */
  assign n796 = n786 - n795;
  /* ../rtl/TMS5220.vhd:600:60  */
  assign n797 = n796[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:599:41  */
  assign n799 = m_t == 5'b00010;
  /* ../rtl/TMS5220.vhd:603:63  */
  assign n800 = m_u[25:13]; // extract
  /* ../rtl/TMS5220.vhd:603:68  */
  assign n801 = {{19{n800[12]}}, n800}; // sext
  /* ../rtl/TMS5220.vhd:603:114  */
  assign n802 = m_current_k[19:10]; // extract
  /* ../rtl/TMS5220.vhd:603:119  */
  assign n803 = {{22{n802[9]}}, n802}; // sext
  /* ../rtl/TMS5220.vhd:603:124  */
  assign n804 = m_x[25:13]; // extract
  /* ../rtl/TMS5220.vhd:603:119  */
  assign n805 = {{19{n804[12]}}, n804}; // sext
  /* ../rtl/TMS5220.vhd:603:119  */
  assign n806 = $signed(n803) * $signed(n805); // smul
  /* ../rtl/TMS5220.vhd:603:93  */
  assign n807 = n806[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:603:81  */
  assign n809 = $signed(n807) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:603:70  */
  assign n810 = {{10{n809[21]}}, n809}; // sext
  /* ../rtl/TMS5220.vhd:603:68  */
  assign n811 = n801 - n810;
  /* ../rtl/TMS5220.vhd:603:60  */
  assign n812 = n811[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:602:41  */
  assign n814 = m_t == 5'b00011;
  /* ../rtl/TMS5220.vhd:605:63  */
  assign n815 = m_x[25:13]; // extract
  /* ../rtl/TMS5220.vhd:605:68  */
  assign n816 = {{19{n815[12]}}, n815}; // sext
  /* ../rtl/TMS5220.vhd:605:114  */
  assign n817 = m_current_k[19:10]; // extract
  /* ../rtl/TMS5220.vhd:605:119  */
  assign n818 = {{22{n817[9]}}, n817}; // sext
  /* ../rtl/TMS5220.vhd:605:124  */
  assign n819 = m_u[38:26]; // extract
  /* ../rtl/TMS5220.vhd:605:119  */
  assign n820 = {{19{n819[12]}}, n819}; // sext
  /* ../rtl/TMS5220.vhd:605:119  */
  assign n821 = $signed(n818) * $signed(n820); // smul
  /* ../rtl/TMS5220.vhd:605:93  */
  assign n822 = n821[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:605:81  */
  assign n824 = $signed(n822) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:605:70  */
  assign n825 = {{10{n824[21]}}, n824}; // sext
  /* ../rtl/TMS5220.vhd:605:68  */
  assign n826 = n816 + n825;
  /* ../rtl/TMS5220.vhd:605:60  */
  assign n827 = n826[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:606:63  */
  assign n828 = m_u[38:26]; // extract
  /* ../rtl/TMS5220.vhd:606:68  */
  assign n829 = {{19{n828[12]}}, n828}; // sext
  /* ../rtl/TMS5220.vhd:606:114  */
  assign n830 = m_current_k[29:20]; // extract
  /* ../rtl/TMS5220.vhd:606:119  */
  assign n831 = {{22{n830[9]}}, n830}; // sext
  /* ../rtl/TMS5220.vhd:606:124  */
  assign n832 = m_x[38:26]; // extract
  /* ../rtl/TMS5220.vhd:606:119  */
  assign n833 = {{19{n832[12]}}, n832}; // sext
  /* ../rtl/TMS5220.vhd:606:119  */
  assign n834 = $signed(n831) * $signed(n833); // smul
  /* ../rtl/TMS5220.vhd:606:93  */
  assign n835 = n834[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:606:81  */
  assign n837 = $signed(n835) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:606:70  */
  assign n838 = {{10{n837[21]}}, n837}; // sext
  /* ../rtl/TMS5220.vhd:606:68  */
  assign n839 = n829 - n838;
  /* ../rtl/TMS5220.vhd:606:60  */
  assign n840 = n839[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:604:41  */
  assign n842 = m_t == 5'b00100;
  /* ../rtl/TMS5220.vhd:608:63  */
  assign n843 = m_x[38:26]; // extract
  /* ../rtl/TMS5220.vhd:608:68  */
  assign n844 = {{19{n843[12]}}, n843}; // sext
  /* ../rtl/TMS5220.vhd:608:114  */
  assign n845 = m_current_k[29:20]; // extract
  /* ../rtl/TMS5220.vhd:608:119  */
  assign n846 = {{22{n845[9]}}, n845}; // sext
  /* ../rtl/TMS5220.vhd:608:124  */
  assign n847 = m_u[51:39]; // extract
  /* ../rtl/TMS5220.vhd:608:119  */
  assign n848 = {{19{n847[12]}}, n847}; // sext
  /* ../rtl/TMS5220.vhd:608:119  */
  assign n849 = $signed(n846) * $signed(n848); // smul
  /* ../rtl/TMS5220.vhd:608:93  */
  assign n850 = n849[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:608:81  */
  assign n852 = $signed(n850) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:608:70  */
  assign n853 = {{10{n852[21]}}, n852}; // sext
  /* ../rtl/TMS5220.vhd:608:68  */
  assign n854 = n844 + n853;
  /* ../rtl/TMS5220.vhd:608:60  */
  assign n855 = n854[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:609:63  */
  assign n856 = m_u[51:39]; // extract
  /* ../rtl/TMS5220.vhd:609:68  */
  assign n857 = {{19{n856[12]}}, n856}; // sext
  /* ../rtl/TMS5220.vhd:609:114  */
  assign n858 = m_current_k[39:30]; // extract
  /* ../rtl/TMS5220.vhd:609:119  */
  assign n859 = {{22{n858[9]}}, n858}; // sext
  /* ../rtl/TMS5220.vhd:609:124  */
  assign n860 = m_x[51:39]; // extract
  /* ../rtl/TMS5220.vhd:609:119  */
  assign n861 = {{19{n860[12]}}, n860}; // sext
  /* ../rtl/TMS5220.vhd:609:119  */
  assign n862 = $signed(n859) * $signed(n861); // smul
  /* ../rtl/TMS5220.vhd:609:93  */
  assign n863 = n862[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:609:81  */
  assign n865 = $signed(n863) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:609:70  */
  assign n866 = {{10{n865[21]}}, n865}; // sext
  /* ../rtl/TMS5220.vhd:609:68  */
  assign n867 = n857 - n866;
  /* ../rtl/TMS5220.vhd:609:60  */
  assign n868 = n867[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:607:41  */
  assign n870 = m_t == 5'b00101;
  /* ../rtl/TMS5220.vhd:611:63  */
  assign n871 = m_x[51:39]; // extract
  /* ../rtl/TMS5220.vhd:611:68  */
  assign n872 = {{19{n871[12]}}, n871}; // sext
  /* ../rtl/TMS5220.vhd:611:114  */
  assign n873 = m_current_k[39:30]; // extract
  /* ../rtl/TMS5220.vhd:611:119  */
  assign n874 = {{22{n873[9]}}, n873}; // sext
  /* ../rtl/TMS5220.vhd:611:124  */
  assign n875 = m_u[64:52]; // extract
  /* ../rtl/TMS5220.vhd:611:119  */
  assign n876 = {{19{n875[12]}}, n875}; // sext
  /* ../rtl/TMS5220.vhd:611:119  */
  assign n877 = $signed(n874) * $signed(n876); // smul
  /* ../rtl/TMS5220.vhd:611:93  */
  assign n878 = n877[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:611:81  */
  assign n880 = $signed(n878) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:611:70  */
  assign n881 = {{10{n880[21]}}, n880}; // sext
  /* ../rtl/TMS5220.vhd:611:68  */
  assign n882 = n872 + n881;
  /* ../rtl/TMS5220.vhd:611:60  */
  assign n883 = n882[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:612:63  */
  assign n884 = m_u[64:52]; // extract
  /* ../rtl/TMS5220.vhd:612:68  */
  assign n885 = {{19{n884[12]}}, n884}; // sext
  /* ../rtl/TMS5220.vhd:612:114  */
  assign n886 = m_current_k[49:40]; // extract
  /* ../rtl/TMS5220.vhd:612:119  */
  assign n887 = {{22{n886[9]}}, n886}; // sext
  /* ../rtl/TMS5220.vhd:612:124  */
  assign n888 = m_x[64:52]; // extract
  /* ../rtl/TMS5220.vhd:612:119  */
  assign n889 = {{19{n888[12]}}, n888}; // sext
  /* ../rtl/TMS5220.vhd:612:119  */
  assign n890 = $signed(n887) * $signed(n889); // smul
  /* ../rtl/TMS5220.vhd:612:93  */
  assign n891 = n890[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:612:81  */
  assign n893 = $signed(n891) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:612:70  */
  assign n894 = {{10{n893[21]}}, n893}; // sext
  /* ../rtl/TMS5220.vhd:612:68  */
  assign n895 = n885 - n894;
  /* ../rtl/TMS5220.vhd:612:60  */
  assign n896 = n895[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:610:41  */
  assign n898 = m_t == 5'b00110;
  /* ../rtl/TMS5220.vhd:614:63  */
  assign n899 = m_x[64:52]; // extract
  /* ../rtl/TMS5220.vhd:614:68  */
  assign n900 = {{19{n899[12]}}, n899}; // sext
  /* ../rtl/TMS5220.vhd:614:114  */
  assign n901 = m_current_k[49:40]; // extract
  /* ../rtl/TMS5220.vhd:614:119  */
  assign n902 = {{22{n901[9]}}, n901}; // sext
  /* ../rtl/TMS5220.vhd:614:124  */
  assign n903 = m_u[77:65]; // extract
  /* ../rtl/TMS5220.vhd:614:119  */
  assign n904 = {{19{n903[12]}}, n903}; // sext
  /* ../rtl/TMS5220.vhd:614:119  */
  assign n905 = $signed(n902) * $signed(n904); // smul
  /* ../rtl/TMS5220.vhd:614:93  */
  assign n906 = n905[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:614:81  */
  assign n908 = $signed(n906) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:614:70  */
  assign n909 = {{10{n908[21]}}, n908}; // sext
  /* ../rtl/TMS5220.vhd:614:68  */
  assign n910 = n900 + n909;
  /* ../rtl/TMS5220.vhd:614:60  */
  assign n911 = n910[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:615:63  */
  assign n912 = m_u[77:65]; // extract
  /* ../rtl/TMS5220.vhd:615:68  */
  assign n913 = {{19{n912[12]}}, n912}; // sext
  /* ../rtl/TMS5220.vhd:615:114  */
  assign n914 = m_current_k[59:50]; // extract
  /* ../rtl/TMS5220.vhd:615:119  */
  assign n915 = {{22{n914[9]}}, n914}; // sext
  /* ../rtl/TMS5220.vhd:615:124  */
  assign n916 = m_x[77:65]; // extract
  /* ../rtl/TMS5220.vhd:615:119  */
  assign n917 = {{19{n916[12]}}, n916}; // sext
  /* ../rtl/TMS5220.vhd:615:119  */
  assign n918 = $signed(n915) * $signed(n917); // smul
  /* ../rtl/TMS5220.vhd:615:93  */
  assign n919 = n918[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:615:81  */
  assign n921 = $signed(n919) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:615:70  */
  assign n922 = {{10{n921[21]}}, n921}; // sext
  /* ../rtl/TMS5220.vhd:615:68  */
  assign n923 = n913 - n922;
  /* ../rtl/TMS5220.vhd:615:60  */
  assign n924 = n923[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:613:41  */
  assign n926 = m_t == 5'b00111;
  /* ../rtl/TMS5220.vhd:617:63  */
  assign n927 = m_x[77:65]; // extract
  /* ../rtl/TMS5220.vhd:617:68  */
  assign n928 = {{19{n927[12]}}, n927}; // sext
  /* ../rtl/TMS5220.vhd:617:114  */
  assign n929 = m_current_k[59:50]; // extract
  /* ../rtl/TMS5220.vhd:617:119  */
  assign n930 = {{22{n929[9]}}, n929}; // sext
  /* ../rtl/TMS5220.vhd:617:124  */
  assign n931 = m_u[90:78]; // extract
  /* ../rtl/TMS5220.vhd:617:119  */
  assign n932 = {{19{n931[12]}}, n931}; // sext
  /* ../rtl/TMS5220.vhd:617:119  */
  assign n933 = $signed(n930) * $signed(n932); // smul
  /* ../rtl/TMS5220.vhd:617:93  */
  assign n934 = n933[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:617:81  */
  assign n936 = $signed(n934) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:617:70  */
  assign n937 = {{10{n936[21]}}, n936}; // sext
  /* ../rtl/TMS5220.vhd:617:68  */
  assign n938 = n928 + n937;
  /* ../rtl/TMS5220.vhd:617:60  */
  assign n939 = n938[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:618:63  */
  assign n940 = m_u[90:78]; // extract
  /* ../rtl/TMS5220.vhd:618:68  */
  assign n941 = {{19{n940[12]}}, n940}; // sext
  /* ../rtl/TMS5220.vhd:618:114  */
  assign n942 = m_current_k[69:60]; // extract
  /* ../rtl/TMS5220.vhd:618:119  */
  assign n943 = {{22{n942[9]}}, n942}; // sext
  /* ../rtl/TMS5220.vhd:618:124  */
  assign n944 = m_x[90:78]; // extract
  /* ../rtl/TMS5220.vhd:618:119  */
  assign n945 = {{19{n944[12]}}, n944}; // sext
  /* ../rtl/TMS5220.vhd:618:119  */
  assign n946 = $signed(n943) * $signed(n945); // smul
  /* ../rtl/TMS5220.vhd:618:93  */
  assign n947 = n946[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:618:81  */
  assign n949 = $signed(n947) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:618:70  */
  assign n950 = {{10{n949[21]}}, n949}; // sext
  /* ../rtl/TMS5220.vhd:618:68  */
  assign n951 = n941 - n950;
  /* ../rtl/TMS5220.vhd:618:60  */
  assign n952 = n951[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:616:41  */
  assign n954 = m_t == 5'b01000;
  /* ../rtl/TMS5220.vhd:620:63  */
  assign n955 = m_x[90:78]; // extract
  /* ../rtl/TMS5220.vhd:620:68  */
  assign n956 = {{19{n955[12]}}, n955}; // sext
  /* ../rtl/TMS5220.vhd:620:114  */
  assign n957 = m_current_k[69:60]; // extract
  /* ../rtl/TMS5220.vhd:620:119  */
  assign n958 = {{22{n957[9]}}, n957}; // sext
  /* ../rtl/TMS5220.vhd:620:124  */
  assign n959 = m_u[103:91]; // extract
  /* ../rtl/TMS5220.vhd:620:119  */
  assign n960 = {{19{n959[12]}}, n959}; // sext
  /* ../rtl/TMS5220.vhd:620:119  */
  assign n961 = $signed(n958) * $signed(n960); // smul
  /* ../rtl/TMS5220.vhd:620:93  */
  assign n962 = n961[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:620:81  */
  assign n964 = $signed(n962) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:620:70  */
  assign n965 = {{10{n964[21]}}, n964}; // sext
  /* ../rtl/TMS5220.vhd:620:68  */
  assign n966 = n956 + n965;
  /* ../rtl/TMS5220.vhd:620:60  */
  assign n967 = n966[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:621:63  */
  assign n968 = m_u[103:91]; // extract
  /* ../rtl/TMS5220.vhd:621:68  */
  assign n969 = {{19{n968[12]}}, n968}; // sext
  /* ../rtl/TMS5220.vhd:621:114  */
  assign n970 = m_current_k[79:70]; // extract
  /* ../rtl/TMS5220.vhd:621:119  */
  assign n971 = {{22{n970[9]}}, n970}; // sext
  /* ../rtl/TMS5220.vhd:621:124  */
  assign n972 = m_x[103:91]; // extract
  /* ../rtl/TMS5220.vhd:621:119  */
  assign n973 = {{19{n972[12]}}, n972}; // sext
  /* ../rtl/TMS5220.vhd:621:119  */
  assign n974 = $signed(n971) * $signed(n973); // smul
  /* ../rtl/TMS5220.vhd:621:93  */
  assign n975 = n974[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:621:81  */
  assign n977 = $signed(n975) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:621:70  */
  assign n978 = {{10{n977[21]}}, n977}; // sext
  /* ../rtl/TMS5220.vhd:621:68  */
  assign n979 = n969 - n978;
  /* ../rtl/TMS5220.vhd:621:60  */
  assign n980 = n979[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:619:41  */
  assign n982 = m_t == 5'b01001;
  /* ../rtl/TMS5220.vhd:623:63  */
  assign n983 = m_x[103:91]; // extract
  /* ../rtl/TMS5220.vhd:623:68  */
  assign n984 = {{19{n983[12]}}, n983}; // sext
  /* ../rtl/TMS5220.vhd:623:114  */
  assign n985 = m_current_k[79:70]; // extract
  /* ../rtl/TMS5220.vhd:623:119  */
  assign n986 = {{22{n985[9]}}, n985}; // sext
  /* ../rtl/TMS5220.vhd:623:124  */
  assign n987 = m_u[116:104]; // extract
  /* ../rtl/TMS5220.vhd:623:119  */
  assign n988 = {{19{n987[12]}}, n987}; // sext
  /* ../rtl/TMS5220.vhd:623:119  */
  assign n989 = $signed(n986) * $signed(n988); // smul
  /* ../rtl/TMS5220.vhd:623:93  */
  assign n990 = n989[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:623:81  */
  assign n992 = $signed(n990) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:623:70  */
  assign n993 = {{10{n992[21]}}, n992}; // sext
  /* ../rtl/TMS5220.vhd:623:68  */
  assign n994 = n984 + n993;
  /* ../rtl/TMS5220.vhd:623:60  */
  assign n995 = n994[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:624:63  */
  assign n996 = m_u[116:104]; // extract
  /* ../rtl/TMS5220.vhd:624:68  */
  assign n997 = {{19{n996[12]}}, n996}; // sext
  /* ../rtl/TMS5220.vhd:624:114  */
  assign n998 = m_current_k[89:80]; // extract
  /* ../rtl/TMS5220.vhd:624:119  */
  assign n999 = {{22{n998[9]}}, n998}; // sext
  /* ../rtl/TMS5220.vhd:624:124  */
  assign n1000 = m_x[116:104]; // extract
  /* ../rtl/TMS5220.vhd:624:119  */
  assign n1001 = {{19{n1000[12]}}, n1000}; // sext
  /* ../rtl/TMS5220.vhd:624:119  */
  assign n1002 = $signed(n999) * $signed(n1001); // smul
  /* ../rtl/TMS5220.vhd:624:93  */
  assign n1003 = n1002[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:624:81  */
  assign n1005 = $signed(n1003) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:624:70  */
  assign n1006 = {{10{n1005[21]}}, n1005}; // sext
  /* ../rtl/TMS5220.vhd:624:68  */
  assign n1007 = n997 - n1006;
  /* ../rtl/TMS5220.vhd:624:60  */
  assign n1008 = n1007[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:622:41  */
  assign n1010 = m_t == 5'b01010;
  /* ../rtl/TMS5220.vhd:626:63  */
  assign n1011 = m_x[116:104]; // extract
  /* ../rtl/TMS5220.vhd:626:68  */
  assign n1012 = {{19{n1011[12]}}, n1011}; // sext
  /* ../rtl/TMS5220.vhd:626:114  */
  assign n1013 = m_current_k[89:80]; // extract
  /* ../rtl/TMS5220.vhd:626:119  */
  assign n1014 = {{22{n1013[9]}}, n1013}; // sext
  /* ../rtl/TMS5220.vhd:626:124  */
  assign n1015 = m_u[129:117]; // extract
  /* ../rtl/TMS5220.vhd:626:119  */
  assign n1016 = {{19{n1015[12]}}, n1015}; // sext
  /* ../rtl/TMS5220.vhd:626:119  */
  assign n1017 = $signed(n1014) * $signed(n1016); // smul
  /* ../rtl/TMS5220.vhd:626:93  */
  assign n1018 = n1017[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:626:81  */
  assign n1020 = $signed(n1018) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:626:70  */
  assign n1021 = {{10{n1020[21]}}, n1020}; // sext
  /* ../rtl/TMS5220.vhd:626:68  */
  assign n1022 = n1012 + n1021;
  /* ../rtl/TMS5220.vhd:626:60  */
  assign n1023 = n1022[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:627:63  */
  assign n1024 = m_u[129:117]; // extract
  /* ../rtl/TMS5220.vhd:627:68  */
  assign n1025 = {{19{n1024[12]}}, n1024}; // sext
  /* ../rtl/TMS5220.vhd:627:114  */
  assign n1026 = m_current_k[99:90]; // extract
  /* ../rtl/TMS5220.vhd:627:119  */
  assign n1027 = {{22{n1026[9]}}, n1026}; // sext
  /* ../rtl/TMS5220.vhd:627:124  */
  assign n1028 = m_x[129:117]; // extract
  /* ../rtl/TMS5220.vhd:627:119  */
  assign n1029 = {{19{n1028[12]}}, n1028}; // sext
  /* ../rtl/TMS5220.vhd:627:119  */
  assign n1030 = $signed(n1027) * $signed(n1029); // smul
  /* ../rtl/TMS5220.vhd:627:93  */
  assign n1031 = n1030[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:627:81  */
  assign n1033 = $signed(n1031) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:627:70  */
  assign n1034 = {{10{n1033[21]}}, n1033}; // sext
  /* ../rtl/TMS5220.vhd:627:68  */
  assign n1035 = n1025 - n1034;
  /* ../rtl/TMS5220.vhd:627:60  */
  assign n1036 = n1035[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:625:41  */
  assign n1038 = m_t == 5'b01011;
  /* ../rtl/TMS5220.vhd:629:63  */
  assign n1039 = m_x[129:117]; // extract
  /* ../rtl/TMS5220.vhd:629:68  */
  assign n1040 = {{19{n1039[12]}}, n1039}; // sext
  /* ../rtl/TMS5220.vhd:629:114  */
  assign n1041 = m_current_k[99:90]; // extract
  /* ../rtl/TMS5220.vhd:629:119  */
  assign n1042 = {{22{n1041[9]}}, n1041}; // sext
  /* ../rtl/TMS5220.vhd:629:124  */
  assign n1043 = m_u[142:130]; // extract
  /* ../rtl/TMS5220.vhd:629:119  */
  assign n1044 = {{19{n1043[12]}}, n1043}; // sext
  /* ../rtl/TMS5220.vhd:629:119  */
  assign n1045 = $signed(n1042) * $signed(n1044); // smul
  /* ../rtl/TMS5220.vhd:629:93  */
  assign n1046 = n1045[21:0];  // trunc
  /* ../rtl/TMS5220.vhd:629:81  */
  assign n1048 = $signed(n1046) >>> 31'b0000000000000000000000000001001;
  /* ../rtl/TMS5220.vhd:629:70  */
  assign n1049 = {{10{n1048[21]}}, n1048}; // sext
  /* ../rtl/TMS5220.vhd:629:68  */
  assign n1050 = n1040 + n1049;
  /* ../rtl/TMS5220.vhd:629:60  */
  assign n1051 = n1050[12:0];  // trunc
  /* ../rtl/TMS5220.vhd:630:63  */
  assign n1052 = m_u[142:130]; // extract
  /* ../rtl/TMS5220.vhd:631:67  */
  assign n1053 = m_u[142:130]; // extract
  /* ../rtl/TMS5220.vhd:631:64  */
  assign n1054 = {{1{n1053[12]}}, n1053}; // sext
  /* ../rtl/TMS5220.vhd:628:41  */
  assign n1056 = m_t == 5'b01100;
  assign n1057 = {n1056, n1038, n1010, n982, n954, n926, n898, n870, n842, n814, n799, n784};
  assign n1058 = m_u[12:0]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1059 = n1058;
      12'b010000000000: n1059 = n1058;
      12'b001000000000: n1059 = n1058;
      12'b000100000000: n1059 = n1058;
      12'b000010000000: n1059 = n1058;
      12'b000001000000: n1059 = n1058;
      12'b000000100000: n1059 = n1058;
      12'b000000010000: n1059 = n1058;
      12'b000000001000: n1059 = n1058;
      12'b000000000100: n1059 = n1058;
      12'b000000000010: n1059 = n1058;
      12'b000000000001: n1059 = n782;
      default: n1059 = n1058;
    endcase
  assign n1060 = m_u[25:13]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1061 = n1060;
      12'b010000000000: n1061 = n1060;
      12'b001000000000: n1061 = n1060;
      12'b000100000000: n1061 = n1060;
      12'b000010000000: n1061 = n1060;
      12'b000001000000: n1061 = n1060;
      12'b000000100000: n1061 = n1060;
      12'b000000010000: n1061 = n1060;
      12'b000000001000: n1061 = n1060;
      12'b000000000100: n1061 = n1060;
      12'b000000000010: n1061 = n797;
      12'b000000000001: n1061 = n1060;
      default: n1061 = n1060;
    endcase
  assign n1062 = m_u[38:26]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1063 = n1062;
      12'b010000000000: n1063 = n1062;
      12'b001000000000: n1063 = n1062;
      12'b000100000000: n1063 = n1062;
      12'b000010000000: n1063 = n1062;
      12'b000001000000: n1063 = n1062;
      12'b000000100000: n1063 = n1062;
      12'b000000010000: n1063 = n1062;
      12'b000000001000: n1063 = n1062;
      12'b000000000100: n1063 = n812;
      12'b000000000010: n1063 = n1062;
      12'b000000000001: n1063 = n1062;
      default: n1063 = n1062;
    endcase
  assign n1064 = m_u[51:39]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1065 = n1064;
      12'b010000000000: n1065 = n1064;
      12'b001000000000: n1065 = n1064;
      12'b000100000000: n1065 = n1064;
      12'b000010000000: n1065 = n1064;
      12'b000001000000: n1065 = n1064;
      12'b000000100000: n1065 = n1064;
      12'b000000010000: n1065 = n1064;
      12'b000000001000: n1065 = n840;
      12'b000000000100: n1065 = n1064;
      12'b000000000010: n1065 = n1064;
      12'b000000000001: n1065 = n1064;
      default: n1065 = n1064;
    endcase
  assign n1066 = m_u[64:52]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1067 = n1066;
      12'b010000000000: n1067 = n1066;
      12'b001000000000: n1067 = n1066;
      12'b000100000000: n1067 = n1066;
      12'b000010000000: n1067 = n1066;
      12'b000001000000: n1067 = n1066;
      12'b000000100000: n1067 = n1066;
      12'b000000010000: n1067 = n868;
      12'b000000001000: n1067 = n1066;
      12'b000000000100: n1067 = n1066;
      12'b000000000010: n1067 = n1066;
      12'b000000000001: n1067 = n1066;
      default: n1067 = n1066;
    endcase
  assign n1068 = m_u[77:65]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1069 = n1068;
      12'b010000000000: n1069 = n1068;
      12'b001000000000: n1069 = n1068;
      12'b000100000000: n1069 = n1068;
      12'b000010000000: n1069 = n1068;
      12'b000001000000: n1069 = n1068;
      12'b000000100000: n1069 = n896;
      12'b000000010000: n1069 = n1068;
      12'b000000001000: n1069 = n1068;
      12'b000000000100: n1069 = n1068;
      12'b000000000010: n1069 = n1068;
      12'b000000000001: n1069 = n1068;
      default: n1069 = n1068;
    endcase
  assign n1070 = m_u[90:78]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1071 = n1070;
      12'b010000000000: n1071 = n1070;
      12'b001000000000: n1071 = n1070;
      12'b000100000000: n1071 = n1070;
      12'b000010000000: n1071 = n1070;
      12'b000001000000: n1071 = n924;
      12'b000000100000: n1071 = n1070;
      12'b000000010000: n1071 = n1070;
      12'b000000001000: n1071 = n1070;
      12'b000000000100: n1071 = n1070;
      12'b000000000010: n1071 = n1070;
      12'b000000000001: n1071 = n1070;
      default: n1071 = n1070;
    endcase
  assign n1072 = m_u[103:91]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1073 = n1072;
      12'b010000000000: n1073 = n1072;
      12'b001000000000: n1073 = n1072;
      12'b000100000000: n1073 = n1072;
      12'b000010000000: n1073 = n952;
      12'b000001000000: n1073 = n1072;
      12'b000000100000: n1073 = n1072;
      12'b000000010000: n1073 = n1072;
      12'b000000001000: n1073 = n1072;
      12'b000000000100: n1073 = n1072;
      12'b000000000010: n1073 = n1072;
      12'b000000000001: n1073 = n1072;
      default: n1073 = n1072;
    endcase
  assign n1074 = m_u[116:104]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1075 = n1074;
      12'b010000000000: n1075 = n1074;
      12'b001000000000: n1075 = n1074;
      12'b000100000000: n1075 = n980;
      12'b000010000000: n1075 = n1074;
      12'b000001000000: n1075 = n1074;
      12'b000000100000: n1075 = n1074;
      12'b000000010000: n1075 = n1074;
      12'b000000001000: n1075 = n1074;
      12'b000000000100: n1075 = n1074;
      12'b000000000010: n1075 = n1074;
      12'b000000000001: n1075 = n1074;
      default: n1075 = n1074;
    endcase
  assign n1076 = m_u[129:117]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1077 = n1076;
      12'b010000000000: n1077 = n1076;
      12'b001000000000: n1077 = n1008;
      12'b000100000000: n1077 = n1076;
      12'b000010000000: n1077 = n1076;
      12'b000001000000: n1077 = n1076;
      12'b000000100000: n1077 = n1076;
      12'b000000010000: n1077 = n1076;
      12'b000000001000: n1077 = n1076;
      12'b000000000100: n1077 = n1076;
      12'b000000000010: n1077 = n1076;
      12'b000000000001: n1077 = n1076;
      default: n1077 = n1076;
    endcase
  assign n1078 = m_u[142:130]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1079 = n1078;
      12'b010000000000: n1079 = n1036;
      12'b001000000000: n1079 = n1078;
      12'b000100000000: n1079 = n1078;
      12'b000010000000: n1079 = n1078;
      12'b000001000000: n1079 = n1078;
      12'b000000100000: n1079 = n1078;
      12'b000000010000: n1079 = n1078;
      12'b000000001000: n1079 = n1078;
      12'b000000000100: n1079 = n1078;
      12'b000000000010: n1079 = n1078;
      12'b000000000001: n1079 = n1078;
      default: n1079 = n1078;
    endcase
  assign n1080 = m_x[12:0]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1081 = n1080;
      12'b010000000000: n1081 = n1080;
      12'b001000000000: n1081 = n1080;
      12'b000100000000: n1081 = n1080;
      12'b000010000000: n1081 = n1080;
      12'b000001000000: n1081 = n1080;
      12'b000000100000: n1081 = n1080;
      12'b000000010000: n1081 = n1080;
      12'b000000001000: n1081 = n827;
      12'b000000000100: n1081 = n1080;
      12'b000000000010: n1081 = n1080;
      12'b000000000001: n1081 = n1080;
      default: n1081 = n1080;
    endcase
  assign n1082 = m_x[25:13]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1083 = n1082;
      12'b010000000000: n1083 = n1082;
      12'b001000000000: n1083 = n1082;
      12'b000100000000: n1083 = n1082;
      12'b000010000000: n1083 = n1082;
      12'b000001000000: n1083 = n1082;
      12'b000000100000: n1083 = n1082;
      12'b000000010000: n1083 = n855;
      12'b000000001000: n1083 = n1082;
      12'b000000000100: n1083 = n1082;
      12'b000000000010: n1083 = n1082;
      12'b000000000001: n1083 = n1082;
      default: n1083 = n1082;
    endcase
  assign n1084 = m_x[38:26]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1085 = n1084;
      12'b010000000000: n1085 = n1084;
      12'b001000000000: n1085 = n1084;
      12'b000100000000: n1085 = n1084;
      12'b000010000000: n1085 = n1084;
      12'b000001000000: n1085 = n1084;
      12'b000000100000: n1085 = n883;
      12'b000000010000: n1085 = n1084;
      12'b000000001000: n1085 = n1084;
      12'b000000000100: n1085 = n1084;
      12'b000000000010: n1085 = n1084;
      12'b000000000001: n1085 = n1084;
      default: n1085 = n1084;
    endcase
  assign n1086 = m_x[51:39]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1087 = n1086;
      12'b010000000000: n1087 = n1086;
      12'b001000000000: n1087 = n1086;
      12'b000100000000: n1087 = n1086;
      12'b000010000000: n1087 = n1086;
      12'b000001000000: n1087 = n911;
      12'b000000100000: n1087 = n1086;
      12'b000000010000: n1087 = n1086;
      12'b000000001000: n1087 = n1086;
      12'b000000000100: n1087 = n1086;
      12'b000000000010: n1087 = n1086;
      12'b000000000001: n1087 = n1086;
      default: n1087 = n1086;
    endcase
  assign n1088 = m_x[64:52]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1089 = n1088;
      12'b010000000000: n1089 = n1088;
      12'b001000000000: n1089 = n1088;
      12'b000100000000: n1089 = n1088;
      12'b000010000000: n1089 = n939;
      12'b000001000000: n1089 = n1088;
      12'b000000100000: n1089 = n1088;
      12'b000000010000: n1089 = n1088;
      12'b000000001000: n1089 = n1088;
      12'b000000000100: n1089 = n1088;
      12'b000000000010: n1089 = n1088;
      12'b000000000001: n1089 = n1088;
      default: n1089 = n1088;
    endcase
  assign n1090 = m_x[77:65]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1091 = n1090;
      12'b010000000000: n1091 = n1090;
      12'b001000000000: n1091 = n1090;
      12'b000100000000: n1091 = n967;
      12'b000010000000: n1091 = n1090;
      12'b000001000000: n1091 = n1090;
      12'b000000100000: n1091 = n1090;
      12'b000000010000: n1091 = n1090;
      12'b000000001000: n1091 = n1090;
      12'b000000000100: n1091 = n1090;
      12'b000000000010: n1091 = n1090;
      12'b000000000001: n1091 = n1090;
      default: n1091 = n1090;
    endcase
  assign n1092 = m_x[90:78]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1093 = n1092;
      12'b010000000000: n1093 = n1092;
      12'b001000000000: n1093 = n995;
      12'b000100000000: n1093 = n1092;
      12'b000010000000: n1093 = n1092;
      12'b000001000000: n1093 = n1092;
      12'b000000100000: n1093 = n1092;
      12'b000000010000: n1093 = n1092;
      12'b000000001000: n1093 = n1092;
      12'b000000000100: n1093 = n1092;
      12'b000000000010: n1093 = n1092;
      12'b000000000001: n1093 = n1092;
      default: n1093 = n1092;
    endcase
  assign n1094 = m_x[103:91]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1095 = n1094;
      12'b010000000000: n1095 = n1023;
      12'b001000000000: n1095 = n1094;
      12'b000100000000: n1095 = n1094;
      12'b000010000000: n1095 = n1094;
      12'b000001000000: n1095 = n1094;
      12'b000000100000: n1095 = n1094;
      12'b000000010000: n1095 = n1094;
      12'b000000001000: n1095 = n1094;
      12'b000000000100: n1095 = n1094;
      12'b000000000010: n1095 = n1094;
      12'b000000000001: n1095 = n1094;
      default: n1095 = n1094;
    endcase
  assign n1096 = m_x[116:104]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1097 = n1051;
      12'b010000000000: n1097 = n1096;
      12'b001000000000: n1097 = n1096;
      12'b000100000000: n1097 = n1096;
      12'b000010000000: n1097 = n1096;
      12'b000001000000: n1097 = n1096;
      12'b000000100000: n1097 = n1096;
      12'b000000010000: n1097 = n1096;
      12'b000000001000: n1097 = n1096;
      12'b000000000100: n1097 = n1096;
      12'b000000000010: n1097 = n1096;
      12'b000000000001: n1097 = n1096;
      default: n1097 = n1096;
    endcase
  assign n1098 = m_x[129:117]; // extract
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1099 = n1052;
      12'b010000000000: n1099 = n1098;
      12'b001000000000: n1099 = n1098;
      12'b000100000000: n1099 = n1098;
      12'b000010000000: n1099 = n1098;
      12'b000001000000: n1099 = n1098;
      12'b000000100000: n1099 = n1098;
      12'b000000010000: n1099 = n1098;
      12'b000000001000: n1099 = n1098;
      12'b000000000100: n1099 = n1098;
      12'b000000000010: n1099 = n1098;
      12'b000000000001: n1099 = n1098;
      default: n1099 = n1098;
    endcase
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1100 = m_previous_energy;
      12'b010000000000: n1100 = m_previous_energy;
      12'b001000000000: n1100 = m_previous_energy;
      12'b000100000000: n1100 = m_previous_energy;
      12'b000010000000: n1100 = m_previous_energy;
      12'b000001000000: n1100 = m_previous_energy;
      12'b000000100000: n1100 = m_previous_energy;
      12'b000000010000: n1100 = m_previous_energy;
      12'b000000001000: n1100 = m_previous_energy;
      12'b000000000100: n1100 = m_previous_energy;
      12'b000000000010: n1100 = m_current_energy;
      12'b000000000001: n1100 = m_previous_energy;
      default: n1100 = m_previous_energy;
    endcase
  /* ../rtl/TMS5220.vhd:596:33  */
  always @*
    case (n1057)
      12'b100000000000: n1101 = n1054;
      12'b010000000000: n1101 = this_sample;
      12'b001000000000: n1101 = this_sample;
      12'b000100000000: n1101 = this_sample;
      12'b000010000000: n1101 = this_sample;
      12'b000001000000: n1101 = this_sample;
      12'b000000100000: n1101 = this_sample;
      12'b000000010000: n1101 = this_sample;
      12'b000000001000: n1101 = this_sample;
      12'b000000000100: n1101 = this_sample;
      12'b000000000010: n1101 = this_sample;
      12'b000000000001: n1101 = this_sample;
      default: n1101 = this_sample;
    endcase
  assign n1102 = {n1079, n1077, n1075, n1073, n1071, n1069, n1067, n1065, n1063, n1061, n1059};
  /* ../rtl/TMS5220.vhd:594:25  */
  assign n1103 = n774 ? n1102 : m_u;
  assign n1104 = {n1099, n1097, n1095, n1093, n1091, n1089, n1087, n1085, n1083, n1081};
  /* ../rtl/TMS5220.vhd:594:25  */
  assign n1105 = n774 ? n1104 : m_x;
  /* ../rtl/TMS5220.vhd:594:25  */
  assign n1106 = n774 ? n1100 : m_previous_energy;
  /* ../rtl/TMS5220.vhd:594:25  */
  assign n1107 = n774 ? n1101 : this_sample;
  /* ../rtl/TMS5220.vhd:590:25  */
  assign n1109 = m_rst ? 143'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 : n1103;
  /* ../rtl/TMS5220.vhd:590:25  */
  assign n1111 = m_rst ? 130'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 : n1105;
  /* ../rtl/TMS5220.vhd:590:25  */
  assign n1113 = m_rst ? 14'b00000000000000 : n1106;
  /* ../rtl/TMS5220.vhd:590:25  */
  assign n1114 = m_rst ? this_sample : n1107;
  /* ../rtl/TMS5220.vhd:643:59  */
  assign n1126 = ~m_wsn;
  /* ../rtl/TMS5220.vhd:643:48  */
  assign n1127 = n1126 & m_wsn_last;
  /* ../rtl/TMS5220.vhd:643:66  */
  assign n1128 = m_rsn & n1127;
  /* ../rtl/TMS5220.vhd:647:44  */
  assign n1129 = ~m_ddis;
  /* ../rtl/TMS5220.vhd:650:51  */
  assign n1130 = m_dbi[6:4]; // extract
  /* ../rtl/TMS5220.vhd:651:49  */
  assign n1132 = n1130 == 3'b000;
  /* ../rtl/TMS5220.vhd:652:49  */
  assign n1134 = n1130 == 3'b001;
  /* ../rtl/TMS5220.vhd:654:49  */
  assign n1136 = n1130 == 3'b010;
  /* ../rtl/TMS5220.vhd:655:49  */
  assign n1138 = n1130 == 3'b011;
  /* ../rtl/TMS5220.vhd:656:49  */
  assign n1140 = n1130 == 3'b100;
  /* ../rtl/TMS5220.vhd:657:49  */
  assign n1142 = n1130 == 3'b101;
  /* ../rtl/TMS5220.vhd:658:49  */
  assign n1144 = n1130 == 3'b110;
  /* ../rtl/TMS5220.vhd:660:49  */
  assign n1146 = n1130 == 3'b111;
  assign n1147 = {n1146, n1144, n1142, n1140, n1138, n1136, n1134, n1132};
  /* ../rtl/TMS5220.vhd:650:41  */
  always @*
    case (n1147)
      8'b10000000: n1150 = 1'b0;
      8'b01000000: n1150 = 1'b0;
      8'b00100000: n1150 = 1'b0;
      8'b00010000: n1150 = 1'b0;
      8'b00001000: n1150 = 1'b0;
      8'b00000100: n1150 = 1'b0;
      8'b00000010: n1150 = 1'b1;
      8'b00000001: n1150 = 1'b0;
      default: n1150 = 1'b0;
    endcase
  /* ../rtl/TMS5220.vhd:650:41  */
  always @*
    case (n1147)
      8'b10000000: n1153 = 1'b1;
      8'b01000000: n1153 = 1'b0;
      8'b00100000: n1153 = 1'b0;
      8'b00010000: n1153 = 1'b0;
      8'b00001000: n1153 = 1'b0;
      8'b00000100: n1153 = 1'b0;
      8'b00000010: n1153 = 1'b0;
      8'b00000001: n1153 = 1'b0;
      default: n1153 = 1'b0;
    endcase
  /* ../rtl/TMS5220.vhd:650:41  */
  always @*
    case (n1147)
      8'b10000000: n1156 = 1'b0;
      8'b01000000: n1156 = 1'b1;
      8'b00100000: n1156 = 1'b0;
      8'b00010000: n1156 = 1'b0;
      8'b00001000: n1156 = 1'b0;
      8'b00000100: n1156 = 1'b0;
      8'b00000010: n1156 = 1'b0;
      8'b00000001: n1156 = 1'b0;
      default: n1156 = 1'b0;
    endcase
  /* ../rtl/TMS5220.vhd:647:33  */
  assign n1158 = n1129 ? n1150 : 1'b0;
  /* ../rtl/TMS5220.vhd:647:33  */
  assign n1161 = n1129 ? n1153 : 1'b0;
  /* ../rtl/TMS5220.vhd:647:33  */
  assign n1164 = n1129 ? n1156 : 1'b0;
  /* ../rtl/TMS5220.vhd:642:17  */
  assign n1169 = n1128 & m_ena;
  /* ../rtl/TMS5220.vhd:642:17  */
  assign n1170 = n1128 & m_ena;
  /* ../rtl/TMS5220.vhd:642:17  */
  assign n1171 = n1128 & m_ena;
  /* ../rtl/TMS5220.vhd:675:75  */
  assign n1178 = ~m_talkd;
  /* ../rtl/TMS5220.vhd:675:64  */
  assign n1179 = n1178 & m_talkd_last;
  /* ../rtl/TMS5220.vhd:675:42  */
  assign n1180 = m_rst | n1179;
  /* ../rtl/TMS5220.vhd:677:25  */
  assign n1182 = m_sxt_cmd ? 1'b1 : m_ddis;
  /* ../rtl/TMS5220.vhd:675:25  */
  assign n1184 = n1180 ? 1'b0 : n1182;
  /* ../rtl/TMS5220.vhd:690:56  */
  assign n1192 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:690:56  */
  assign n1194 = n1192 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:690:46  */
  assign n1195 = n1194 & m_cyca;
  /* ../rtl/TMS5220.vhd:690:71  */
  assign n1196 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:690:71  */
  assign n1198 = n1196 == 32'b00000000000000000000000000001100;
  /* ../rtl/TMS5220.vhd:690:61  */
  assign n1199 = n1198 & n1195;
  /* ../rtl/TMS5220.vhd:690:86  */
  assign n1200 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:690:86  */
  assign n1202 = n1200 == 32'b00000000000000000000000000010011;
  /* ../rtl/TMS5220.vhd:690:77  */
  assign n1203 = n1202 & n1199;
  /* ../rtl/TMS5220.vhd:690:102  */
  assign n1204 = m_phi[2]; // extract
  /* ../rtl/TMS5220.vhd:690:106  */
  assign n1205 = ~n1204;
  /* ../rtl/TMS5220.vhd:690:92  */
  assign n1206 = n1205 & n1203;
  /* ../rtl/TMS5220.vhd:690:113  */
  assign n1207 = m_talkd & n1206;
  /* ../rtl/TMS5220.vhd:692:50  */
  assign n1208 = ~m_oldp;
  /* ../rtl/TMS5220.vhd:692:88  */
  assign n1209 = {25'b0, tmp_new_frame_pitch_idx};  //  uext
  /* ../rtl/TMS5220.vhd:692:88  */
  assign n1211 = n1209 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:692:57  */
  assign n1212 = n1211 & n1208;
  /* ../rtl/TMS5220.vhd:693:87  */
  assign n1213 = {25'b0, tmp_new_frame_pitch_idx};  //  uext
  /* ../rtl/TMS5220.vhd:693:87  */
  assign n1215 = n1213 != 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:693:57  */
  assign n1216 = n1215 & m_oldp;
  /* ../rtl/TMS5220.vhd:692:94  */
  assign n1217 = n1212 | n1216;
  /* ../rtl/TMS5220.vhd:694:87  */
  assign n1218 = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* ../rtl/TMS5220.vhd:694:87  */
  assign n1220 = n1218 != 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:694:57  */
  assign n1221 = n1220 & m_olde;
  /* ../rtl/TMS5220.vhd:693:94  */
  assign n1222 = n1217 | n1221;
  /* ../rtl/TMS5220.vhd:695:88  */
  assign n1223 = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* ../rtl/TMS5220.vhd:695:88  */
  assign n1225 = n1223 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:695:57  */
  assign n1226 = n1225 & m_oldp;
  /* ../rtl/TMS5220.vhd:694:94  */
  assign n1227 = n1222 | n1226;
  /* ../rtl/TMS5220.vhd:691:33  */
  assign n1230 = n1227 ? 1'b1 : 1'b0;
  /* ../rtl/TMS5220.vhd:690:25  */
  assign n1231 = n1207 ? n1230 : m_inhibit;
  /* ../rtl/TMS5220.vhd:688:25  */
  assign n1233 = m_rst ? 1'b1 : n1231;
  /* ../rtl/TMS5220.vhd:710:54  */
  assign n1239 = ~m_ddis;
  /* ../rtl/TMS5220.vhd:710:76  */
  assign n1241 = $unsigned(m_sxt_cmd) <= $unsigned(1'b1);
  /* ../rtl/TMS5220.vhd:710:61  */
  assign n1242 = n1241 & n1239;
  /* ../rtl/TMS5220.vhd:710:42  */
  assign n1243 = m_rst | n1242;
  /* ../rtl/TMS5220.vhd:711:64  */
  assign n1244 = ~m_wsn;
  /* ../rtl/TMS5220.vhd:711:53  */
  assign n1245 = n1244 & m_wsn_last;
  /* ../rtl/TMS5220.vhd:711:71  */
  assign n1246 = m_rsn & n1245;
  /* ../rtl/TMS5220.vhd:711:89  */
  assign n1247 = m_ddis & n1246;
  /* ../rtl/TMS5220.vhd:711:120  */
  assign n1248 = ~m_spen;
  /* ../rtl/TMS5220.vhd:711:108  */
  assign n1249 = n1248 & n1247;
  /* ../rtl/TMS5220.vhd:711:143  */
  assign n1250 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:711:143  */
  assign n1252 = $signed(n1250) > $signed(32'b00000000000000000000000001000000);
  /* ../rtl/TMS5220.vhd:711:127  */
  assign n1253 = n1252 & n1249;
  /* ../rtl/TMS5220.vhd:711:165  */
  assign n1254 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:711:165  */
  assign n1256 = $signed(n1254) < $signed(32'b00000000000000000000000001001001);
  /* ../rtl/TMS5220.vhd:711:149  */
  assign n1257 = n1256 & n1253;
  /* ../rtl/TMS5220.vhd:710:85  */
  assign n1258 = n1243 | n1257;
  /* ../rtl/TMS5220.vhd:710:25  */
  assign n1260 = n1258 ? 1'b1 : m_zpar;
  /* ../rtl/TMS5220.vhd:710:25  */
  assign n1262 = n1258 ? 1'b1 : m_uv_zpar;
  /* ../rtl/TMS5220.vhd:716:53  */
  assign n1263 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:716:53  */
  assign n1265 = n1263 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:716:43  */
  assign n1266 = n1265 & m_cyca;
  /* ../rtl/TMS5220.vhd:716:68  */
  assign n1267 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:716:68  */
  assign n1269 = n1267 == 32'b00000000000000000000000000001100;
  /* ../rtl/TMS5220.vhd:716:58  */
  assign n1270 = n1269 & n1266;
  /* ../rtl/TMS5220.vhd:716:83  */
  assign n1271 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:716:83  */
  assign n1273 = n1271 == 32'b00000000000000000000000000010011;
  /* ../rtl/TMS5220.vhd:716:74  */
  assign n1274 = n1273 & n1270;
  /* ../rtl/TMS5220.vhd:716:99  */
  assign n1275 = m_phi[2]; // extract
  /* ../rtl/TMS5220.vhd:716:103  */
  assign n1276 = ~n1275;
  /* ../rtl/TMS5220.vhd:716:89  */
  assign n1277 = n1276 & n1274;
  /* ../rtl/TMS5220.vhd:716:110  */
  assign n1278 = m_talkd & n1277;
  /* ../rtl/TMS5220.vhd:718:61  */
  assign n1279 = {25'b0, tmp_new_frame_pitch_idx};  //  uext
  /* ../rtl/TMS5220.vhd:718:61  */
  assign n1281 = n1279 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:718:96  */
  assign n1282 = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* ../rtl/TMS5220.vhd:718:96  */
  assign n1284 = n1282 != 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:718:66  */
  assign n1285 = n1284 & n1281;
  /* ../rtl/TMS5220.vhd:718:132  */
  assign n1286 = {28'b0, tmp_new_frame_energy_idx};  //  uext
  /* ../rtl/TMS5220.vhd:718:132  */
  assign n1288 = n1286 != 32'b00000000000000000000000000001111;
  /* ../rtl/TMS5220.vhd:718:102  */
  assign n1289 = n1288 & n1285;
  /* ../rtl/TMS5220.vhd:718:33  */
  assign n1292 = n1289 ? 1'b1 : 1'b0;
  /* ../rtl/TMS5220.vhd:716:25  */
  assign n1294 = n1278 ? 1'b0 : n1260;
  /* ../rtl/TMS5220.vhd:716:25  */
  assign n1295 = n1278 ? n1292 : n1262;
  /* ../rtl/TMS5220.vhd:735:54  */
  assign n1303 = ~m_ddis;
  /* ../rtl/TMS5220.vhd:735:76  */
  assign n1305 = $unsigned(m_sxt_cmd) <= $unsigned(1'b1);
  /* ../rtl/TMS5220.vhd:735:61  */
  assign n1306 = n1305 & n1303;
  /* ../rtl/TMS5220.vhd:735:42  */
  assign n1307 = m_rst | n1306;
  /* ../rtl/TMS5220.vhd:739:46  */
  assign n1308 = m_wsn_last & m_ddis;
  /* ../rtl/TMS5220.vhd:739:80  */
  assign n1309 = ~m_wsn;
  /* ../rtl/TMS5220.vhd:739:69  */
  assign n1310 = n1309 & n1308;
  /* ../rtl/TMS5220.vhd:739:87  */
  assign n1311 = m_rsn & n1310;
  /* ../rtl/TMS5220.vhd:739:121  */
  assign n1312 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:739:121  */
  assign n1314 = $signed(n1312) > $signed(32'b00000000000000000000000000000111);
  /* ../rtl/TMS5220.vhd:739:105  */
  assign n1315 = n1314 & n1311;
  /* ../rtl/TMS5220.vhd:740:50  */
  assign n1316 = m_dbi[0]; // extract
  /* ../rtl/TMS5220.vhd:740:59  */
  assign n1317 = m_dbi[1]; // extract
  /* ../rtl/TMS5220.vhd:740:53  */
  assign n1318 = {n1316, n1317};
  /* ../rtl/TMS5220.vhd:740:68  */
  assign n1319 = m_dbi[2]; // extract
  /* ../rtl/TMS5220.vhd:740:62  */
  assign n1320 = {n1318, n1319};
  /* ../rtl/TMS5220.vhd:740:77  */
  assign n1321 = m_dbi[3]; // extract
  /* ../rtl/TMS5220.vhd:740:71  */
  assign n1322 = {n1320, n1321};
  /* ../rtl/TMS5220.vhd:740:86  */
  assign n1323 = m_dbi[4]; // extract
  /* ../rtl/TMS5220.vhd:740:80  */
  assign n1324 = {n1322, n1323};
  /* ../rtl/TMS5220.vhd:740:95  */
  assign n1325 = m_dbi[5]; // extract
  /* ../rtl/TMS5220.vhd:740:89  */
  assign n1326 = {n1324, n1325};
  /* ../rtl/TMS5220.vhd:740:104  */
  assign n1327 = m_dbi[6]; // extract
  /* ../rtl/TMS5220.vhd:740:98  */
  assign n1328 = {n1326, n1327};
  /* ../rtl/TMS5220.vhd:740:113  */
  assign n1329 = m_dbi[7]; // extract
  /* ../rtl/TMS5220.vhd:740:107  */
  assign n1330 = {n1328, n1329};
  /* ../rtl/TMS5220.vhd:739:25  */
  assign n1332 = n1315 ? 1'b1 : m_wr_pending;
  /* ../rtl/TMS5220.vhd:739:25  */
  assign n1333 = n1315 ? n1330 : m_wr_reg;
  /* ../rtl/TMS5220.vhd:735:25  */
  assign n1335 = n1307 ? 8'b10000000 : m_fifo_ptr;
  /* ../rtl/TMS5220.vhd:735:25  */
  assign n1336 = n1307 ? m_wr_pending : n1332;
  /* ../rtl/TMS5220.vhd:735:25  */
  assign n1337 = n1307 ? m_wr_reg : n1333;
  /* ../rtl/TMS5220.vhd:735:25  */
  assign n1339 = n1307 ? 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 : m_fifo;
  /* ../rtl/TMS5220.vhd:744:54  */
  assign n1340 = ~m_ddis;
  /* ../rtl/TMS5220.vhd:744:76  */
  assign n1342 = $unsigned(m_sxt_cmd) <= $unsigned(1'b1);
  /* ../rtl/TMS5220.vhd:744:61  */
  assign n1343 = n1342 & n1340;
  /* ../rtl/TMS5220.vhd:744:42  */
  assign n1344 = m_rst | n1343;
  /* ../rtl/TMS5220.vhd:745:64  */
  assign n1345 = ~m_wsn;
  /* ../rtl/TMS5220.vhd:745:53  */
  assign n1346 = n1345 & m_wsn_last;
  /* ../rtl/TMS5220.vhd:745:71  */
  assign n1347 = m_rsn & n1346;
  /* ../rtl/TMS5220.vhd:745:89  */
  assign n1348 = m_ddis & n1347;
  /* ../rtl/TMS5220.vhd:745:120  */
  assign n1349 = ~m_spen;
  /* ../rtl/TMS5220.vhd:745:108  */
  assign n1350 = n1349 & n1348;
  /* ../rtl/TMS5220.vhd:745:143  */
  assign n1351 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:745:143  */
  assign n1353 = $signed(n1351) > $signed(32'b00000000000000000000000001000000);
  /* ../rtl/TMS5220.vhd:745:127  */
  assign n1354 = n1353 & n1350;
  /* ../rtl/TMS5220.vhd:745:165  */
  assign n1355 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:745:165  */
  assign n1357 = $signed(n1355) < $signed(32'b00000000000000000000000001001001);
  /* ../rtl/TMS5220.vhd:745:149  */
  assign n1358 = n1357 & n1354;
  /* ../rtl/TMS5220.vhd:744:85  */
  assign n1359 = n1344 | n1358;
  /* ../rtl/TMS5220.vhd:759:56  */
  assign n1360 = {29'b0, m_ic};  //  uext
  /* ../rtl/TMS5220.vhd:759:56  */
  assign n1362 = n1360 == 32'b00000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:759:46  */
  assign n1363 = n1362 & m_cyca;
  /* ../rtl/TMS5220.vhd:759:70  */
  assign n1364 = {27'b0, m_t};  //  uext
  /* ../rtl/TMS5220.vhd:759:70  */
  assign n1366 = n1364 == 32'b00000000000000000000000000010011;
  /* ../rtl/TMS5220.vhd:759:61  */
  assign n1367 = n1366 & n1363;
  /* ../rtl/TMS5220.vhd:759:86  */
  assign n1368 = m_phi[2]; // extract
  /* ../rtl/TMS5220.vhd:759:90  */
  assign n1369 = ~n1368;
  /* ../rtl/TMS5220.vhd:759:76  */
  assign n1370 = n1369 & n1367;
  /* ../rtl/TMS5220.vhd:759:97  */
  assign n1371 = m_talkd & n1370;
  /* ../rtl/TMS5220.vhd:763:64  */
  assign n1372 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:763:64  */
  assign n1374 = $signed(n1372) <= $signed(32'b00000000000000000000000001111100);
  /* ../rtl/TMS5220.vhd:764:82  */
  assign n1375 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:764:82  */
  assign n1377 = n1375 + 32'b00000000000000000000000000000100;
  /* ../rtl/TMS5220.vhd:764:71  */
  assign n1378 = n1377[7:0];  // trunc
  /* ../rtl/TMS5220.vhd:765:73  */
  assign n1379 = m_fifo[123:0]; // extract
  /* ../rtl/TMS5220.vhd:765:107  */
  assign n1381 = {n1379, 4'b0000};
  /* ../rtl/TMS5220.vhd:766:111  */
  assign n1382 = m_fifo[127:124]; // extract
  /* ../rtl/TMS5220.vhd:768:70  */
  assign n1384 = m_fifo[127:124]; // extract
  /* ../rtl/TMS5220.vhd:768:112  */
  assign n1386 = n1384 == 4'b0000;
  /* ../rtl/TMS5220.vhd:770:70  */
  assign n1387 = m_fifo[127:124]; // extract
  /* ../rtl/TMS5220.vhd:770:112  */
  assign n1389 = n1387 == 4'b1111;
  /* ../rtl/TMS5220.vhd:770:57  */
  assign n1391 = n1389 ? m_new_frame_voiced : 1'b1;
  /* ../rtl/TMS5220.vhd:770:57  */
  assign n1393 = n1389 ? m_new_frame_zero : 1'b0;
  /* ../rtl/TMS5220.vhd:770:57  */
  assign n1396 = n1389 ? 1'b1 : 1'b0;
  /* ../rtl/TMS5220.vhd:768:57  */
  assign n1397 = n1386 ? m_new_frame_voiced : n1391;
  /* ../rtl/TMS5220.vhd:768:57  */
  assign n1399 = n1386 ? 1'b1 : n1393;
  /* ../rtl/TMS5220.vhd:768:57  */
  assign n1400 = n1386 ? m_new_frame_stop : n1396;
  /* ../rtl/TMS5220.vhd:763:49  */
  assign n1401 = n1374 ? n1378 : n1335;
  /* ../rtl/TMS5220.vhd:763:49  */
  assign n1402 = n1374 ? n1382 : tmp_new_frame_energy_idx;
  /* ../rtl/TMS5220.vhd:763:49  */
  assign n1405 = n1374 ? 1'b0 : 1'b1;
  /* ../rtl/TMS5220.vhd:763:49  */
  assign n1406 = n1374 ? n1397 : m_new_frame_voiced;
  /* ../rtl/TMS5220.vhd:763:49  */
  assign n1407 = n1374 ? n1399 : m_new_frame_zero;
  /* ../rtl/TMS5220.vhd:763:49  */
  assign n1408 = n1374 ? n1400 : m_new_frame_stop;
  /* ../rtl/TMS5220.vhd:763:49  */
  assign n1409 = n1374 ? n1381 : n1339;
  /* ../rtl/TMS5220.vhd:762:41  */
  assign n1411 = m_pc == 4'b0000;
  /* ../rtl/TMS5220.vhd:781:71  */
  assign n1412 = ~m_new_frame_zero;
  /* ../rtl/TMS5220.vhd:781:100  */
  assign n1413 = ~m_new_frame_stop;
  /* ../rtl/TMS5220.vhd:781:78  */
  assign n1414 = n1413 & n1412;
  /* ../rtl/TMS5220.vhd:782:72  */
  assign n1415 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:782:72  */
  assign n1417 = $signed(n1415) <= $signed(32'b00000000000000000000000001111001);
  /* ../rtl/TMS5220.vhd:783:90  */
  assign n1418 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:783:90  */
  assign n1420 = n1418 + 32'b00000000000000000000000000000110;
  /* ../rtl/TMS5220.vhd:783:99  */
  assign n1422 = n1420 + 32'b00000000000000000000000000000001;
  /* ../rtl/TMS5220.vhd:783:79  */
  assign n1423 = n1422[7:0];  // trunc
  /* ../rtl/TMS5220.vhd:784:81  */
  assign n1424 = m_fifo[120:0]; // extract
  /* ../rtl/TMS5220.vhd:784:124  */
  assign n1426 = {n1424, 7'b0000000};
  /* ../rtl/TMS5220.vhd:785:93  */
  assign n1427 = m_fifo[127]; // extract
  /* ../rtl/TMS5220.vhd:786:118  */
  assign n1428 = m_fifo[126:121]; // extract
  /* ../rtl/TMS5220.vhd:786:92  */
  assign n1430 = {1'b0, n1428};  //  uext
  /* ../rtl/TMS5220.vhd:787:75  */
  assign n1431 = m_fifo[126:121]; // extract
  /* ../rtl/TMS5220.vhd:787:135  */
  assign n1433 = n1431 == 6'b000000;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1435 = n1451 ? 1'b0 : m_new_frame_voiced;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1437 = n1452 ? 1'b1 : m_new_frame_unvoiced;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1438 = n1447 ? n1423 : n1335;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1439 = n1448 ? n1430 : tmp_new_frame_pitch_idx;
  /* ../rtl/TMS5220.vhd:782:57  */
  assign n1442 = n1417 ? 1'b0 : 1'b1;
  /* ../rtl/TMS5220.vhd:782:57  */
  assign n1443 = n1433 & n1417;
  /* ../rtl/TMS5220.vhd:782:57  */
  assign n1444 = n1433 & n1417;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1445 = n1453 ? n1427 : m_new_frame_repeat;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1446 = n1454 ? n1426 : n1339;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1447 = n1417 & n1414;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1448 = n1417 & n1414;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1450 = n1414 ? n1442 : 1'b0;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1451 = n1443 & n1414;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1452 = n1444 & n1414;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1453 = n1417 & n1414;
  /* ../rtl/TMS5220.vhd:781:49  */
  assign n1454 = n1417 & n1414;
  /* ../rtl/TMS5220.vhd:780:41  */
  assign n1456 = m_pc == 4'b0001;
  /* ../rtl/TMS5220.vhd:797:73  */
  assign n1457 = ~m_new_frame_repeat;
  /* ../rtl/TMS5220.vhd:797:112  */
  assign n1458 = m_new_frame_voiced | m_new_frame_unvoiced;
  /* ../rtl/TMS5220.vhd:797:80  */
  assign n1459 = n1458 & n1457;
  /* ../rtl/TMS5220.vhd:798:72  */
  assign n1460 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:798:98  */
  assign n1461 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:798:98  */
  assign n1463 = n1461 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:798:98  */
  assign n1464 = n1463[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:798:85  */
  assign n1470 = {29'b0, n1955};  //  uext
  /* ../rtl/TMS5220.vhd:798:85  */
  assign n1472 = 32'b00000000000000000000000010000000 - n1470;
  /* ../rtl/TMS5220.vhd:798:72  */
  assign n1473 = $signed(n1460) <= $signed(n1472);
  /* ../rtl/TMS5220.vhd:799:90  */
  assign n1474 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:799:103  */
  assign n1475 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:799:103  */
  assign n1477 = n1475 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:799:103  */
  assign n1478 = n1477[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:799:90  */
  assign n1484 = {29'b0, n1958};  //  uext
  /* ../rtl/TMS5220.vhd:799:90  */
  assign n1485 = n1474 + n1484;
  /* ../rtl/TMS5220.vhd:799:79  */
  assign n1486 = n1485[7:0];  // trunc
  /* ../rtl/TMS5220.vhd:801:81  */
  assign n1487 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:801:81  */
  assign n1489 = n1487 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:801:81  */
  assign n1490 = n1489[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:803:97  */
  assign n1496 = m_fifo[122:0]; // extract
  /* ../rtl/TMS5220.vhd:803:126  */
  assign n1498 = {n1496, 5'b00000};
  /* ../rtl/TMS5220.vhd:804:105  */
  assign n1499 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:804:105  */
  assign n1501 = n1499 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:804:105  */
  assign n1502 = n1501[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:804:105  */
  assign n1504 = 4'b1001 - n1502;
  /* ../rtl/TMS5220.vhd:804:138  */
  assign n1506 = m_fifo[127:123]; // extract
  /* ../rtl/TMS5220.vhd:802:73  */
  assign n1510 = n1961 == 3'b101;
  /* ../rtl/TMS5220.vhd:806:97  */
  assign n1511 = m_fifo[123:0]; // extract
  /* ../rtl/TMS5220.vhd:806:126  */
  assign n1513 = {n1511, 4'b0000};
  /* ../rtl/TMS5220.vhd:807:105  */
  assign n1514 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:807:105  */
  assign n1516 = n1514 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:807:105  */
  assign n1517 = n1516[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:807:105  */
  assign n1519 = 4'b1001 - n1517;
  /* ../rtl/TMS5220.vhd:807:138  */
  assign n1521 = m_fifo[127:124]; // extract
  /* ../rtl/TMS5220.vhd:807:112  */
  assign n1523 = {1'b0, n1521};  //  uext
  /* ../rtl/TMS5220.vhd:805:73  */
  assign n1526 = n1961 == 3'b100;
  /* ../rtl/TMS5220.vhd:809:97  */
  assign n1527 = m_fifo[124:0]; // extract
  /* ../rtl/TMS5220.vhd:809:126  */
  assign n1529 = {n1527, 3'b000};
  /* ../rtl/TMS5220.vhd:810:105  */
  assign n1530 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:810:105  */
  assign n1532 = n1530 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:810:105  */
  assign n1533 = n1532[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:810:105  */
  assign n1535 = 4'b1001 - n1533;
  /* ../rtl/TMS5220.vhd:810:138  */
  assign n1537 = m_fifo[127:125]; // extract
  /* ../rtl/TMS5220.vhd:810:112  */
  assign n1539 = {2'b0, n1537};  //  uext
  assign n1541 = {n1526, n1510};
  /* ../rtl/TMS5220.vhd:801:65  */
  always @*
    case (n1541)
      2'b10: n1542 = n2223;
      2'b01: n1542 = n2176;
      default: n1542 = n2270;
    endcase
  /* ../rtl/TMS5220.vhd:801:65  */
  always @*
    case (n1541)
      2'b10: n1543 = n1513;
      2'b01: n1543 = n1498;
      default: n1543 = n1529;
    endcase
  /* ../rtl/TMS5220.vhd:797:49  */
  assign n1544 = n1550 ? n1486 : n1335;
  /* ../rtl/TMS5220.vhd:797:49  */
  assign n1545 = n1551 ? n1542 : tmp_new_frame_k_idx;
  /* ../rtl/TMS5220.vhd:798:57  */
  assign n1548 = n1473 ? 1'b0 : 1'b1;
  /* ../rtl/TMS5220.vhd:797:49  */
  assign n1549 = n1554 ? n1543 : n1339;
  /* ../rtl/TMS5220.vhd:797:49  */
  assign n1550 = n1473 & n1459;
  /* ../rtl/TMS5220.vhd:797:49  */
  assign n1551 = n1473 & n1459;
  /* ../rtl/TMS5220.vhd:797:49  */
  assign n1553 = n1459 ? n1548 : 1'b0;
  /* ../rtl/TMS5220.vhd:797:49  */
  assign n1554 = n1473 & n1459;
  /* ../rtl/TMS5220.vhd:796:41  */
  assign n1557 = $unsigned(m_pc) >= $unsigned(4'b0010);
  /* ../rtl/TMS5220.vhd:796:41  */
  assign n1558 = $unsigned(m_pc) <= $unsigned(4'b0101);
  /* ../rtl/TMS5220.vhd:796:41  */
  assign n1559 = n1557 & n1558;
  /* ../rtl/TMS5220.vhd:818:73  */
  assign n1560 = ~m_new_frame_repeat;
  /* ../rtl/TMS5220.vhd:818:80  */
  assign n1561 = m_new_frame_voiced & n1560;
  /* ../rtl/TMS5220.vhd:819:72  */
  assign n1562 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:819:98  */
  assign n1563 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:819:98  */
  assign n1565 = n1563 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:819:98  */
  assign n1566 = n1565[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:819:85  */
  assign n1572 = {29'b0, n1964};  //  uext
  /* ../rtl/TMS5220.vhd:819:85  */
  assign n1574 = 32'b00000000000000000000000010000000 - n1572;
  /* ../rtl/TMS5220.vhd:819:72  */
  assign n1575 = $signed(n1562) <= $signed(n1574);
  /* ../rtl/TMS5220.vhd:820:90  */
  assign n1576 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:820:103  */
  assign n1577 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:820:103  */
  assign n1579 = n1577 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:820:103  */
  assign n1580 = n1579[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:820:90  */
  assign n1586 = {29'b0, n1967};  //  uext
  /* ../rtl/TMS5220.vhd:820:90  */
  assign n1587 = n1576 + n1586;
  /* ../rtl/TMS5220.vhd:820:79  */
  assign n1588 = n1587[7:0];  // trunc
  /* ../rtl/TMS5220.vhd:822:81  */
  assign n1589 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:822:81  */
  assign n1591 = n1589 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:822:81  */
  assign n1592 = n1591[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:824:97  */
  assign n1598 = m_fifo[122:0]; // extract
  /* ../rtl/TMS5220.vhd:824:126  */
  assign n1600 = {n1598, 5'b00000};
  /* ../rtl/TMS5220.vhd:825:105  */
  assign n1601 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:825:105  */
  assign n1603 = n1601 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:825:105  */
  assign n1604 = n1603[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:825:105  */
  assign n1606 = 4'b1001 - n1604;
  /* ../rtl/TMS5220.vhd:825:138  */
  assign n1608 = m_fifo[127:123]; // extract
  /* ../rtl/TMS5220.vhd:823:73  */
  assign n1612 = n1970 == 3'b101;
  /* ../rtl/TMS5220.vhd:827:97  */
  assign n1613 = m_fifo[123:0]; // extract
  /* ../rtl/TMS5220.vhd:827:126  */
  assign n1615 = {n1613, 4'b0000};
  /* ../rtl/TMS5220.vhd:828:105  */
  assign n1616 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:828:105  */
  assign n1618 = n1616 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:828:105  */
  assign n1619 = n1618[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:828:105  */
  assign n1621 = 4'b1001 - n1619;
  /* ../rtl/TMS5220.vhd:828:138  */
  assign n1623 = m_fifo[127:124]; // extract
  /* ../rtl/TMS5220.vhd:828:112  */
  assign n1625 = {1'b0, n1623};  //  uext
  /* ../rtl/TMS5220.vhd:826:73  */
  assign n1628 = n1970 == 3'b100;
  /* ../rtl/TMS5220.vhd:830:97  */
  assign n1629 = m_fifo[124:0]; // extract
  /* ../rtl/TMS5220.vhd:830:126  */
  assign n1631 = {n1629, 3'b000};
  /* ../rtl/TMS5220.vhd:831:105  */
  assign n1632 = {28'b0, m_pc};  //  uext
  /* ../rtl/TMS5220.vhd:831:105  */
  assign n1634 = n1632 - 32'b00000000000000000000000000000010;
  /* ../rtl/TMS5220.vhd:831:105  */
  assign n1635 = n1634[3:0];  // trunc
  /* ../rtl/TMS5220.vhd:831:105  */
  assign n1637 = 4'b1001 - n1635;
  /* ../rtl/TMS5220.vhd:831:138  */
  assign n1639 = m_fifo[127:125]; // extract
  /* ../rtl/TMS5220.vhd:831:112  */
  assign n1641 = {2'b0, n1639};  //  uext
  assign n1643 = {n1628, n1612};
  /* ../rtl/TMS5220.vhd:822:65  */
  always @*
    case (n1643)
      2'b10: n1644 = n2364;
      2'b01: n1644 = n2317;
      default: n1644 = n2411;
    endcase
  /* ../rtl/TMS5220.vhd:822:65  */
  always @*
    case (n1643)
      2'b10: n1645 = n1615;
      2'b01: n1645 = n1600;
      default: n1645 = n1631;
    endcase
  /* ../rtl/TMS5220.vhd:818:49  */
  assign n1646 = n1652 ? n1588 : n1335;
  /* ../rtl/TMS5220.vhd:818:49  */
  assign n1647 = n1653 ? n1644 : tmp_new_frame_k_idx;
  /* ../rtl/TMS5220.vhd:819:57  */
  assign n1650 = n1575 ? 1'b0 : 1'b1;
  /* ../rtl/TMS5220.vhd:818:49  */
  assign n1651 = n1656 ? n1645 : n1339;
  /* ../rtl/TMS5220.vhd:818:49  */
  assign n1652 = n1575 & n1561;
  /* ../rtl/TMS5220.vhd:818:49  */
  assign n1653 = n1575 & n1561;
  /* ../rtl/TMS5220.vhd:818:49  */
  assign n1655 = n1561 ? n1650 : 1'b0;
  /* ../rtl/TMS5220.vhd:818:49  */
  assign n1656 = n1575 & n1561;
  /* ../rtl/TMS5220.vhd:817:41  */
  assign n1659 = $unsigned(m_pc) >= $unsigned(4'b0110);
  /* ../rtl/TMS5220.vhd:817:41  */
  assign n1660 = $unsigned(m_pc) <= $unsigned(4'b1011);
  /* ../rtl/TMS5220.vhd:817:41  */
  assign n1661 = n1659 & n1660;
  /* ../rtl/TMS5220.vhd:845:94  */
  assign n1662 = tmp_new_frame_k_idx[49:45]; // extract
  /* ../rtl/TMS5220.vhd:846:94  */
  assign n1663 = tmp_new_frame_k_idx[44:40]; // extract
  /* ../rtl/TMS5220.vhd:847:94  */
  assign n1664 = tmp_new_frame_k_idx[39:35]; // extract
  /* ../rtl/TMS5220.vhd:848:94  */
  assign n1665 = tmp_new_frame_k_idx[34:30]; // extract
  /* ../rtl/TMS5220.vhd:849:94  */
  assign n1666 = tmp_new_frame_k_idx[29:25]; // extract
  /* ../rtl/TMS5220.vhd:850:94  */
  assign n1667 = tmp_new_frame_k_idx[24:20]; // extract
  /* ../rtl/TMS5220.vhd:851:94  */
  assign n1668 = tmp_new_frame_k_idx[19:15]; // extract
  /* ../rtl/TMS5220.vhd:852:94  */
  assign n1669 = tmp_new_frame_k_idx[14:10]; // extract
  /* ../rtl/TMS5220.vhd:853:94  */
  assign n1670 = tmp_new_frame_k_idx[9:5]; // extract
  /* ../rtl/TMS5220.vhd:854:94  */
  assign n1671 = tmp_new_frame_k_idx[4:0]; // extract
  /* ../rtl/TMS5220.vhd:838:41  */
  assign n1673 = m_pc == 4'b1100;
  assign n1674 = {n1673, n1661, n1559, n1456, n1411};
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1675 = n1335;
      5'b01000: n1675 = n1646;
      5'b00100: n1675 = n1544;
      5'b00010: n1675 = n1438;
      5'b00001: n1675 = n1401;
      default: n1675 = n1335;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1676 = tmp_new_frame_energy_idx;
      5'b01000: n1676 = m_new_frame_energy_idx;
      5'b00100: n1676 = m_new_frame_energy_idx;
      5'b00010: n1676 = m_new_frame_energy_idx;
      5'b00001: n1676 = m_new_frame_energy_idx;
      default: n1676 = m_new_frame_energy_idx;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1677 = tmp_new_frame_pitch_idx;
      5'b01000: n1677 = m_new_frame_pitch_idx;
      5'b00100: n1677 = m_new_frame_pitch_idx;
      5'b00010: n1677 = m_new_frame_pitch_idx;
      5'b00001: n1677 = m_new_frame_pitch_idx;
      default: n1677 = m_new_frame_pitch_idx;
    endcase
  assign n1678 = m_new_frame_k_idx[4:0]; // extract
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1679 = n1671;
      5'b01000: n1679 = n1678;
      5'b00100: n1679 = n1678;
      5'b00010: n1679 = n1678;
      5'b00001: n1679 = n1678;
      default: n1679 = n1678;
    endcase
  assign n1680 = m_new_frame_k_idx[9:5]; // extract
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1681 = n1670;
      5'b01000: n1681 = n1680;
      5'b00100: n1681 = n1680;
      5'b00010: n1681 = n1680;
      5'b00001: n1681 = n1680;
      default: n1681 = n1680;
    endcase
  assign n1682 = m_new_frame_k_idx[14:10]; // extract
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1683 = n1669;
      5'b01000: n1683 = n1682;
      5'b00100: n1683 = n1682;
      5'b00010: n1683 = n1682;
      5'b00001: n1683 = n1682;
      default: n1683 = n1682;
    endcase
  assign n1684 = m_new_frame_k_idx[19:15]; // extract
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1685 = n1668;
      5'b01000: n1685 = n1684;
      5'b00100: n1685 = n1684;
      5'b00010: n1685 = n1684;
      5'b00001: n1685 = n1684;
      default: n1685 = n1684;
    endcase
  assign n1686 = m_new_frame_k_idx[24:20]; // extract
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1687 = n1667;
      5'b01000: n1687 = n1686;
      5'b00100: n1687 = n1686;
      5'b00010: n1687 = n1686;
      5'b00001: n1687 = n1686;
      default: n1687 = n1686;
    endcase
  assign n1688 = m_new_frame_k_idx[29:25]; // extract
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1689 = n1666;
      5'b01000: n1689 = n1688;
      5'b00100: n1689 = n1688;
      5'b00010: n1689 = n1688;
      5'b00001: n1689 = n1688;
      default: n1689 = n1688;
    endcase
  assign n1690 = m_new_frame_k_idx[34:30]; // extract
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1691 = n1665;
      5'b01000: n1691 = n1690;
      5'b00100: n1691 = n1690;
      5'b00010: n1691 = n1690;
      5'b00001: n1691 = n1690;
      default: n1691 = n1690;
    endcase
  assign n1692 = m_new_frame_k_idx[39:35]; // extract
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1693 = n1664;
      5'b01000: n1693 = n1692;
      5'b00100: n1693 = n1692;
      5'b00010: n1693 = n1692;
      5'b00001: n1693 = n1692;
      default: n1693 = n1692;
    endcase
  assign n1694 = m_new_frame_k_idx[44:40]; // extract
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1695 = n1663;
      5'b01000: n1695 = n1694;
      5'b00100: n1695 = n1694;
      5'b00010: n1695 = n1694;
      5'b00001: n1695 = n1694;
      default: n1695 = n1694;
    endcase
  assign n1696 = m_new_frame_k_idx[49:45]; // extract
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1697 = n1662;
      5'b01000: n1697 = n1696;
      5'b00100: n1697 = n1696;
      5'b00010: n1697 = n1696;
      5'b00001: n1697 = n1696;
      default: n1697 = n1696;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1698 = tmp_new_frame_energy_idx;
      5'b01000: n1698 = tmp_new_frame_energy_idx;
      5'b00100: n1698 = tmp_new_frame_energy_idx;
      5'b00010: n1698 = tmp_new_frame_energy_idx;
      5'b00001: n1698 = n1402;
      default: n1698 = tmp_new_frame_energy_idx;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1699 = tmp_new_frame_pitch_idx;
      5'b01000: n1699 = tmp_new_frame_pitch_idx;
      5'b00100: n1699 = tmp_new_frame_pitch_idx;
      5'b00010: n1699 = n1439;
      5'b00001: n1699 = tmp_new_frame_pitch_idx;
      default: n1699 = tmp_new_frame_pitch_idx;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1700 = tmp_new_frame_k_idx;
      5'b01000: n1700 = n1647;
      5'b00100: n1700 = n1545;
      5'b00010: n1700 = tmp_new_frame_k_idx;
      5'b00001: n1700 = tmp_new_frame_k_idx;
      default: n1700 = tmp_new_frame_k_idx;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1702 = 1'b0;
      5'b01000: n1702 = n1655;
      5'b00100: n1702 = n1553;
      5'b00010: n1702 = n1450;
      5'b00001: n1702 = n1405;
      default: n1702 = 1'b0;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1704 = 1'b0;
      5'b01000: n1704 = m_new_frame_voiced;
      5'b00100: n1704 = m_new_frame_voiced;
      5'b00010: n1704 = n1435;
      5'b00001: n1704 = n1406;
      default: n1704 = m_new_frame_voiced;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1706 = 1'b0;
      5'b01000: n1706 = m_new_frame_unvoiced;
      5'b00100: n1706 = m_new_frame_unvoiced;
      5'b00010: n1706 = n1437;
      5'b00001: n1706 = m_new_frame_unvoiced;
      default: n1706 = m_new_frame_unvoiced;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1707 = m_new_frame_repeat;
      5'b01000: n1707 = m_new_frame_repeat;
      5'b00100: n1707 = m_new_frame_repeat;
      5'b00010: n1707 = n1445;
      5'b00001: n1707 = m_new_frame_repeat;
      default: n1707 = m_new_frame_repeat;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1709 = 1'b0;
      5'b01000: n1709 = m_new_frame_zero;
      5'b00100: n1709 = m_new_frame_zero;
      5'b00010: n1709 = m_new_frame_zero;
      5'b00001: n1709 = n1407;
      default: n1709 = m_new_frame_zero;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1711 = 1'b0;
      5'b01000: n1711 = m_new_frame_stop;
      5'b00100: n1711 = m_new_frame_stop;
      5'b00010: n1711 = m_new_frame_stop;
      5'b00001: n1711 = n1408;
      default: n1711 = m_new_frame_stop;
    endcase
  /* ../rtl/TMS5220.vhd:761:33  */
  always @*
    case (n1674)
      5'b10000: n1712 = n1339;
      5'b01000: n1712 = n1651;
      5'b00100: n1712 = n1549;
      5'b00010: n1712 = n1446;
      5'b00001: n1712 = n1409;
      default: n1712 = n1339;
    endcase
  /* ../rtl/TMS5220.vhd:860:39  */
  assign n1719 = m_fifo_ptr[6:0];  // trunc
  /* ../rtl/TMS5220.vhd:860:39  */
  assign n1721 = n1719 + 7'b1111000;
  /* ../rtl/TMS5220.vhd:861:58  */
  assign n1724 = {24'b0, m_fifo_ptr};  //  uext
  /* ../rtl/TMS5220.vhd:861:58  */
  assign n1726 = n1724 - 32'b00000000000000000000000000001000;
  /* ../rtl/TMS5220.vhd:861:47  */
  assign n1727 = n1726[7:0];  // trunc
  /* ../rtl/TMS5220.vhd:858:25  */
  assign n1728 = m_wr_pending ? n1727 : n1335;
  /* ../rtl/TMS5220.vhd:858:25  */
  assign n1730 = m_wr_pending ? 1'b0 : n1336;
  /* ../rtl/TMS5220.vhd:858:25  */
  assign n1731 = m_wr_pending ? n3269 : n1339;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1732 = n1371 ? n1675 : n1728;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1733 = n1371 ? n1676 : m_new_frame_energy_idx;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1734 = n1371 ? n1677 : m_new_frame_pitch_idx;
  assign n1735 = {n1697, n1695, n1693, n1691, n1689, n1687, n1685, n1683, n1681, n1679};
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1736 = n1371 ? n1735 : m_new_frame_k_idx;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1737 = n1371 ? n1698 : tmp_new_frame_energy_idx;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1738 = n1371 ? n1699 : tmp_new_frame_pitch_idx;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1739 = n1371 ? n1700 : tmp_new_frame_k_idx;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1741 = n1371 ? n1702 : 1'b0;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1742 = n1371 ? n1336 : n1730;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1743 = n1371 ? n1704 : m_new_frame_voiced;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1744 = n1371 ? n1706 : m_new_frame_unvoiced;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1745 = n1371 ? n1707 : m_new_frame_repeat;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1746 = n1371 ? n1709 : m_new_frame_zero;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1747 = n1371 ? n1711 : m_new_frame_stop;
  /* ../rtl/TMS5220.vhd:759:25  */
  assign n1748 = n1371 ? n1712 : n1731;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1749 = n1359 ? n1335 : n1732;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1751 = n1359 ? 4'b0000 : n1733;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1753 = n1359 ? 7'b0000000 : n1734;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1755 = n1359 ? 50'b00000000000000000000011110111101111001110011100111 : n1736;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1756 = n1359 ? tmp_new_frame_energy_idx : n1737;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1757 = n1359 ? tmp_new_frame_pitch_idx : n1738;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1759 = n1359 ? 50'b00000000000000000000011110111101111001110011100111 : n1739;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1761 = n1359 ? 1'b0 : n1741;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1763 = n1359 ? n1336 : n1742;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1764 = n1359 ? m_new_frame_voiced : n1743;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1765 = n1359 ? m_new_frame_unvoiced : n1744;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1766 = n1359 ? m_new_frame_repeat : n1745;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1768 = n1359 ? 1'b0 : n1746;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1770 = n1359 ? 1'b0 : n1747;
  /* ../rtl/TMS5220.vhd:744:25  */
  assign n1771 = n1359 ? n1339 : n1748;
  /* ../rtl/TMS5220.vhd:277:17  */
  assign n1807 = n168 ? n150 : m_ic;
  /* ../rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1808 <= n1807;
  initial
    n1808 = 3'b000;
  /* ../rtl/TMS5220.vhd:277:17  */
  assign n1809 = n169 ? n162 : m_pc;
  /* ../rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1810 <= n1809;
  initial
    n1810 = 4'b0000;
  /* ../rtl/TMS5220.vhd:277:17  */
  assign n1811 = n170 ? n123 : m_t;
  /* ../rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1812 <= n1811;
  initial
    n1812 = 5'b00001;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1813 = m_ena ? n1749 : m_fifo_ptr;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1814 <= n1813;
  initial
    n1814 = 8'b00000000;
  /* ../rtl/TMS5220.vhd:409:17  */
  assign n1815 = n339 ? n335 : m_pitch_count;
  /* ../rtl/TMS5220.vhd:409:17  */
  always @(posedge m_clk)
    n1816 <= n1815;
  initial
    n1816 = 9'b000000000;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1817 = m_ena ? n1751 : m_new_frame_energy_idx;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1818 <= n1817;
  initial
    n1818 = 4'b0000;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1819 = m_ena ? n1753 : m_new_frame_pitch_idx;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1820 <= n1819;
  initial
    n1820 = 7'b0000000;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1821 = m_ena ? n1755 : m_new_frame_k_idx;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1822 <= n1821;
  initial
    n1822 = 50'b00000000000000000000011110111101111001110011100111;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1823 = m_ena ? n1756 : tmp_new_frame_energy_idx;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1824 <= n1823;
  initial
    n1824 = 4'b0000;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1825 = m_ena ? n1757 : tmp_new_frame_pitch_idx;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1826 <= n1825;
  initial
    n1826 = 7'b0000000;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1827 = m_ena ? n1759 : tmp_new_frame_k_idx;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1828 <= n1827;
  initial
    n1828 = 50'b00000000000000000000011110111101111001110011100111;
  /* ../rtl/TMS5220.vhd:588:17  */
  assign n1829 = m_ena ? n1109 : m_u;
  /* ../rtl/TMS5220.vhd:588:17  */
  always @(posedge m_clk)
    n1830 <= n1829;
  initial
    n1830 = 143'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:588:17  */
  assign n1831 = m_ena ? n1111 : m_x;
  /* ../rtl/TMS5220.vhd:588:17  */
  always @(posedge m_clk)
    n1832 <= n1831;
  initial
    n1832 = 130'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:277:17  */
  assign n1833 = n171 ? n131 : m_cyca;
  /* ../rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1834 <= n1833;
  initial
    n1834 = 1'b1;
  /* ../rtl/TMS5220.vhd:672:17  */
  assign n1835 = m_ena ? n1184 : m_ddis;
  /* ../rtl/TMS5220.vhd:672:17  */
  always @(posedge m_clk)
    n1836 <= n1835;
  initial
    n1836 = 1'b0;
  /* ../rtl/TMS5220.vhd:494:17  */
  assign n1837 = m_ena ? n477 : m_olde;
  /* ../rtl/TMS5220.vhd:494:17  */
  always @(posedge m_clk)
    n1838 <= n1837;
  initial
    n1838 = 1'b0;
  /* ../rtl/TMS5220.vhd:494:17  */
  assign n1839 = m_ena ? n479 : m_oldp;
  /* ../rtl/TMS5220.vhd:494:17  */
  always @(posedge m_clk)
    n1840 <= n1839;
  initial
    n1840 = 1'b0;
  /* ../rtl/TMS5220.vhd:433:17  */
  assign n1841 = n366 ? n355 : m_rdb_clr;
  /* ../rtl/TMS5220.vhd:433:17  */
  always @(posedge m_clk)
    n1842 <= n1841;
  initial
    n1842 = 1'b0;
  /* ../rtl/TMS5220.vhd:641:17  */
  assign n1843 = n1169 ? n1158 : m_rdb_cmd;
  /* ../rtl/TMS5220.vhd:641:17  */
  always @(posedge m_clk)
    n1844 <= n1843;
  initial
    n1844 = 1'b0;
  /* ../rtl/TMS5220.vhd:359:17  */
  assign n1845 = m_ena ? n232 : m_rdb_flag;
  /* ../rtl/TMS5220.vhd:359:17  */
  always @(posedge m_clk)
    n1846 <= n1845;
  initial
    n1846 = 1'b0;
  /* ../rtl/TMS5220.vhd:641:17  */
  assign n1847 = n1170 ? n1161 : m_rst_cmd;
  /* ../rtl/TMS5220.vhd:641:17  */
  always @(posedge m_clk)
    n1848 <= n1847;
  initial
    n1848 = 1'b0;
  /* ../rtl/TMS5220.vhd:641:17  */
  assign n1849 = n1171 ? n1164 : m_sxt_cmd;
  /* ../rtl/TMS5220.vhd:641:17  */
  always @(posedge m_clk)
    n1850 <= n1849;
  initial
    n1850 = 1'b0;
  /* ../rtl/TMS5220.vhd:433:17  */
  assign n1851 = m_ena ? m_rsn : m_rsn_last;
  /* ../rtl/TMS5220.vhd:433:17  */
  always @(posedge m_clk)
    n1852 <= n1851;
  initial
    n1852 = 1'b0;
  /* ../rtl/TMS5220.vhd:478:17  */
  assign n1853 = m_ena ? n432 : m_spen;
  /* ../rtl/TMS5220.vhd:478:17  */
  always @(posedge m_clk)
    n1854 <= n1853;
  initial
    n1854 = 1'b0;
  /* ../rtl/TMS5220.vhd:327:17  */
  assign n1855 = n195 ? n204 : m_t11;
  /* ../rtl/TMS5220.vhd:327:17  */
  always @(negedge m_clk)
    n1856 <= n1855;
  initial
    n1856 = 1'b0;
  /* ../rtl/TMS5220.vhd:519:17  */
  assign n1857 = m_ena ? n520 : m_talk;
  /* ../rtl/TMS5220.vhd:519:17  */
  always @(posedge m_clk)
    n1858 <= n1857;
  initial
    n1858 = 1'b0;
  /* ../rtl/TMS5220.vhd:372:17  */
  assign n1859 = m_ena ? m_talk : m_talk_last;
  /* ../rtl/TMS5220.vhd:372:17  */
  always @(posedge m_clk)
    n1860 <= n1859;
  initial
    n1860 = 1'b0;
  /* ../rtl/TMS5220.vhd:519:17  */
  assign n1861 = m_ena ? n522 : m_talkd;
  /* ../rtl/TMS5220.vhd:519:17  */
  always @(posedge m_clk)
    n1862 <= n1861;
  initial
    n1862 = 1'b0;
  /* ../rtl/TMS5220.vhd:672:17  */
  assign n1863 = m_ena ? m_talkd : m_talkd_last;
  /* ../rtl/TMS5220.vhd:672:17  */
  always @(posedge m_clk)
    n1864 <= n1863;
  initial
    n1864 = 1'b0;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1865 = m_ena ? n1761 : m_uf;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1866 <= n1865;
  initial
    n1866 = 1'b0;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1867 = m_ena ? m_wsn : m_wsn_last;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1868 <= n1867;
  initial
    n1868 = 1'b0;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1869 = m_ena ? n1763 : m_wr_pending;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1870 <= n1869;
  initial
    n1870 = 1'b0;
  /* ../rtl/TMS5220.vhd:372:17  */
  assign n1871 = m_ena ? m_buffer_empty : m_buffer_empty_last;
  /* ../rtl/TMS5220.vhd:372:17  */
  always @(posedge m_clk)
    n1872 <= n1871;
  initial
    n1872 = 1'b0;
  /* ../rtl/TMS5220.vhd:372:17  */
  assign n1873 = m_ena ? m_buffer_low : m_buffer_low_last;
  /* ../rtl/TMS5220.vhd:372:17  */
  always @(posedge m_clk)
    n1874 <= n1873;
  initial
    n1874 = 1'b0;
  /* ../rtl/TMS5220.vhd:277:17  */
  assign n1875 = n172 ? m_cyca : m_cycb;
  /* ../rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1876 <= n1875;
  initial
    n1876 = 1'b0;
  /* ../rtl/TMS5220.vhd:686:17  */
  assign n1877 = m_ena ? n1233 : m_inhibit;
  /* ../rtl/TMS5220.vhd:686:17  */
  always @(posedge m_clk)
    n1878 <= n1877;
  initial
    n1878 = 1'b0;
  /* ../rtl/TMS5220.vhd:346:17  */
  assign n1879 = m_ena ? n222 : m_io_ready;
  /* ../rtl/TMS5220.vhd:346:17  */
  always @(posedge m_clk)
    n1880 <= n1879;
  initial
    n1880 = 1'b0;
  /* ../rtl/TMS5220.vhd:372:17  */
  assign n1881 = m_ena ? n250 : m_irq_pin;
  /* ../rtl/TMS5220.vhd:372:17  */
  always @(posedge m_clk)
    n1882 <= n1881;
  initial
    n1882 = 1'b0;
  /* ../rtl/TMS5220.vhd:433:17  */
  assign n1883 = m_ena ? n363 : m_irq_pin_clr;
  /* ../rtl/TMS5220.vhd:433:17  */
  always @(posedge m_clk)
    n1884 <= n1883;
  initial
    n1884 = 1'b0;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1885 = m_ena ? n1764 : m_new_frame_voiced;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1886 <= n1885;
  initial
    n1886 = 1'b0;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1887 = m_ena ? n1765 : m_new_frame_unvoiced;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1888 <= n1887;
  initial
    n1888 = 1'b0;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1889 = m_ena ? n1766 : m_new_frame_repeat;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1890 <= n1889;
  initial
    n1890 = 1'b0;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1891 = m_ena ? n1768 : m_new_frame_zero;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1892 <= n1891;
  initial
    n1892 = 1'b0;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1893 = m_ena ? n1770 : m_new_frame_stop;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1894 <= n1893;
  initial
    n1894 = 1'b0;
  /* ../rtl/TMS5220.vhd:409:17  */
  assign n1895 = n340 ? n316 : m_pitch_zero;
  /* ../rtl/TMS5220.vhd:409:17  */
  always @(posedge m_clk)
    n1896 <= n1895;
  initial
    n1896 = 1'b0;
  /* ../rtl/TMS5220.vhd:708:17  */
  assign n1897 = m_ena ? n1294 : m_zpar;
  /* ../rtl/TMS5220.vhd:708:17  */
  always @(posedge m_clk)
    n1898 <= n1897;
  initial
    n1898 = 1'b0;
  /* ../rtl/TMS5220.vhd:708:17  */
  assign n1899 = m_ena ? n1295 : m_uv_zpar;
  /* ../rtl/TMS5220.vhd:708:17  */
  always @(posedge m_clk)
    n1900 <= n1899;
  initial
    n1900 = 1'b0;
  /* ../rtl/TMS5220.vhd:277:17  */
  assign n1901 = m_ena ? n112 : phictr;
  /* ../rtl/TMS5220.vhd:277:17  */
  always @(posedge m_clk)
    n1902 <= n1901;
  initial
    n1902 = 2'b00;
  /* ../rtl/TMS5220.vhd:277:17  */
  assign n1903 = {n190, n186, n183, n181};
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1904 = m_ena ? n1337 : m_wr_reg;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1905 <= n1904;
  initial
    n1905 = 8'b00000000;
  /* ../rtl/TMS5220.vhd:433:17  */
  assign n1906 = n369 ? n360 : m_dbo;
  /* ../rtl/TMS5220.vhd:433:17  */
  always @(posedge m_clk)
    n1907 <= n1906;
  initial
    n1907 = 8'b00000000;
  /* ../rtl/TMS5220.vhd:327:17  */
  assign n1908 = n195 ? n205 : m_shift;
  /* ../rtl/TMS5220.vhd:327:17  */
  always @(negedge m_clk)
    n1909 <= n1908;
  initial
    n1909 = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:392:17  */
  assign n1910 = m_ena ? n276 : m_rng;
  /* ../rtl/TMS5220.vhd:392:17  */
  always @(posedge m_clk)
    n1911 <= n1910;
  initial
    n1911 = 13'b1111111111111;
  /* ../rtl/TMS5220.vhd:454:17  */
  assign n1912 = n401 ? n399 : m_excitation_data;
  /* ../rtl/TMS5220.vhd:454:17  */
  always @(posedge m_clk)
    n1913 <= n1912;
  initial
    n1913 = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:588:17  */
  assign n1914 = m_ena ? n1113 : m_previous_energy;
  /* ../rtl/TMS5220.vhd:588:17  */
  always @(posedge m_clk)
    n1915 <= n1914;
  initial
    n1915 = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:542:17  */
  assign n1916 = m_ena ? n759 : m_current_energy;
  /* ../rtl/TMS5220.vhd:542:17  */
  always @(posedge m_clk)
    n1917 <= n1916;
  initial
    n1917 = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:542:17  */
  assign n1918 = m_ena ? n761 : m_current_pitch;
  /* ../rtl/TMS5220.vhd:542:17  */
  always @(posedge m_clk)
    n1919 <= n1918;
  initial
    n1919 = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:588:17  */
  assign n1920 = m_ena ? n1114 : this_sample;
  /* ../rtl/TMS5220.vhd:588:17  */
  always @(posedge m_clk)
    n1921 <= n1920;
  initial
    n1921 = 14'b00000000000000;
  /* ../rtl/TMS5220.vhd:542:17  */
  assign n1922 = m_ena ? n762 : m_current_k;
  /* ../rtl/TMS5220.vhd:542:17  */
  always @(posedge m_clk)
    n1923 <= n1922;
  initial
    n1923 = 100'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n1924 = m_ena ? n1771 : m_fifo;
  /* ../rtl/TMS5220.vhd:730:17  */
  always @(posedge m_clk)
    n1925 <= n1924;
  initial
    n1925 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /* ../rtl/TMS5220.vhd:468:81  */
  reg [6:0] n1926[51:0] ; // memory
  initial begin
    n1926[51] = 7'b0000000;
    n1926[50] = 7'b0000000;
    n1926[49] = 7'b0000000;
    n1926[48] = 7'b0000000;
    n1926[47] = 7'b0000000;
    n1926[46] = 7'b0000000;
    n1926[45] = 7'b0000000;
    n1926[44] = 7'b0000000;
    n1926[43] = 7'b0000000;
    n1926[42] = 7'b0000000;
    n1926[41] = 7'b0000000;
    n1926[40] = 7'b0000000;
    n1926[39] = 7'b0000000;
    n1926[38] = 7'b0000000;
    n1926[37] = 7'b0000000;
    n1926[36] = 7'b0000000;
    n1926[35] = 7'b0000000;
    n1926[34] = 7'b0000000;
    n1926[33] = 7'b0000000;
    n1926[32] = 7'b0000000;
    n1926[31] = 7'b0000000;
    n1926[30] = 7'b0000000;
    n1926[29] = 7'b0000000;
    n1926[28] = 7'b0000000;
    n1926[27] = 7'b0000000;
    n1926[26] = 7'b0000000;
    n1926[25] = 7'b0000000;
    n1926[24] = 7'b0000000;
    n1926[23] = 7'b0000000;
    n1926[22] = 7'b0000000;
    n1926[21] = 7'b0000000;
    n1926[20] = 7'b0011101;
    n1926[19] = 7'b0011111;
    n1926[18] = 7'b0100101;
    n1926[17] = 7'b0011010;
    n1926[16] = 7'b0110111;
    n1926[15] = 7'b0010011;
    n1926[14] = 7'b0111011;
    n1926[13] = 7'b0110010;
    n1926[12] = 7'b0011010;
    n1926[11] = 7'b1000100;
    n1926[10] = 7'b1001100;
    n1926[9] = 7'b0100110;
    n1926[8] = 7'b0100101;
    n1926[7] = 7'b1010000;
    n1926[6] = 7'b1110001;
    n1926[5] = 7'b1101100;
    n1926[4] = 7'b1001100;
    n1926[3] = 7'b0101000;
    n1926[2] = 7'b0001111;
    n1926[1] = 7'b0000011;
    n1926[0] = 7'b0000000;
    end
  assign n1928 = n1926[n390];
  /* ../rtl/TMS5220.vhd:468:81  */
  /* ../rtl/TMS5220.vhd:555:102  */
  reg [6:0] n1929[15:0] ; // memory
  initial begin
    n1929[15] = 7'b0000000;
    n1929[14] = 7'b1110010;
    n1929[13] = 7'b1010101;
    n1929[12] = 7'b0111111;
    n1929[11] = 7'b0101111;
    n1929[10] = 7'b0100001;
    n1929[9] = 7'b0010111;
    n1929[8] = 7'b0010000;
    n1929[7] = 7'b0001011;
    n1929[6] = 7'b0001000;
    n1929[5] = 7'b0000110;
    n1929[4] = 7'b0000100;
    n1929[3] = 7'b0000011;
    n1929[2] = 7'b0000010;
    n1929[1] = 7'b0000001;
    n1929[0] = 7'b0000000;
    end
  assign n1931 = n1929[m_new_frame_energy_idx];
  /* ../rtl/TMS5220.vhd:555:102  */
  /* ../rtl/TMS5220.vhd:555:163  */
  reg [1:0] n1932[7:0] ; // memory
  initial begin
    n1932[7] = 2'b01;
    n1932[6] = 2'b01;
    n1932[5] = 2'b10;
    n1932[4] = 2'b10;
    n1932[3] = 2'b11;
    n1932[2] = 2'b11;
    n1932[1] = 2'b11;
    n1932[0] = 2'b00;
    end
  assign n1934 = n1932[m_ic];
  /* ../rtl/TMS5220.vhd:555:163  */
  /* ../rtl/TMS5220.vhd:562:101  */
  reg [7:0] n1935[63:0] ; // memory
  initial begin
    n1935[63] = 8'b10011111;
    n1935[62] = 8'b10011001;
    n1935[61] = 8'b10010100;
    n1935[60] = 8'b10001110;
    n1935[59] = 8'b10001001;
    n1935[58] = 8'b10000100;
    n1935[57] = 8'b01111111;
    n1935[56] = 8'b01111010;
    n1935[55] = 8'b01110110;
    n1935[54] = 8'b01110010;
    n1935[53] = 8'b01101101;
    n1935[52] = 8'b01101001;
    n1935[51] = 8'b01100101;
    n1935[50] = 8'b01100010;
    n1935[49] = 8'b01011110;
    n1935[48] = 8'b01011011;
    n1935[47] = 8'b01010110;
    n1935[46] = 8'b01010100;
    n1935[45] = 8'b01010000;
    n1935[44] = 8'b01001110;
    n1935[43] = 8'b01001100;
    n1935[42] = 8'b01001000;
    n1935[41] = 8'b01000110;
    n1935[40] = 8'b01000100;
    n1935[39] = 8'b01000001;
    n1935[38] = 8'b00111110;
    n1935[37] = 8'b00111100;
    n1935[36] = 8'b00111010;
    n1935[35] = 8'b00111000;
    n1935[34] = 8'b00110101;
    n1935[33] = 8'b00110100;
    n1935[32] = 8'b00110010;
    n1935[31] = 8'b00110000;
    n1935[30] = 8'b00101110;
    n1935[29] = 8'b00101100;
    n1935[28] = 8'b00101010;
    n1935[27] = 8'b00101001;
    n1935[26] = 8'b00101000;
    n1935[25] = 8'b00100111;
    n1935[24] = 8'b00100110;
    n1935[23] = 8'b00100101;
    n1935[22] = 8'b00100100;
    n1935[21] = 8'b00100011;
    n1935[20] = 8'b00100010;
    n1935[19] = 8'b00100001;
    n1935[18] = 8'b00100000;
    n1935[17] = 8'b00011111;
    n1935[16] = 8'b00011110;
    n1935[15] = 8'b00011101;
    n1935[14] = 8'b00011100;
    n1935[13] = 8'b00011011;
    n1935[12] = 8'b00011010;
    n1935[11] = 8'b00011001;
    n1935[10] = 8'b00011000;
    n1935[9] = 8'b00010111;
    n1935[8] = 8'b00010110;
    n1935[7] = 8'b00010101;
    n1935[6] = 8'b00010100;
    n1935[5] = 8'b00010011;
    n1935[4] = 8'b00010010;
    n1935[3] = 8'b00010001;
    n1935[2] = 8'b00010000;
    n1935[1] = 8'b00001111;
    n1935[0] = 8'b00000000;
    end
  assign n1937 = n1935[n574];
  /* ../rtl/TMS5220.vhd:562:101  */
  /* ../rtl/TMS5220.vhd:562:161  */
  reg [1:0] n1938[7:0] ; // memory
  initial begin
    n1938[7] = 2'b01;
    n1938[6] = 2'b01;
    n1938[5] = 2'b10;
    n1938[4] = 2'b10;
    n1938[3] = 2'b11;
    n1938[2] = 2'b11;
    n1938[1] = 2'b11;
    n1938[0] = 2'b00;
    end
  assign n1940 = n1938[m_ic];
  /* ../rtl/TMS5220.vhd:562:161  */
  /* ../rtl/TMS5220.vhd:562:160  */
  reg [9:0] n1941[319:0] ; // memory
  initial begin
    n1941[319] = 10'b1000001011;
    n1941[318] = 10'b1000001110;
    n1941[317] = 10'b1000001111;
    n1941[316] = 10'b1000010001;
    n1941[315] = 10'b1000010011;
    n1941[314] = 10'b1000010101;
    n1941[313] = 10'b1000011000;
    n1941[312] = 10'b1000011110;
    n1941[311] = 10'b1000100010;
    n1941[310] = 10'b1000100110;
    n1941[309] = 10'b1000101011;
    n1941[308] = 10'b1000110000;
    n1941[307] = 10'b1000110101;
    n1941[306] = 10'b1000111100;
    n1941[305] = 10'b1001000011;
    n1941[304] = 10'b1001001011;
    n1941[303] = 10'b1001100100;
    n1941[302] = 10'b1010000100;
    n1941[301] = 10'b1010101101;
    n1941[300] = 10'b1011100000;
    n1941[299] = 10'b1100011101;
    n1941[298] = 10'b1101100010;
    n1941[297] = 10'b1110101111;
    n1941[296] = 10'b1111111111;
    n1941[295] = 10'b0001010000;
    n1941[294] = 10'b0010011101;
    n1941[293] = 10'b0011100010;
    n1941[292] = 10'b0100011111;
    n1941[291] = 10'b0101010001;
    n1941[290] = 10'b0101111011;
    n1941[289] = 10'b0110011011;
    n1941[288] = 10'b0110110100;
    n1941[287] = 10'b1010111000;
    n1941[286] = 10'b1011010001;
    n1941[285] = 10'b1011101110;
    n1941[284] = 10'b1100001100;
    n1941[283] = 10'b1100101101;
    n1941[282] = 10'b1101010001;
    n1941[281] = 10'b1101110110;
    n1941[280] = 10'b1110011101;
    n1941[279] = 10'b1111000101;
    n1941[278] = 10'b1111101110;
    n1941[277] = 10'b0000011000;
    n1941[276] = 10'b0001000000;
    n1941[275] = 10'b0001101001;
    n1941[274] = 10'b0010001111;
    n1941[273] = 10'b0010110100;
    n1941[272] = 10'b0011010111;
    n1941[271] = 10'b0011111000;
    n1941[270] = 10'b0100010110;
    n1941[269] = 10'b0100110010;
    n1941[268] = 10'b0101001011;
    n1941[267] = 10'b0101100010;
    n1941[266] = 10'b0101110110;
    n1941[265] = 10'b0110001000;
    n1941[264] = 10'b0110011000;
    n1941[263] = 10'b0110100110;
    n1941[262] = 10'b0110110011;
    n1941[261] = 10'b0110111101;
    n1941[260] = 10'b0111000111;
    n1941[259] = 10'b0111001111;
    n1941[258] = 10'b0111010110;
    n1941[257] = 10'b0111011100;
    n1941[256] = 10'b0111111010;
    n1941[255] = 10'b1001000111;
    n1941[254] = 10'b1001111101;
    n1941[253] = 10'b1010110011;
    n1941[252] = 10'b1011101001;
    n1941[251] = 10'b1100011111;
    n1941[250] = 10'b1101010101;
    n1941[249] = 10'b1110001011;
    n1941[248] = 10'b1111000001;
    n1941[247] = 10'b1111110111;
    n1941[246] = 10'b0000101101;
    n1941[245] = 10'b0001100010;
    n1941[244] = 10'b0010011000;
    n1941[243] = 10'b0011001110;
    n1941[242] = 10'b0100000100;
    n1941[241] = 10'b0100111010;
    n1941[240] = 10'b0101110000;
    n1941[239] = 10'b0000000000;
    n1941[238] = 10'b0000000000;
    n1941[237] = 10'b0000000000;
    n1941[236] = 10'b0000000000;
    n1941[235] = 10'b0000000000;
    n1941[234] = 10'b0000000000;
    n1941[233] = 10'b0000000000;
    n1941[232] = 10'b0000000000;
    n1941[231] = 10'b0000000000;
    n1941[230] = 10'b0000000000;
    n1941[229] = 10'b0000000000;
    n1941[228] = 10'b0000000000;
    n1941[227] = 10'b0000000000;
    n1941[226] = 10'b0000000000;
    n1941[225] = 10'b0000000000;
    n1941[224] = 10'b0000000000;
    n1941[223] = 10'b1010111000;
    n1941[222] = 10'b1011101111;
    n1941[221] = 10'b1100100111;
    n1941[220] = 10'b1101011111;
    n1941[219] = 10'b1110010110;
    n1941[218] = 10'b1111001110;
    n1941[217] = 10'b0000000101;
    n1941[216] = 10'b0000111101;
    n1941[215] = 10'b0001110100;
    n1941[214] = 10'b0010101100;
    n1941[213] = 10'b0011100100;
    n1941[212] = 10'b0100011011;
    n1941[211] = 10'b0101010011;
    n1941[210] = 10'b0110001010;
    n1941[209] = 10'b0111000010;
    n1941[208] = 10'b0111111010;
    n1941[207] = 10'b0000000000;
    n1941[206] = 10'b0000000000;
    n1941[205] = 10'b0000000000;
    n1941[204] = 10'b0000000000;
    n1941[203] = 10'b0000000000;
    n1941[202] = 10'b0000000000;
    n1941[201] = 10'b0000000000;
    n1941[200] = 10'b0000000000;
    n1941[199] = 10'b0000000000;
    n1941[198] = 10'b0000000000;
    n1941[197] = 10'b0000000000;
    n1941[196] = 10'b0000000000;
    n1941[195] = 10'b0000000000;
    n1941[194] = 10'b0000000000;
    n1941[193] = 10'b0000000000;
    n1941[192] = 10'b0000000000;
    n1941[191] = 10'b1010111000;
    n1941[190] = 10'b1011100110;
    n1941[189] = 10'b1100010101;
    n1941[188] = 10'b1101000011;
    n1941[187] = 10'b1101110010;
    n1941[186] = 10'b1110100000;
    n1941[185] = 10'b1111001110;
    n1941[184] = 10'b1111111101;
    n1941[183] = 10'b0000101011;
    n1941[182] = 10'b0001011010;
    n1941[181] = 10'b0010001000;
    n1941[180] = 10'b0010110110;
    n1941[179] = 10'b0011100101;
    n1941[178] = 10'b0100010011;
    n1941[177] = 10'b0101000010;
    n1941[176] = 10'b0101110000;
    n1941[175] = 10'b0000000000;
    n1941[174] = 10'b0000000000;
    n1941[173] = 10'b0000000000;
    n1941[172] = 10'b0000000000;
    n1941[171] = 10'b0000000000;
    n1941[170] = 10'b0000000000;
    n1941[169] = 10'b0000000000;
    n1941[168] = 10'b0000000000;
    n1941[167] = 10'b0000000000;
    n1941[166] = 10'b0000000000;
    n1941[165] = 10'b0000000000;
    n1941[164] = 10'b0000000000;
    n1941[163] = 10'b0000000000;
    n1941[162] = 10'b0000000000;
    n1941[161] = 10'b0000000000;
    n1941[160] = 10'b0000000000;
    n1941[159] = 10'b1100000000;
    n1941[158] = 10'b1100101100;
    n1941[157] = 10'b1101011000;
    n1941[156] = 10'b1110000101;
    n1941[155] = 10'b1110110001;
    n1941[154] = 10'b1111011101;
    n1941[153] = 10'b0000001010;
    n1941[152] = 10'b0000110110;
    n1941[151] = 10'b0001100010;
    n1941[150] = 10'b0010001111;
    n1941[149] = 10'b0010111011;
    n1941[148] = 10'b0011101000;
    n1941[147] = 10'b0100010100;
    n1941[146] = 10'b0101000000;
    n1941[145] = 10'b0101101101;
    n1941[144] = 10'b0110011001;
    n1941[143] = 10'b0000000000;
    n1941[142] = 10'b0000000000;
    n1941[141] = 10'b0000000000;
    n1941[140] = 10'b0000000000;
    n1941[139] = 10'b0000000000;
    n1941[138] = 10'b0000000000;
    n1941[137] = 10'b0000000000;
    n1941[136] = 10'b0000000000;
    n1941[135] = 10'b0000000000;
    n1941[134] = 10'b0000000000;
    n1941[133] = 10'b0000000000;
    n1941[132] = 10'b0000000000;
    n1941[131] = 10'b0000000000;
    n1941[130] = 10'b0000000000;
    n1941[129] = 10'b0000000000;
    n1941[128] = 10'b0000000000;
    n1941[127] = 10'b1011001100;
    n1941[126] = 10'b1011111100;
    n1941[125] = 10'b1100101100;
    n1941[124] = 10'b1101011100;
    n1941[123] = 10'b1110001011;
    n1941[122] = 10'b1110111011;
    n1941[121] = 10'b1111101011;
    n1941[120] = 10'b0000011011;
    n1941[119] = 10'b0001001011;
    n1941[118] = 10'b0001111010;
    n1941[117] = 10'b0010101010;
    n1941[116] = 10'b0011011010;
    n1941[115] = 10'b0100001010;
    n1941[114] = 10'b0100111010;
    n1941[113] = 10'b0101101001;
    n1941[112] = 10'b0110011001;
    n1941[111] = 10'b0000000000;
    n1941[110] = 10'b0000000000;
    n1941[109] = 10'b0000000000;
    n1941[108] = 10'b0000000000;
    n1941[107] = 10'b0000000000;
    n1941[106] = 10'b0000000000;
    n1941[105] = 10'b0000000000;
    n1941[104] = 10'b0000000000;
    n1941[103] = 10'b0000000000;
    n1941[102] = 10'b0000000000;
    n1941[101] = 10'b0000000000;
    n1941[100] = 10'b0000000000;
    n1941[99] = 10'b0000000000;
    n1941[98] = 10'b0000000000;
    n1941[97] = 10'b0000000000;
    n1941[96] = 10'b0000000000;
    n1941[95] = 10'b1100000000;
    n1941[94] = 10'b1101011111;
    n1941[93] = 10'b1110111110;
    n1941[92] = 10'b0000011101;
    n1941[91] = 10'b0001111100;
    n1941[90] = 10'b0011011011;
    n1941[89] = 10'b0100111010;
    n1941[88] = 10'b0110011001;
    n1941[87] = 10'b0000000000;
    n1941[86] = 10'b0000000000;
    n1941[85] = 10'b0000000000;
    n1941[84] = 10'b0000000000;
    n1941[83] = 10'b0000000000;
    n1941[82] = 10'b0000000000;
    n1941[81] = 10'b0000000000;
    n1941[80] = 10'b0000000000;
    n1941[79] = 10'b0000000000;
    n1941[78] = 10'b0000000000;
    n1941[77] = 10'b0000000000;
    n1941[76] = 10'b0000000000;
    n1941[75] = 10'b0000000000;
    n1941[74] = 10'b0000000000;
    n1941[73] = 10'b0000000000;
    n1941[72] = 10'b0000000000;
    n1941[71] = 10'b0000000000;
    n1941[70] = 10'b0000000000;
    n1941[69] = 10'b0000000000;
    n1941[68] = 10'b0000000000;
    n1941[67] = 10'b0000000000;
    n1941[66] = 10'b0000000000;
    n1941[65] = 10'b0000000000;
    n1941[64] = 10'b0000000000;
    n1941[63] = 10'b1100000000;
    n1941[62] = 10'b1101010000;
    n1941[61] = 10'b1110100000;
    n1941[60] = 10'b1111110001;
    n1941[59] = 10'b0001000001;
    n1941[58] = 10'b0010010010;
    n1941[57] = 10'b0011100010;
    n1941[56] = 10'b0100110011;
    n1941[55] = 10'b0000000000;
    n1941[54] = 10'b0000000000;
    n1941[53] = 10'b0000000000;
    n1941[52] = 10'b0000000000;
    n1941[51] = 10'b0000000000;
    n1941[50] = 10'b0000000000;
    n1941[49] = 10'b0000000000;
    n1941[48] = 10'b0000000000;
    n1941[47] = 10'b0000000000;
    n1941[46] = 10'b0000000000;
    n1941[45] = 10'b0000000000;
    n1941[44] = 10'b0000000000;
    n1941[43] = 10'b0000000000;
    n1941[42] = 10'b0000000000;
    n1941[41] = 10'b0000000000;
    n1941[40] = 10'b0000000000;
    n1941[39] = 10'b0000000000;
    n1941[38] = 10'b0000000000;
    n1941[37] = 10'b0000000000;
    n1941[36] = 10'b0000000000;
    n1941[35] = 10'b0000000000;
    n1941[34] = 10'b0000000000;
    n1941[33] = 10'b0000000000;
    n1941[32] = 10'b0000000000;
    n1941[31] = 10'b1100110011;
    n1941[30] = 10'b1101111100;
    n1941[29] = 10'b1111000101;
    n1941[28] = 10'b0000001110;
    n1941[27] = 10'b0001010111;
    n1941[26] = 10'b0010100000;
    n1941[25] = 10'b0011101010;
    n1941[24] = 10'b0100110011;
    n1941[23] = 10'b0000000000;
    n1941[22] = 10'b0000000000;
    n1941[21] = 10'b0000000000;
    n1941[20] = 10'b0000000000;
    n1941[19] = 10'b0000000000;
    n1941[18] = 10'b0000000000;
    n1941[17] = 10'b0000000000;
    n1941[16] = 10'b0000000000;
    n1941[15] = 10'b0000000000;
    n1941[14] = 10'b0000000000;
    n1941[13] = 10'b0000000000;
    n1941[12] = 10'b0000000000;
    n1941[11] = 10'b0000000000;
    n1941[10] = 10'b0000000000;
    n1941[9] = 10'b0000000000;
    n1941[8] = 10'b0000000000;
    n1941[7] = 10'b0000000000;
    n1941[6] = 10'b0000000000;
    n1941[5] = 10'b0000000000;
    n1941[4] = 10'b0000000000;
    n1941[3] = 10'b0000000000;
    n1941[2] = 10'b0000000000;
    n1941[1] = 10'b0000000000;
    n1941[0] = 10'b0000000000;
    end
  assign n1943 = n1941[n1942];
  /* ../rtl/TMS5220.vhd:562:100  */
  assign n1942 = {n636, n629};
  /* ../rtl/TMS5220.vhd:567:125  */
  /* ../rtl/TMS5220.vhd:567:178  */
  reg [1:0] n1944[7:0] ; // memory
  initial begin
    n1944[7] = 2'b01;
    n1944[6] = 2'b01;
    n1944[5] = 2'b10;
    n1944[4] = 2'b10;
    n1944[3] = 2'b11;
    n1944[2] = 2'b11;
    n1944[1] = 2'b11;
    n1944[0] = 2'b00;
    end
  assign n1946 = n1944[m_ic];
  /* ../rtl/TMS5220.vhd:567:178  */
  /* ../rtl/TMS5220.vhd:567:177  */
  reg [9:0] n1947[319:0] ; // memory
  initial begin
    n1947[319] = 10'b1000001011;
    n1947[318] = 10'b1000001110;
    n1947[317] = 10'b1000001111;
    n1947[316] = 10'b1000010001;
    n1947[315] = 10'b1000010011;
    n1947[314] = 10'b1000010101;
    n1947[313] = 10'b1000011000;
    n1947[312] = 10'b1000011110;
    n1947[311] = 10'b1000100010;
    n1947[310] = 10'b1000100110;
    n1947[309] = 10'b1000101011;
    n1947[308] = 10'b1000110000;
    n1947[307] = 10'b1000110101;
    n1947[306] = 10'b1000111100;
    n1947[305] = 10'b1001000011;
    n1947[304] = 10'b1001001011;
    n1947[303] = 10'b1001100100;
    n1947[302] = 10'b1010000100;
    n1947[301] = 10'b1010101101;
    n1947[300] = 10'b1011100000;
    n1947[299] = 10'b1100011101;
    n1947[298] = 10'b1101100010;
    n1947[297] = 10'b1110101111;
    n1947[296] = 10'b1111111111;
    n1947[295] = 10'b0001010000;
    n1947[294] = 10'b0010011101;
    n1947[293] = 10'b0011100010;
    n1947[292] = 10'b0100011111;
    n1947[291] = 10'b0101010001;
    n1947[290] = 10'b0101111011;
    n1947[289] = 10'b0110011011;
    n1947[288] = 10'b0110110100;
    n1947[287] = 10'b1010111000;
    n1947[286] = 10'b1011010001;
    n1947[285] = 10'b1011101110;
    n1947[284] = 10'b1100001100;
    n1947[283] = 10'b1100101101;
    n1947[282] = 10'b1101010001;
    n1947[281] = 10'b1101110110;
    n1947[280] = 10'b1110011101;
    n1947[279] = 10'b1111000101;
    n1947[278] = 10'b1111101110;
    n1947[277] = 10'b0000011000;
    n1947[276] = 10'b0001000000;
    n1947[275] = 10'b0001101001;
    n1947[274] = 10'b0010001111;
    n1947[273] = 10'b0010110100;
    n1947[272] = 10'b0011010111;
    n1947[271] = 10'b0011111000;
    n1947[270] = 10'b0100010110;
    n1947[269] = 10'b0100110010;
    n1947[268] = 10'b0101001011;
    n1947[267] = 10'b0101100010;
    n1947[266] = 10'b0101110110;
    n1947[265] = 10'b0110001000;
    n1947[264] = 10'b0110011000;
    n1947[263] = 10'b0110100110;
    n1947[262] = 10'b0110110011;
    n1947[261] = 10'b0110111101;
    n1947[260] = 10'b0111000111;
    n1947[259] = 10'b0111001111;
    n1947[258] = 10'b0111010110;
    n1947[257] = 10'b0111011100;
    n1947[256] = 10'b0111111010;
    n1947[255] = 10'b1001000111;
    n1947[254] = 10'b1001111101;
    n1947[253] = 10'b1010110011;
    n1947[252] = 10'b1011101001;
    n1947[251] = 10'b1100011111;
    n1947[250] = 10'b1101010101;
    n1947[249] = 10'b1110001011;
    n1947[248] = 10'b1111000001;
    n1947[247] = 10'b1111110111;
    n1947[246] = 10'b0000101101;
    n1947[245] = 10'b0001100010;
    n1947[244] = 10'b0010011000;
    n1947[243] = 10'b0011001110;
    n1947[242] = 10'b0100000100;
    n1947[241] = 10'b0100111010;
    n1947[240] = 10'b0101110000;
    n1947[239] = 10'b0000000000;
    n1947[238] = 10'b0000000000;
    n1947[237] = 10'b0000000000;
    n1947[236] = 10'b0000000000;
    n1947[235] = 10'b0000000000;
    n1947[234] = 10'b0000000000;
    n1947[233] = 10'b0000000000;
    n1947[232] = 10'b0000000000;
    n1947[231] = 10'b0000000000;
    n1947[230] = 10'b0000000000;
    n1947[229] = 10'b0000000000;
    n1947[228] = 10'b0000000000;
    n1947[227] = 10'b0000000000;
    n1947[226] = 10'b0000000000;
    n1947[225] = 10'b0000000000;
    n1947[224] = 10'b0000000000;
    n1947[223] = 10'b1010111000;
    n1947[222] = 10'b1011101111;
    n1947[221] = 10'b1100100111;
    n1947[220] = 10'b1101011111;
    n1947[219] = 10'b1110010110;
    n1947[218] = 10'b1111001110;
    n1947[217] = 10'b0000000101;
    n1947[216] = 10'b0000111101;
    n1947[215] = 10'b0001110100;
    n1947[214] = 10'b0010101100;
    n1947[213] = 10'b0011100100;
    n1947[212] = 10'b0100011011;
    n1947[211] = 10'b0101010011;
    n1947[210] = 10'b0110001010;
    n1947[209] = 10'b0111000010;
    n1947[208] = 10'b0111111010;
    n1947[207] = 10'b0000000000;
    n1947[206] = 10'b0000000000;
    n1947[205] = 10'b0000000000;
    n1947[204] = 10'b0000000000;
    n1947[203] = 10'b0000000000;
    n1947[202] = 10'b0000000000;
    n1947[201] = 10'b0000000000;
    n1947[200] = 10'b0000000000;
    n1947[199] = 10'b0000000000;
    n1947[198] = 10'b0000000000;
    n1947[197] = 10'b0000000000;
    n1947[196] = 10'b0000000000;
    n1947[195] = 10'b0000000000;
    n1947[194] = 10'b0000000000;
    n1947[193] = 10'b0000000000;
    n1947[192] = 10'b0000000000;
    n1947[191] = 10'b1010111000;
    n1947[190] = 10'b1011100110;
    n1947[189] = 10'b1100010101;
    n1947[188] = 10'b1101000011;
    n1947[187] = 10'b1101110010;
    n1947[186] = 10'b1110100000;
    n1947[185] = 10'b1111001110;
    n1947[184] = 10'b1111111101;
    n1947[183] = 10'b0000101011;
    n1947[182] = 10'b0001011010;
    n1947[181] = 10'b0010001000;
    n1947[180] = 10'b0010110110;
    n1947[179] = 10'b0011100101;
    n1947[178] = 10'b0100010011;
    n1947[177] = 10'b0101000010;
    n1947[176] = 10'b0101110000;
    n1947[175] = 10'b0000000000;
    n1947[174] = 10'b0000000000;
    n1947[173] = 10'b0000000000;
    n1947[172] = 10'b0000000000;
    n1947[171] = 10'b0000000000;
    n1947[170] = 10'b0000000000;
    n1947[169] = 10'b0000000000;
    n1947[168] = 10'b0000000000;
    n1947[167] = 10'b0000000000;
    n1947[166] = 10'b0000000000;
    n1947[165] = 10'b0000000000;
    n1947[164] = 10'b0000000000;
    n1947[163] = 10'b0000000000;
    n1947[162] = 10'b0000000000;
    n1947[161] = 10'b0000000000;
    n1947[160] = 10'b0000000000;
    n1947[159] = 10'b1100000000;
    n1947[158] = 10'b1100101100;
    n1947[157] = 10'b1101011000;
    n1947[156] = 10'b1110000101;
    n1947[155] = 10'b1110110001;
    n1947[154] = 10'b1111011101;
    n1947[153] = 10'b0000001010;
    n1947[152] = 10'b0000110110;
    n1947[151] = 10'b0001100010;
    n1947[150] = 10'b0010001111;
    n1947[149] = 10'b0010111011;
    n1947[148] = 10'b0011101000;
    n1947[147] = 10'b0100010100;
    n1947[146] = 10'b0101000000;
    n1947[145] = 10'b0101101101;
    n1947[144] = 10'b0110011001;
    n1947[143] = 10'b0000000000;
    n1947[142] = 10'b0000000000;
    n1947[141] = 10'b0000000000;
    n1947[140] = 10'b0000000000;
    n1947[139] = 10'b0000000000;
    n1947[138] = 10'b0000000000;
    n1947[137] = 10'b0000000000;
    n1947[136] = 10'b0000000000;
    n1947[135] = 10'b0000000000;
    n1947[134] = 10'b0000000000;
    n1947[133] = 10'b0000000000;
    n1947[132] = 10'b0000000000;
    n1947[131] = 10'b0000000000;
    n1947[130] = 10'b0000000000;
    n1947[129] = 10'b0000000000;
    n1947[128] = 10'b0000000000;
    n1947[127] = 10'b1011001100;
    n1947[126] = 10'b1011111100;
    n1947[125] = 10'b1100101100;
    n1947[124] = 10'b1101011100;
    n1947[123] = 10'b1110001011;
    n1947[122] = 10'b1110111011;
    n1947[121] = 10'b1111101011;
    n1947[120] = 10'b0000011011;
    n1947[119] = 10'b0001001011;
    n1947[118] = 10'b0001111010;
    n1947[117] = 10'b0010101010;
    n1947[116] = 10'b0011011010;
    n1947[115] = 10'b0100001010;
    n1947[114] = 10'b0100111010;
    n1947[113] = 10'b0101101001;
    n1947[112] = 10'b0110011001;
    n1947[111] = 10'b0000000000;
    n1947[110] = 10'b0000000000;
    n1947[109] = 10'b0000000000;
    n1947[108] = 10'b0000000000;
    n1947[107] = 10'b0000000000;
    n1947[106] = 10'b0000000000;
    n1947[105] = 10'b0000000000;
    n1947[104] = 10'b0000000000;
    n1947[103] = 10'b0000000000;
    n1947[102] = 10'b0000000000;
    n1947[101] = 10'b0000000000;
    n1947[100] = 10'b0000000000;
    n1947[99] = 10'b0000000000;
    n1947[98] = 10'b0000000000;
    n1947[97] = 10'b0000000000;
    n1947[96] = 10'b0000000000;
    n1947[95] = 10'b1100000000;
    n1947[94] = 10'b1101011111;
    n1947[93] = 10'b1110111110;
    n1947[92] = 10'b0000011101;
    n1947[91] = 10'b0001111100;
    n1947[90] = 10'b0011011011;
    n1947[89] = 10'b0100111010;
    n1947[88] = 10'b0110011001;
    n1947[87] = 10'b0000000000;
    n1947[86] = 10'b0000000000;
    n1947[85] = 10'b0000000000;
    n1947[84] = 10'b0000000000;
    n1947[83] = 10'b0000000000;
    n1947[82] = 10'b0000000000;
    n1947[81] = 10'b0000000000;
    n1947[80] = 10'b0000000000;
    n1947[79] = 10'b0000000000;
    n1947[78] = 10'b0000000000;
    n1947[77] = 10'b0000000000;
    n1947[76] = 10'b0000000000;
    n1947[75] = 10'b0000000000;
    n1947[74] = 10'b0000000000;
    n1947[73] = 10'b0000000000;
    n1947[72] = 10'b0000000000;
    n1947[71] = 10'b0000000000;
    n1947[70] = 10'b0000000000;
    n1947[69] = 10'b0000000000;
    n1947[68] = 10'b0000000000;
    n1947[67] = 10'b0000000000;
    n1947[66] = 10'b0000000000;
    n1947[65] = 10'b0000000000;
    n1947[64] = 10'b0000000000;
    n1947[63] = 10'b1100000000;
    n1947[62] = 10'b1101010000;
    n1947[61] = 10'b1110100000;
    n1947[60] = 10'b1111110001;
    n1947[59] = 10'b0001000001;
    n1947[58] = 10'b0010010010;
    n1947[57] = 10'b0011100010;
    n1947[56] = 10'b0100110011;
    n1947[55] = 10'b0000000000;
    n1947[54] = 10'b0000000000;
    n1947[53] = 10'b0000000000;
    n1947[52] = 10'b0000000000;
    n1947[51] = 10'b0000000000;
    n1947[50] = 10'b0000000000;
    n1947[49] = 10'b0000000000;
    n1947[48] = 10'b0000000000;
    n1947[47] = 10'b0000000000;
    n1947[46] = 10'b0000000000;
    n1947[45] = 10'b0000000000;
    n1947[44] = 10'b0000000000;
    n1947[43] = 10'b0000000000;
    n1947[42] = 10'b0000000000;
    n1947[41] = 10'b0000000000;
    n1947[40] = 10'b0000000000;
    n1947[39] = 10'b0000000000;
    n1947[38] = 10'b0000000000;
    n1947[37] = 10'b0000000000;
    n1947[36] = 10'b0000000000;
    n1947[35] = 10'b0000000000;
    n1947[34] = 10'b0000000000;
    n1947[33] = 10'b0000000000;
    n1947[32] = 10'b0000000000;
    n1947[31] = 10'b1100110011;
    n1947[30] = 10'b1101111100;
    n1947[29] = 10'b1111000101;
    n1947[28] = 10'b0000001110;
    n1947[27] = 10'b0001010111;
    n1947[26] = 10'b0010100000;
    n1947[25] = 10'b0011101010;
    n1947[24] = 10'b0100110011;
    n1947[23] = 10'b0000000000;
    n1947[22] = 10'b0000000000;
    n1947[21] = 10'b0000000000;
    n1947[20] = 10'b0000000000;
    n1947[19] = 10'b0000000000;
    n1947[18] = 10'b0000000000;
    n1947[17] = 10'b0000000000;
    n1947[16] = 10'b0000000000;
    n1947[15] = 10'b0000000000;
    n1947[14] = 10'b0000000000;
    n1947[13] = 10'b0000000000;
    n1947[12] = 10'b0000000000;
    n1947[11] = 10'b0000000000;
    n1947[10] = 10'b0000000000;
    n1947[9] = 10'b0000000000;
    n1947[8] = 10'b0000000000;
    n1947[7] = 10'b0000000000;
    n1947[6] = 10'b0000000000;
    n1947[5] = 10'b0000000000;
    n1947[4] = 10'b0000000000;
    n1947[3] = 10'b0000000000;
    n1947[2] = 10'b0000000000;
    n1947[1] = 10'b0000000000;
    n1947[0] = 10'b0000000000;
    end
  assign n1949 = n1947[n1948];
  /* ../rtl/TMS5220.vhd:567:97  */
  assign n1948 = {n716, n709};
  /* ../rtl/TMS5220.vhd:575:133  */
  /* ../rtl/TMS5220.vhd:575:186  */
  reg [1:0] n1950[7:0] ; // memory
  initial begin
    n1950[7] = 2'b01;
    n1950[6] = 2'b01;
    n1950[5] = 2'b10;
    n1950[4] = 2'b10;
    n1950[3] = 2'b11;
    n1950[2] = 2'b11;
    n1950[1] = 2'b11;
    n1950[0] = 2'b00;
    end
  assign n1952 = n1950[m_ic];
  /* ../rtl/TMS5220.vhd:575:186  */
  /* ../rtl/TMS5220.vhd:798:98  */
  reg [2:0] n1953[9:0] ; // memory
  initial begin
    n1953[9] = 3'b011;
    n1953[8] = 3'b011;
    n1953[7] = 3'b011;
    n1953[6] = 3'b100;
    n1953[5] = 3'b100;
    n1953[4] = 3'b100;
    n1953[3] = 3'b100;
    n1953[2] = 3'b100;
    n1953[1] = 3'b101;
    n1953[0] = 3'b101;
    end
  assign n1955 = n1953[n1464];
  /* ../rtl/TMS5220.vhd:798:98  */
  /* ../rtl/TMS5220.vhd:799:103  */
  reg [2:0] n1956[9:0] ; // memory
  initial begin
    n1956[9] = 3'b011;
    n1956[8] = 3'b011;
    n1956[7] = 3'b011;
    n1956[6] = 3'b100;
    n1956[5] = 3'b100;
    n1956[4] = 3'b100;
    n1956[3] = 3'b100;
    n1956[2] = 3'b100;
    n1956[1] = 3'b101;
    n1956[0] = 3'b101;
    end
  assign n1958 = n1956[n1478];
  /* ../rtl/TMS5220.vhd:799:103  */
  /* ../rtl/TMS5220.vhd:801:81  */
  reg [2:0] n1959[9:0] ; // memory
  initial begin
    n1959[9] = 3'b011;
    n1959[8] = 3'b011;
    n1959[7] = 3'b011;
    n1959[6] = 3'b100;
    n1959[5] = 3'b100;
    n1959[4] = 3'b100;
    n1959[3] = 3'b100;
    n1959[2] = 3'b100;
    n1959[1] = 3'b101;
    n1959[0] = 3'b101;
    end
  assign n1961 = n1959[n1490];
  /* ../rtl/TMS5220.vhd:801:81  */
  /* ../rtl/TMS5220.vhd:819:98  */
  reg [2:0] n1962[9:0] ; // memory
  initial begin
    n1962[9] = 3'b011;
    n1962[8] = 3'b011;
    n1962[7] = 3'b011;
    n1962[6] = 3'b100;
    n1962[5] = 3'b100;
    n1962[4] = 3'b100;
    n1962[3] = 3'b100;
    n1962[2] = 3'b100;
    n1962[1] = 3'b101;
    n1962[0] = 3'b101;
    end
  assign n1964 = n1962[n1566];
  /* ../rtl/TMS5220.vhd:819:98  */
  /* ../rtl/TMS5220.vhd:820:103  */
  reg [2:0] n1965[9:0] ; // memory
  initial begin
    n1965[9] = 3'b011;
    n1965[8] = 3'b011;
    n1965[7] = 3'b011;
    n1965[6] = 3'b100;
    n1965[5] = 3'b100;
    n1965[4] = 3'b100;
    n1965[3] = 3'b100;
    n1965[2] = 3'b100;
    n1965[1] = 3'b101;
    n1965[0] = 3'b101;
    end
  assign n1967 = n1965[n1580];
  /* ../rtl/TMS5220.vhd:820:103  */
  /* ../rtl/TMS5220.vhd:822:81  */
  reg [2:0] n1968[9:0] ; // memory
  initial begin
    n1968[9] = 3'b011;
    n1968[8] = 3'b011;
    n1968[7] = 3'b011;
    n1968[6] = 3'b100;
    n1968[5] = 3'b100;
    n1968[4] = 3'b100;
    n1968[3] = 3'b100;
    n1968[2] = 3'b100;
    n1968[1] = 3'b101;
    n1968[0] = 3'b101;
    end
  assign n1970 = n1968[n1592];
  /* ../rtl/TMS5220.vhd:822:81  */
  /* ../rtl/TMS5220.vhd:820:98  */
  assign n1972 = {60'bX, m_current_k};
  /* ../rtl/TMS5220.vhd:566:96  */
  assign n1973 = n1972[n616 * 10 +: 10]; //(Bmux)
  /* ../rtl/TMS5220.vhd:566:96  */
  assign n1975 = {30'bX, m_new_frame_k_idx};
  /* ../rtl/TMS5220.vhd:567:130  */
  assign n1976 = n1975[n625 * 5 +: 5]; //(Bmux)
  /* ../rtl/TMS5220.vhd:567:130  */
  assign n1978 = {60'bX, m_current_k};
  /* ../rtl/TMS5220.vhd:567:154  */
  assign n1979 = n1978[n647 * 10 +: 10]; //(Bmux)
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1980 = n609[3]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1981 = ~n1980;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1982 = n609[2]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1983 = ~n1982;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1984 = n1981 & n1983;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1985 = n1981 & n1982;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1986 = n1980 & n1983;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1987 = n609[1]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1988 = ~n1987;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1989 = n1984 & n1988;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1990 = n1984 & n1987;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1991 = n1985 & n1988;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1992 = n1985 & n1987;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1993 = n1986 & n1988;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1994 = n609[0]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1995 = ~n1994;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1996 = n1989 & n1995;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1997 = n1989 & n1994;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1998 = n1990 & n1995;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n1999 = n1990 & n1994;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2000 = n1991 & n1995;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2001 = n1991 & n1994;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2002 = n1992 & n1995;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2003 = n1992 & n1994;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2004 = n1993 & n1995;
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2005 = n1993 & n1994;
  assign n2006 = m_current_k[9:0]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2007 = n1996 ? n662 : n2006;
  assign n2008 = m_current_k[19:10]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2009 = n1997 ? n662 : n2008;
  assign n2010 = m_current_k[29:20]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2011 = n1998 ? n662 : n2010;
  assign n2012 = m_current_k[39:30]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2013 = n1999 ? n662 : n2012;
  assign n2014 = m_current_k[49:40]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2015 = n2000 ? n662 : n2014;
  assign n2016 = m_current_k[59:50]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2017 = n2001 ? n662 : n2016;
  assign n2018 = m_current_k[69:60]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2019 = n2002 ? n662 : n2018;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n2020 = m_current_k[79:70]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2021 = n2003 ? n662 : n2020;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n2022 = m_current_k[89:80]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2023 = n2004 ? n662 : n2022;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n2024 = m_current_k[99:90]; // extract
  /* ../rtl/TMS5220.vhd:566:57  */
  assign n2025 = n2005 ? n662 : n2024;
  /* ../rtl/TMS5220.vhd:730:17  */
  assign n2026 = {n2025, n2023, n2021, n2019, n2017, n2015, n2013, n2011, n2009, n2007};
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2027 = n675[3]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2028 = ~n2027;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2029 = n675[2]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2030 = ~n2029;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2031 = n2028 & n2030;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2032 = n2028 & n2029;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2033 = n2027 & n2030;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2034 = n675[1]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2035 = ~n2034;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2036 = n2031 & n2035;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2037 = n2031 & n2034;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2038 = n2032 & n2035;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2039 = n2032 & n2034;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2040 = n2033 & n2035;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2041 = n675[0]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2042 = ~n2041;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2043 = n2036 & n2042;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2044 = n2036 & n2041;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2045 = n2037 & n2042;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2046 = n2037 & n2041;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2047 = n2038 & n2042;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2048 = n2038 & n2041;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2049 = n2039 & n2042;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2050 = n2039 & n2041;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2051 = n2040 & n2042;
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2052 = n2040 & n2041;
  /* ../rtl/TMS5220.vhd:766:85  */
  assign n2053 = m_current_k[9:0]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2054 = n2043 ? 10'b0000000000 : n2053;
  assign n2055 = m_current_k[19:10]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2056 = n2044 ? 10'b0000000000 : n2055;
  /* ../rtl/TMS5220.vhd:708:17  */
  assign n2057 = m_current_k[29:20]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2058 = n2045 ? 10'b0000000000 : n2057;
  assign n2059 = m_current_k[39:30]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2060 = n2046 ? 10'b0000000000 : n2059;
  /* ../rtl/TMS5220.vhd:684:9  */
  assign n2061 = m_current_k[49:40]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2062 = n2047 ? 10'b0000000000 : n2061;
  /* ../rtl/TMS5220.vhd:672:17  */
  assign n2063 = m_current_k[59:50]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2064 = n2048 ? 10'b0000000000 : n2063;
  /* ../rtl/TMS5220.vhd:670:9  */
  assign n2065 = m_current_k[69:60]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2066 = n2049 ? 10'b0000000000 : n2065;
  /* ../rtl/TMS5220.vhd:641:17  */
  assign n2067 = m_current_k[79:70]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2068 = n2050 ? 10'b0000000000 : n2067;
  /* ../rtl/TMS5220.vhd:641:17  */
  assign n2069 = m_current_k[89:80]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2070 = n2051 ? 10'b0000000000 : n2069;
  assign n2071 = m_current_k[99:90]; // extract
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2072 = n2052 ? 10'b0000000000 : n2071;
  /* ../rtl/TMS5220.vhd:639:9  */
  assign n2073 = {n2072, n2070, n2068, n2066, n2064, n2062, n2060, n2058, n2056, n2054};
  /* ../rtl/TMS5220.vhd:571:57  */
  assign n2075 = {60'bX, m_current_k};
  /* ../rtl/TMS5220.vhd:574:104  */
  assign n2076 = n2075[n696 * 10 +: 10]; //(Bmux)
  /* ../rtl/TMS5220.vhd:574:104  */
  assign n2078 = {30'bX, m_new_frame_k_idx};
  /* ../rtl/TMS5220.vhd:575:138  */
  assign n2079 = n2078[n705 * 5 +: 5]; //(Bmux)
  /* ../rtl/TMS5220.vhd:575:138  */
  assign n2081 = {60'bX, m_current_k};
  /* ../rtl/TMS5220.vhd:575:162  */
  assign n2082 = n2081[n727 * 10 +: 10]; //(Bmux)
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2083 = n689[3]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2084 = ~n2083;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2085 = n689[2]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2086 = ~n2085;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2087 = n2084 & n2086;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2088 = n2084 & n2085;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2089 = n2083 & n2086;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2090 = n689[1]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2091 = ~n2090;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2092 = n2087 & n2091;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2093 = n2087 & n2090;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2094 = n2088 & n2091;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2095 = n2088 & n2090;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2096 = n2089 & n2091;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2097 = n689[0]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2098 = ~n2097;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2099 = n2092 & n2098;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2100 = n2092 & n2097;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2101 = n2093 & n2098;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2102 = n2093 & n2097;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2103 = n2094 & n2098;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2104 = n2094 & n2097;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2105 = n2095 & n2098;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2106 = n2095 & n2097;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2107 = n2096 & n2098;
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2108 = n2096 & n2097;
  /* ../rtl/TMS5220.vhd:433:17  */
  assign n2109 = m_current_k[9:0]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2110 = n2099 ? n742 : n2109;
  /* ../rtl/TMS5220.vhd:433:17  */
  assign n2111 = m_current_k[19:10]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2112 = n2100 ? n742 : n2111;
  assign n2113 = m_current_k[29:20]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2114 = n2101 ? n742 : n2113;
  assign n2115 = m_current_k[39:30]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2116 = n2102 ? n742 : n2115;
  /* ../rtl/TMS5220.vhd:409:17  */
  assign n2117 = m_current_k[49:40]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2118 = n2103 ? n742 : n2117;
  assign n2119 = m_current_k[59:50]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2120 = n2104 ? n742 : n2119;
  /* ../rtl/TMS5220.vhd:390:9  */
  assign n2121 = m_current_k[69:60]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2122 = n2105 ? n742 : n2121;
  /* ../rtl/TMS5220.vhd:372:17  */
  assign n2123 = m_current_k[79:70]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2124 = n2106 ? n742 : n2123;
  /* ../rtl/TMS5220.vhd:372:17  */
  assign n2125 = m_current_k[89:80]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2126 = n2107 ? n742 : n2125;
  /* ../rtl/TMS5220.vhd:370:9  */
  assign n2127 = m_current_k[99:90]; // extract
  /* ../rtl/TMS5220.vhd:574:65  */
  assign n2128 = n2108 ? n742 : n2127;
  /* ../rtl/TMS5220.vhd:359:17  */
  assign n2129 = {n2128, n2126, n2124, n2122, n2120, n2118, n2116, n2114, n2112, n2110};
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2130 = n1504[3]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2131 = ~n2130;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2132 = n1504[2]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2133 = ~n2132;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2134 = n2131 & n2133;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2135 = n2131 & n2132;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2136 = n2130 & n2133;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2137 = n1504[1]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2138 = ~n2137;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2139 = n2134 & n2138;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2140 = n2134 & n2137;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2141 = n2135 & n2138;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2142 = n2135 & n2137;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2143 = n2136 & n2138;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2144 = n1504[0]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2145 = ~n2144;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2146 = n2139 & n2145;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2147 = n2139 & n2144;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2148 = n2140 & n2145;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2149 = n2140 & n2144;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2150 = n2141 & n2145;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2151 = n2141 & n2144;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2152 = n2142 & n2145;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2153 = n2142 & n2144;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2154 = n2143 & n2145;
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2155 = n2143 & n2144;
  assign n2156 = tmp_new_frame_k_idx[4:0]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2157 = n2146 ? n1506 : n2156;
  assign n2158 = tmp_new_frame_k_idx[9:5]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2159 = n2147 ? n1506 : n2158;
  assign n2160 = tmp_new_frame_k_idx[14:10]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2161 = n2148 ? n1506 : n2160;
  assign n2162 = tmp_new_frame_k_idx[19:15]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2163 = n2149 ? n1506 : n2162;
  assign n2164 = tmp_new_frame_k_idx[24:20]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2165 = n2150 ? n1506 : n2164;
  assign n2166 = tmp_new_frame_k_idx[29:25]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2167 = n2151 ? n1506 : n2166;
  assign n2168 = tmp_new_frame_k_idx[34:30]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2169 = n2152 ? n1506 : n2168;
  assign n2170 = tmp_new_frame_k_idx[39:35]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2171 = n2153 ? n1506 : n2170;
  assign n2172 = tmp_new_frame_k_idx[44:40]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2173 = n2154 ? n1506 : n2172;
  assign n2174 = tmp_new_frame_k_idx[49:45]; // extract
  /* ../rtl/TMS5220.vhd:804:81  */
  assign n2175 = n2155 ? n1506 : n2174;
  assign n2176 = {n2175, n2173, n2171, n2169, n2167, n2165, n2163, n2161, n2159, n2157};
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2177 = n1519[3]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2178 = ~n2177;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2179 = n1519[2]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2180 = ~n2179;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2181 = n2178 & n2180;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2182 = n2178 & n2179;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2183 = n2177 & n2180;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2184 = n1519[1]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2185 = ~n2184;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2186 = n2181 & n2185;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2187 = n2181 & n2184;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2188 = n2182 & n2185;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2189 = n2182 & n2184;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2190 = n2183 & n2185;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2191 = n1519[0]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2192 = ~n2191;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2193 = n2186 & n2192;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2194 = n2186 & n2191;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2195 = n2187 & n2192;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2196 = n2187 & n2191;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2197 = n2188 & n2192;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2198 = n2188 & n2191;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2199 = n2189 & n2192;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2200 = n2189 & n2191;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2201 = n2190 & n2192;
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2202 = n2190 & n2191;
  assign n2203 = tmp_new_frame_k_idx[4:0]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2204 = n2193 ? n1523 : n2203;
  assign n2205 = tmp_new_frame_k_idx[9:5]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2206 = n2194 ? n1523 : n2205;
  assign n2207 = tmp_new_frame_k_idx[14:10]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2208 = n2195 ? n1523 : n2207;
  assign n2209 = tmp_new_frame_k_idx[19:15]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2210 = n2196 ? n1523 : n2209;
  assign n2211 = tmp_new_frame_k_idx[24:20]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2212 = n2197 ? n1523 : n2211;
  assign n2213 = tmp_new_frame_k_idx[29:25]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2214 = n2198 ? n1523 : n2213;
  assign n2215 = tmp_new_frame_k_idx[34:30]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2216 = n2199 ? n1523 : n2215;
  assign n2217 = tmp_new_frame_k_idx[39:35]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2218 = n2200 ? n1523 : n2217;
  assign n2219 = tmp_new_frame_k_idx[44:40]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2220 = n2201 ? n1523 : n2219;
  assign n2221 = tmp_new_frame_k_idx[49:45]; // extract
  /* ../rtl/TMS5220.vhd:807:81  */
  assign n2222 = n2202 ? n1523 : n2221;
  assign n2223 = {n2222, n2220, n2218, n2216, n2214, n2212, n2210, n2208, n2206, n2204};
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2224 = n1535[3]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2225 = ~n2224;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2226 = n1535[2]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2227 = ~n2226;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2228 = n2225 & n2227;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2229 = n2225 & n2226;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2230 = n2224 & n2227;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2231 = n1535[1]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2232 = ~n2231;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2233 = n2228 & n2232;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2234 = n2228 & n2231;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2235 = n2229 & n2232;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2236 = n2229 & n2231;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2237 = n2230 & n2232;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2238 = n1535[0]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2239 = ~n2238;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2240 = n2233 & n2239;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2241 = n2233 & n2238;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2242 = n2234 & n2239;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2243 = n2234 & n2238;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2244 = n2235 & n2239;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2245 = n2235 & n2238;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2246 = n2236 & n2239;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2247 = n2236 & n2238;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2248 = n2237 & n2239;
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2249 = n2237 & n2238;
  assign n2250 = tmp_new_frame_k_idx[4:0]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2251 = n2240 ? n1539 : n2250;
  assign n2252 = tmp_new_frame_k_idx[9:5]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2253 = n2241 ? n1539 : n2252;
  assign n2254 = tmp_new_frame_k_idx[14:10]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2255 = n2242 ? n1539 : n2254;
  assign n2256 = tmp_new_frame_k_idx[19:15]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2257 = n2243 ? n1539 : n2256;
  assign n2258 = tmp_new_frame_k_idx[24:20]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2259 = n2244 ? n1539 : n2258;
  assign n2260 = tmp_new_frame_k_idx[29:25]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2261 = n2245 ? n1539 : n2260;
  assign n2262 = tmp_new_frame_k_idx[34:30]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2263 = n2246 ? n1539 : n2262;
  assign n2264 = tmp_new_frame_k_idx[39:35]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2265 = n2247 ? n1539 : n2264;
  assign n2266 = tmp_new_frame_k_idx[44:40]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2267 = n2248 ? n1539 : n2266;
  assign n2268 = tmp_new_frame_k_idx[49:45]; // extract
  /* ../rtl/TMS5220.vhd:810:81  */
  assign n2269 = n2249 ? n1539 : n2268;
  assign n2270 = {n2269, n2267, n2265, n2263, n2261, n2259, n2257, n2255, n2253, n2251};
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2271 = n1606[3]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2272 = ~n2271;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2273 = n1606[2]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2274 = ~n2273;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2275 = n2272 & n2274;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2276 = n2272 & n2273;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2277 = n2271 & n2274;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2278 = n1606[1]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2279 = ~n2278;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2280 = n2275 & n2279;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2281 = n2275 & n2278;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2282 = n2276 & n2279;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2283 = n2276 & n2278;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2284 = n2277 & n2279;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2285 = n1606[0]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2286 = ~n2285;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2287 = n2280 & n2286;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2288 = n2280 & n2285;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2289 = n2281 & n2286;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2290 = n2281 & n2285;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2291 = n2282 & n2286;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2292 = n2282 & n2285;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2293 = n2283 & n2286;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2294 = n2283 & n2285;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2295 = n2284 & n2286;
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2296 = n2284 & n2285;
  assign n2297 = tmp_new_frame_k_idx[4:0]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2298 = n2287 ? n1608 : n2297;
  assign n2299 = tmp_new_frame_k_idx[9:5]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2300 = n2288 ? n1608 : n2299;
  assign n2301 = tmp_new_frame_k_idx[14:10]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2302 = n2289 ? n1608 : n2301;
  assign n2303 = tmp_new_frame_k_idx[19:15]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2304 = n2290 ? n1608 : n2303;
  assign n2305 = tmp_new_frame_k_idx[24:20]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2306 = n2291 ? n1608 : n2305;
  assign n2307 = tmp_new_frame_k_idx[29:25]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2308 = n2292 ? n1608 : n2307;
  assign n2309 = tmp_new_frame_k_idx[34:30]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2310 = n2293 ? n1608 : n2309;
  assign n2311 = tmp_new_frame_k_idx[39:35]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2312 = n2294 ? n1608 : n2311;
  assign n2313 = tmp_new_frame_k_idx[44:40]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2314 = n2295 ? n1608 : n2313;
  assign n2315 = tmp_new_frame_k_idx[49:45]; // extract
  /* ../rtl/TMS5220.vhd:825:81  */
  assign n2316 = n2296 ? n1608 : n2315;
  assign n2317 = {n2316, n2314, n2312, n2310, n2308, n2306, n2304, n2302, n2300, n2298};
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2318 = n1621[3]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2319 = ~n2318;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2320 = n1621[2]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2321 = ~n2320;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2322 = n2319 & n2321;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2323 = n2319 & n2320;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2324 = n2318 & n2321;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2325 = n1621[1]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2326 = ~n2325;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2327 = n2322 & n2326;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2328 = n2322 & n2325;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2329 = n2323 & n2326;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2330 = n2323 & n2325;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2331 = n2324 & n2326;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2332 = n1621[0]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2333 = ~n2332;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2334 = n2327 & n2333;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2335 = n2327 & n2332;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2336 = n2328 & n2333;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2337 = n2328 & n2332;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2338 = n2329 & n2333;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2339 = n2329 & n2332;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2340 = n2330 & n2333;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2341 = n2330 & n2332;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2342 = n2331 & n2333;
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2343 = n2331 & n2332;
  assign n2344 = tmp_new_frame_k_idx[4:0]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2345 = n2334 ? n1625 : n2344;
  assign n2346 = tmp_new_frame_k_idx[9:5]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2347 = n2335 ? n1625 : n2346;
  assign n2348 = tmp_new_frame_k_idx[14:10]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2349 = n2336 ? n1625 : n2348;
  assign n2350 = tmp_new_frame_k_idx[19:15]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2351 = n2337 ? n1625 : n2350;
  assign n2352 = tmp_new_frame_k_idx[24:20]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2353 = n2338 ? n1625 : n2352;
  assign n2354 = tmp_new_frame_k_idx[29:25]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2355 = n2339 ? n1625 : n2354;
  assign n2356 = tmp_new_frame_k_idx[34:30]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2357 = n2340 ? n1625 : n2356;
  assign n2358 = tmp_new_frame_k_idx[39:35]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2359 = n2341 ? n1625 : n2358;
  assign n2360 = tmp_new_frame_k_idx[44:40]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2361 = n2342 ? n1625 : n2360;
  assign n2362 = tmp_new_frame_k_idx[49:45]; // extract
  /* ../rtl/TMS5220.vhd:828:81  */
  assign n2363 = n2343 ? n1625 : n2362;
  assign n2364 = {n2363, n2361, n2359, n2357, n2355, n2353, n2351, n2349, n2347, n2345};
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2365 = n1637[3]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2366 = ~n2365;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2367 = n1637[2]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2368 = ~n2367;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2369 = n2366 & n2368;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2370 = n2366 & n2367;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2371 = n2365 & n2368;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2372 = n1637[1]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2373 = ~n2372;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2374 = n2369 & n2373;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2375 = n2369 & n2372;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2376 = n2370 & n2373;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2377 = n2370 & n2372;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2378 = n2371 & n2373;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2379 = n1637[0]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2380 = ~n2379;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2381 = n2374 & n2380;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2382 = n2374 & n2379;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2383 = n2375 & n2380;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2384 = n2375 & n2379;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2385 = n2376 & n2380;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2386 = n2376 & n2379;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2387 = n2377 & n2380;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2388 = n2377 & n2379;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2389 = n2378 & n2380;
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2390 = n2378 & n2379;
  assign n2391 = tmp_new_frame_k_idx[4:0]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2392 = n2381 ? n1641 : n2391;
  assign n2393 = tmp_new_frame_k_idx[9:5]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2394 = n2382 ? n1641 : n2393;
  assign n2395 = tmp_new_frame_k_idx[14:10]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2396 = n2383 ? n1641 : n2395;
  assign n2397 = tmp_new_frame_k_idx[19:15]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2398 = n2384 ? n1641 : n2397;
  assign n2399 = tmp_new_frame_k_idx[24:20]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2400 = n2385 ? n1641 : n2399;
  assign n2401 = tmp_new_frame_k_idx[29:25]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2402 = n2386 ? n1641 : n2401;
  assign n2403 = tmp_new_frame_k_idx[34:30]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2404 = n2387 ? n1641 : n2403;
  assign n2405 = tmp_new_frame_k_idx[39:35]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2406 = n2388 ? n1641 : n2405;
  assign n2407 = tmp_new_frame_k_idx[44:40]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2408 = n2389 ? n1641 : n2407;
  assign n2409 = tmp_new_frame_k_idx[49:45]; // extract
  /* ../rtl/TMS5220.vhd:831:81  */
  assign n2410 = n2390 ? n1641 : n2409;
  assign n2411 = {n2410, n2408, n2406, n2404, n2402, n2400, n2398, n2396, n2394, n2392};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2412 = n1721[6]; // extract
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2413 = ~n2412;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2414 = n1721[5]; // extract
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2415 = ~n2414;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2416 = n2413 & n2415;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2417 = n2413 & n2414;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2418 = n2412 & n2415;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2419 = n2412 & n2414;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2420 = n1721[4]; // extract
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2421 = ~n2420;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2422 = n2416 & n2421;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2423 = n2416 & n2420;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2424 = n2417 & n2421;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2425 = n2417 & n2420;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2426 = n2418 & n2421;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2427 = n2418 & n2420;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2428 = n2419 & n2421;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2429 = n2419 & n2420;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2430 = n1721[3]; // extract
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2431 = ~n2430;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2432 = n2422 & n2431;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2433 = n2422 & n2430;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2434 = n2423 & n2431;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2435 = n2423 & n2430;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2436 = n2424 & n2431;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2437 = n2424 & n2430;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2438 = n2425 & n2431;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2439 = n2425 & n2430;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2440 = n2426 & n2431;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2441 = n2426 & n2430;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2442 = n2427 & n2431;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2443 = n2427 & n2430;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2444 = n2428 & n2431;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2445 = n2428 & n2430;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2446 = n2429 & n2431;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2447 = n2429 & n2430;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2448 = n1721[2]; // extract
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2449 = ~n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2450 = n2432 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2451 = n2432 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2452 = n2433 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2453 = n2433 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2454 = n2434 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2455 = n2434 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2456 = n2435 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2457 = n2435 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2458 = n2436 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2459 = n2436 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2460 = n2437 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2461 = n2437 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2462 = n2438 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2463 = n2438 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2464 = n2439 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2465 = n2439 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2466 = n2440 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2467 = n2440 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2468 = n2441 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2469 = n2441 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2470 = n2442 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2471 = n2442 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2472 = n2443 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2473 = n2443 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2474 = n2444 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2475 = n2444 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2476 = n2445 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2477 = n2445 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2478 = n2446 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2479 = n2446 & n2448;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2480 = n2447 & n2449;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2481 = n1721[1]; // extract
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2482 = ~n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2483 = n2450 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2484 = n2450 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2485 = n2451 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2486 = n2451 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2487 = n2452 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2488 = n2452 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2489 = n2453 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2490 = n2453 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2491 = n2454 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2492 = n2454 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2493 = n2455 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2494 = n2455 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2495 = n2456 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2496 = n2456 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2497 = n2457 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2498 = n2457 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2499 = n2458 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2500 = n2458 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2501 = n2459 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2502 = n2459 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2503 = n2460 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2504 = n2460 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2505 = n2461 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2506 = n2461 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2507 = n2462 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2508 = n2462 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2509 = n2463 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2510 = n2463 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2511 = n2464 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2512 = n2464 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2513 = n2465 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2514 = n2465 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2515 = n2466 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2516 = n2466 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2517 = n2467 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2518 = n2467 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2519 = n2468 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2520 = n2468 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2521 = n2469 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2522 = n2469 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2523 = n2470 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2524 = n2470 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2525 = n2471 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2526 = n2471 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2527 = n2472 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2528 = n2472 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2529 = n2473 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2530 = n2473 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2531 = n2474 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2532 = n2474 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2533 = n2475 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2534 = n2475 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2535 = n2476 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2536 = n2476 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2537 = n2477 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2538 = n2477 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2539 = n2478 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2540 = n2478 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2541 = n2479 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2542 = n2479 & n2481;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2543 = n2480 & n2482;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2544 = n1721[0]; // extract
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2545 = ~n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2546 = n2483 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2547 = n2483 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2548 = n2484 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2549 = n2484 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2550 = n2485 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2551 = n2485 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2552 = n2486 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2553 = n2486 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2554 = n2487 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2555 = n2487 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2556 = n2488 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2557 = n2488 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2558 = n2489 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2559 = n2489 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2560 = n2490 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2561 = n2490 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2562 = n2491 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2563 = n2491 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2564 = n2492 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2565 = n2492 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2566 = n2493 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2567 = n2493 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2568 = n2494 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2569 = n2494 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2570 = n2495 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2571 = n2495 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2572 = n2496 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2573 = n2496 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2574 = n2497 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2575 = n2497 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2576 = n2498 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2577 = n2498 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2578 = n2499 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2579 = n2499 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2580 = n2500 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2581 = n2500 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2582 = n2501 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2583 = n2501 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2584 = n2502 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2585 = n2502 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2586 = n2503 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2587 = n2503 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2588 = n2504 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2589 = n2504 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2590 = n2505 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2591 = n2505 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2592 = n2506 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2593 = n2506 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2594 = n2507 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2595 = n2507 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2596 = n2508 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2597 = n2508 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2598 = n2509 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2599 = n2509 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2600 = n2510 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2601 = n2510 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2602 = n2511 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2603 = n2511 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2604 = n2512 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2605 = n2512 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2606 = n2513 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2607 = n2513 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2608 = n2514 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2609 = n2514 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2610 = n2515 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2611 = n2515 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2612 = n2516 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2613 = n2516 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2614 = n2517 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2615 = n2517 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2616 = n2518 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2617 = n2518 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2618 = n2519 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2619 = n2519 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2620 = n2520 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2621 = n2520 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2622 = n2521 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2623 = n2521 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2624 = n2522 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2625 = n2522 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2626 = n2523 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2627 = n2523 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2628 = n2524 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2629 = n2524 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2630 = n2525 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2631 = n2525 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2632 = n2526 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2633 = n2526 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2634 = n2527 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2635 = n2527 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2636 = n2528 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2637 = n2528 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2638 = n2529 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2639 = n2529 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2640 = n2530 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2641 = n2530 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2642 = n2531 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2643 = n2531 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2644 = n2532 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2645 = n2532 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2646 = n2533 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2647 = n2533 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2648 = n2534 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2649 = n2534 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2650 = n2535 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2651 = n2535 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2652 = n2536 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2653 = n2536 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2654 = n2537 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2655 = n2537 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2656 = n2538 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2657 = n2538 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2658 = n2539 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2659 = n2539 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2660 = n2540 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2661 = n2540 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2662 = n2541 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2663 = n2541 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2664 = n2542 & n2545;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2665 = n2542 & n2544;
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2666 = n2543 & n2545;
  assign n2667 = n1339[7:0]; // extract
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2668 = n2546 ? m_wr_reg : n2667;
  assign n2669 = n2668[0]; // extract
  assign n2670 = n1339[8]; // extract
  assign n2671 = n2668[7:1]; // extract
  assign n2672 = {n2670, n2671};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2673 = n2547 ? m_wr_reg : n2672;
  assign n2674 = n2673[0]; // extract
  assign n2675 = n1339[9]; // extract
  assign n2676 = n2673[7:1]; // extract
  assign n2677 = {n2675, n2676};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2678 = n2548 ? m_wr_reg : n2677;
  assign n2679 = n2678[0]; // extract
  assign n2680 = n1339[10]; // extract
  assign n2681 = n2678[7:1]; // extract
  assign n2682 = {n2680, n2681};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2683 = n2549 ? m_wr_reg : n2682;
  assign n2684 = n2683[0]; // extract
  assign n2685 = n1339[11]; // extract
  assign n2686 = n2683[7:1]; // extract
  assign n2687 = {n2685, n2686};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2688 = n2550 ? m_wr_reg : n2687;
  assign n2689 = n2688[0]; // extract
  assign n2690 = n1339[12]; // extract
  assign n2691 = n2688[7:1]; // extract
  assign n2692 = {n2690, n2691};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2693 = n2551 ? m_wr_reg : n2692;
  assign n2694 = n2693[0]; // extract
  assign n2695 = n1339[13]; // extract
  assign n2696 = n2693[7:1]; // extract
  assign n2697 = {n2695, n2696};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2698 = n2552 ? m_wr_reg : n2697;
  assign n2699 = n2698[0]; // extract
  assign n2700 = n1339[14]; // extract
  assign n2701 = n2698[7:1]; // extract
  assign n2702 = {n2700, n2701};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2703 = n2553 ? m_wr_reg : n2702;
  assign n2704 = n2703[0]; // extract
  assign n2705 = n1339[15]; // extract
  assign n2706 = n2703[7:1]; // extract
  assign n2707 = {n2705, n2706};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2708 = n2554 ? m_wr_reg : n2707;
  assign n2709 = n2708[0]; // extract
  assign n2710 = n1339[16]; // extract
  assign n2711 = n2708[7:1]; // extract
  assign n2712 = {n2710, n2711};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2713 = n2555 ? m_wr_reg : n2712;
  assign n2714 = n2713[0]; // extract
  assign n2715 = n1339[17]; // extract
  assign n2716 = n2713[7:1]; // extract
  assign n2717 = {n2715, n2716};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2718 = n2556 ? m_wr_reg : n2717;
  assign n2719 = n2718[0]; // extract
  assign n2720 = n1339[18]; // extract
  assign n2721 = n2718[7:1]; // extract
  assign n2722 = {n2720, n2721};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2723 = n2557 ? m_wr_reg : n2722;
  assign n2724 = n2723[0]; // extract
  assign n2725 = n1339[19]; // extract
  assign n2726 = n2723[7:1]; // extract
  assign n2727 = {n2725, n2726};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2728 = n2558 ? m_wr_reg : n2727;
  assign n2729 = n2728[0]; // extract
  assign n2730 = n1339[20]; // extract
  assign n2731 = n2728[7:1]; // extract
  assign n2732 = {n2730, n2731};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2733 = n2559 ? m_wr_reg : n2732;
  assign n2734 = n2733[0]; // extract
  assign n2735 = n1339[21]; // extract
  assign n2736 = n2733[7:1]; // extract
  assign n2737 = {n2735, n2736};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2738 = n2560 ? m_wr_reg : n2737;
  assign n2739 = n2738[0]; // extract
  assign n2740 = n1339[22]; // extract
  assign n2741 = n2738[7:1]; // extract
  assign n2742 = {n2740, n2741};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2743 = n2561 ? m_wr_reg : n2742;
  assign n2744 = n2743[0]; // extract
  assign n2745 = n1339[23]; // extract
  assign n2746 = n2743[7:1]; // extract
  assign n2747 = {n2745, n2746};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2748 = n2562 ? m_wr_reg : n2747;
  assign n2749 = n2748[0]; // extract
  assign n2750 = n1339[24]; // extract
  assign n2751 = n2748[7:1]; // extract
  assign n2752 = {n2750, n2751};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2753 = n2563 ? m_wr_reg : n2752;
  assign n2754 = n2753[0]; // extract
  assign n2755 = n1339[25]; // extract
  assign n2756 = n2753[7:1]; // extract
  assign n2757 = {n2755, n2756};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2758 = n2564 ? m_wr_reg : n2757;
  assign n2759 = n2758[0]; // extract
  assign n2760 = n1339[26]; // extract
  assign n2761 = n2758[7:1]; // extract
  assign n2762 = {n2760, n2761};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2763 = n2565 ? m_wr_reg : n2762;
  assign n2764 = n2763[0]; // extract
  assign n2765 = n1339[27]; // extract
  assign n2766 = n2763[7:1]; // extract
  assign n2767 = {n2765, n2766};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2768 = n2566 ? m_wr_reg : n2767;
  assign n2769 = n2768[0]; // extract
  assign n2770 = n1339[28]; // extract
  assign n2771 = n2768[7:1]; // extract
  assign n2772 = {n2770, n2771};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2773 = n2567 ? m_wr_reg : n2772;
  assign n2774 = n2773[0]; // extract
  assign n2775 = n1339[29]; // extract
  assign n2776 = n2773[7:1]; // extract
  assign n2777 = {n2775, n2776};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2778 = n2568 ? m_wr_reg : n2777;
  assign n2779 = n2778[0]; // extract
  assign n2780 = n1339[30]; // extract
  assign n2781 = n2778[7:1]; // extract
  assign n2782 = {n2780, n2781};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2783 = n2569 ? m_wr_reg : n2782;
  assign n2784 = n2783[0]; // extract
  assign n2785 = n1339[31]; // extract
  assign n2786 = n2783[7:1]; // extract
  assign n2787 = {n2785, n2786};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2788 = n2570 ? m_wr_reg : n2787;
  assign n2789 = n2788[0]; // extract
  assign n2790 = n1339[32]; // extract
  assign n2791 = n2788[7:1]; // extract
  assign n2792 = {n2790, n2791};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2793 = n2571 ? m_wr_reg : n2792;
  assign n2794 = n2793[0]; // extract
  assign n2795 = n1339[33]; // extract
  assign n2796 = n2793[7:1]; // extract
  assign n2797 = {n2795, n2796};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2798 = n2572 ? m_wr_reg : n2797;
  assign n2799 = n2798[0]; // extract
  assign n2800 = n1339[34]; // extract
  assign n2801 = n2798[7:1]; // extract
  assign n2802 = {n2800, n2801};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2803 = n2573 ? m_wr_reg : n2802;
  assign n2804 = n2803[0]; // extract
  assign n2805 = n1339[35]; // extract
  assign n2806 = n2803[7:1]; // extract
  assign n2807 = {n2805, n2806};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2808 = n2574 ? m_wr_reg : n2807;
  assign n2809 = n2808[0]; // extract
  assign n2810 = n1339[36]; // extract
  assign n2811 = n2808[7:1]; // extract
  assign n2812 = {n2810, n2811};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2813 = n2575 ? m_wr_reg : n2812;
  assign n2814 = n2813[0]; // extract
  assign n2815 = n1339[37]; // extract
  assign n2816 = n2813[7:1]; // extract
  assign n2817 = {n2815, n2816};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2818 = n2576 ? m_wr_reg : n2817;
  assign n2819 = n2818[0]; // extract
  assign n2820 = n1339[38]; // extract
  assign n2821 = n2818[7:1]; // extract
  assign n2822 = {n2820, n2821};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2823 = n2577 ? m_wr_reg : n2822;
  assign n2824 = n2823[0]; // extract
  assign n2825 = n1339[39]; // extract
  assign n2826 = n2823[7:1]; // extract
  assign n2827 = {n2825, n2826};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2828 = n2578 ? m_wr_reg : n2827;
  assign n2829 = n2828[0]; // extract
  assign n2830 = n1339[40]; // extract
  assign n2831 = n2828[7:1]; // extract
  assign n2832 = {n2830, n2831};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2833 = n2579 ? m_wr_reg : n2832;
  assign n2834 = n2833[0]; // extract
  assign n2835 = n1339[41]; // extract
  assign n2836 = n2833[7:1]; // extract
  assign n2837 = {n2835, n2836};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2838 = n2580 ? m_wr_reg : n2837;
  assign n2839 = n2838[0]; // extract
  assign n2840 = n1339[42]; // extract
  assign n2841 = n2838[7:1]; // extract
  assign n2842 = {n2840, n2841};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2843 = n2581 ? m_wr_reg : n2842;
  assign n2844 = n2843[0]; // extract
  assign n2845 = n1339[43]; // extract
  assign n2846 = n2843[7:1]; // extract
  assign n2847 = {n2845, n2846};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2848 = n2582 ? m_wr_reg : n2847;
  assign n2849 = n2848[0]; // extract
  assign n2850 = n1339[44]; // extract
  assign n2851 = n2848[7:1]; // extract
  assign n2852 = {n2850, n2851};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2853 = n2583 ? m_wr_reg : n2852;
  assign n2854 = n2853[0]; // extract
  assign n2855 = n1339[45]; // extract
  assign n2856 = n2853[7:1]; // extract
  assign n2857 = {n2855, n2856};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2858 = n2584 ? m_wr_reg : n2857;
  assign n2859 = n2858[0]; // extract
  assign n2860 = n1339[46]; // extract
  assign n2861 = n2858[7:1]; // extract
  assign n2862 = {n2860, n2861};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2863 = n2585 ? m_wr_reg : n2862;
  assign n2864 = n2863[0]; // extract
  assign n2865 = n1339[47]; // extract
  assign n2866 = n2863[7:1]; // extract
  assign n2867 = {n2865, n2866};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2868 = n2586 ? m_wr_reg : n2867;
  assign n2869 = n2868[0]; // extract
  assign n2870 = n1339[48]; // extract
  assign n2871 = n2868[7:1]; // extract
  assign n2872 = {n2870, n2871};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2873 = n2587 ? m_wr_reg : n2872;
  assign n2874 = n2873[0]; // extract
  assign n2875 = n1339[49]; // extract
  assign n2876 = n2873[7:1]; // extract
  assign n2877 = {n2875, n2876};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2878 = n2588 ? m_wr_reg : n2877;
  assign n2879 = n2878[0]; // extract
  assign n2880 = n1339[50]; // extract
  assign n2881 = n2878[7:1]; // extract
  assign n2882 = {n2880, n2881};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2883 = n2589 ? m_wr_reg : n2882;
  assign n2884 = n2883[0]; // extract
  assign n2885 = n1339[51]; // extract
  assign n2886 = n2883[7:1]; // extract
  assign n2887 = {n2885, n2886};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2888 = n2590 ? m_wr_reg : n2887;
  assign n2889 = n2888[0]; // extract
  assign n2890 = n1339[52]; // extract
  assign n2891 = n2888[7:1]; // extract
  assign n2892 = {n2890, n2891};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2893 = n2591 ? m_wr_reg : n2892;
  assign n2894 = n2893[0]; // extract
  assign n2895 = n1339[53]; // extract
  assign n2896 = n2893[7:1]; // extract
  assign n2897 = {n2895, n2896};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2898 = n2592 ? m_wr_reg : n2897;
  assign n2899 = n2898[0]; // extract
  assign n2900 = n1339[54]; // extract
  assign n2901 = n2898[7:1]; // extract
  assign n2902 = {n2900, n2901};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2903 = n2593 ? m_wr_reg : n2902;
  assign n2904 = n2903[0]; // extract
  assign n2905 = n1339[55]; // extract
  assign n2906 = n2903[7:1]; // extract
  assign n2907 = {n2905, n2906};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2908 = n2594 ? m_wr_reg : n2907;
  assign n2909 = n2908[0]; // extract
  assign n2910 = n1339[56]; // extract
  assign n2911 = n2908[7:1]; // extract
  assign n2912 = {n2910, n2911};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2913 = n2595 ? m_wr_reg : n2912;
  assign n2914 = n2913[0]; // extract
  assign n2915 = n1339[57]; // extract
  assign n2916 = n2913[7:1]; // extract
  assign n2917 = {n2915, n2916};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2918 = n2596 ? m_wr_reg : n2917;
  assign n2919 = n2918[0]; // extract
  assign n2920 = n1339[58]; // extract
  assign n2921 = n2918[7:1]; // extract
  assign n2922 = {n2920, n2921};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2923 = n2597 ? m_wr_reg : n2922;
  assign n2924 = n2923[0]; // extract
  assign n2925 = n1339[59]; // extract
  assign n2926 = n2923[7:1]; // extract
  assign n2927 = {n2925, n2926};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2928 = n2598 ? m_wr_reg : n2927;
  assign n2929 = n2928[0]; // extract
  assign n2930 = n1339[60]; // extract
  assign n2931 = n2928[7:1]; // extract
  assign n2932 = {n2930, n2931};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2933 = n2599 ? m_wr_reg : n2932;
  assign n2934 = n2933[0]; // extract
  assign n2935 = n1339[61]; // extract
  assign n2936 = n2933[7:1]; // extract
  assign n2937 = {n2935, n2936};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2938 = n2600 ? m_wr_reg : n2937;
  assign n2939 = n2938[0]; // extract
  assign n2940 = n1339[62]; // extract
  assign n2941 = n2938[7:1]; // extract
  assign n2942 = {n2940, n2941};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2943 = n2601 ? m_wr_reg : n2942;
  assign n2944 = n2943[0]; // extract
  assign n2945 = n1339[63]; // extract
  assign n2946 = n2943[7:1]; // extract
  assign n2947 = {n2945, n2946};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2948 = n2602 ? m_wr_reg : n2947;
  assign n2949 = n2948[0]; // extract
  assign n2950 = n1339[64]; // extract
  assign n2951 = n2948[7:1]; // extract
  assign n2952 = {n2950, n2951};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2953 = n2603 ? m_wr_reg : n2952;
  assign n2954 = n2953[0]; // extract
  assign n2955 = n1339[65]; // extract
  assign n2956 = n2953[7:1]; // extract
  assign n2957 = {n2955, n2956};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2958 = n2604 ? m_wr_reg : n2957;
  assign n2959 = n2958[0]; // extract
  assign n2960 = n1339[66]; // extract
  assign n2961 = n2958[7:1]; // extract
  assign n2962 = {n2960, n2961};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2963 = n2605 ? m_wr_reg : n2962;
  assign n2964 = n2963[0]; // extract
  assign n2965 = n1339[67]; // extract
  assign n2966 = n2963[7:1]; // extract
  assign n2967 = {n2965, n2966};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2968 = n2606 ? m_wr_reg : n2967;
  assign n2969 = n2968[0]; // extract
  assign n2970 = n1339[68]; // extract
  assign n2971 = n2968[7:1]; // extract
  assign n2972 = {n2970, n2971};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2973 = n2607 ? m_wr_reg : n2972;
  assign n2974 = n2973[0]; // extract
  assign n2975 = n1339[69]; // extract
  assign n2976 = n2973[7:1]; // extract
  assign n2977 = {n2975, n2976};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2978 = n2608 ? m_wr_reg : n2977;
  assign n2979 = n2978[0]; // extract
  assign n2980 = n1339[70]; // extract
  assign n2981 = n2978[7:1]; // extract
  assign n2982 = {n2980, n2981};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2983 = n2609 ? m_wr_reg : n2982;
  assign n2984 = n2983[0]; // extract
  assign n2985 = n1339[71]; // extract
  assign n2986 = n2983[7:1]; // extract
  assign n2987 = {n2985, n2986};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2988 = n2610 ? m_wr_reg : n2987;
  assign n2989 = n2988[0]; // extract
  assign n2990 = n1339[72]; // extract
  assign n2991 = n2988[7:1]; // extract
  assign n2992 = {n2990, n2991};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2993 = n2611 ? m_wr_reg : n2992;
  assign n2994 = n2993[0]; // extract
  assign n2995 = n1339[73]; // extract
  assign n2996 = n2993[7:1]; // extract
  assign n2997 = {n2995, n2996};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n2998 = n2612 ? m_wr_reg : n2997;
  assign n2999 = n2998[0]; // extract
  assign n3000 = n1339[74]; // extract
  assign n3001 = n2998[7:1]; // extract
  assign n3002 = {n3000, n3001};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3003 = n2613 ? m_wr_reg : n3002;
  assign n3004 = n3003[0]; // extract
  assign n3005 = n1339[75]; // extract
  assign n3006 = n3003[7:1]; // extract
  assign n3007 = {n3005, n3006};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3008 = n2614 ? m_wr_reg : n3007;
  assign n3009 = n3008[0]; // extract
  assign n3010 = n1339[76]; // extract
  assign n3011 = n3008[7:1]; // extract
  assign n3012 = {n3010, n3011};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3013 = n2615 ? m_wr_reg : n3012;
  assign n3014 = n3013[0]; // extract
  assign n3015 = n1339[77]; // extract
  assign n3016 = n3013[7:1]; // extract
  assign n3017 = {n3015, n3016};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3018 = n2616 ? m_wr_reg : n3017;
  assign n3019 = n3018[0]; // extract
  assign n3020 = n1339[78]; // extract
  assign n3021 = n3018[7:1]; // extract
  assign n3022 = {n3020, n3021};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3023 = n2617 ? m_wr_reg : n3022;
  assign n3024 = n3023[0]; // extract
  assign n3025 = n1339[79]; // extract
  assign n3026 = n3023[7:1]; // extract
  assign n3027 = {n3025, n3026};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3028 = n2618 ? m_wr_reg : n3027;
  assign n3029 = n3028[0]; // extract
  assign n3030 = n1339[80]; // extract
  assign n3031 = n3028[7:1]; // extract
  assign n3032 = {n3030, n3031};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3033 = n2619 ? m_wr_reg : n3032;
  assign n3034 = n3033[0]; // extract
  assign n3035 = n1339[81]; // extract
  assign n3036 = n3033[7:1]; // extract
  assign n3037 = {n3035, n3036};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3038 = n2620 ? m_wr_reg : n3037;
  assign n3039 = n3038[0]; // extract
  assign n3040 = n1339[82]; // extract
  assign n3041 = n3038[7:1]; // extract
  assign n3042 = {n3040, n3041};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3043 = n2621 ? m_wr_reg : n3042;
  assign n3044 = n3043[0]; // extract
  assign n3045 = n1339[83]; // extract
  assign n3046 = n3043[7:1]; // extract
  assign n3047 = {n3045, n3046};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3048 = n2622 ? m_wr_reg : n3047;
  assign n3049 = n3048[0]; // extract
  assign n3050 = n1339[84]; // extract
  assign n3051 = n3048[7:1]; // extract
  assign n3052 = {n3050, n3051};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3053 = n2623 ? m_wr_reg : n3052;
  assign n3054 = n3053[0]; // extract
  assign n3055 = n1339[85]; // extract
  assign n3056 = n3053[7:1]; // extract
  assign n3057 = {n3055, n3056};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3058 = n2624 ? m_wr_reg : n3057;
  assign n3059 = n3058[0]; // extract
  assign n3060 = n1339[86]; // extract
  assign n3061 = n3058[7:1]; // extract
  assign n3062 = {n3060, n3061};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3063 = n2625 ? m_wr_reg : n3062;
  assign n3064 = n3063[0]; // extract
  assign n3065 = n1339[87]; // extract
  assign n3066 = n3063[7:1]; // extract
  assign n3067 = {n3065, n3066};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3068 = n2626 ? m_wr_reg : n3067;
  assign n3069 = n3068[0]; // extract
  assign n3070 = n1339[88]; // extract
  assign n3071 = n3068[7:1]; // extract
  assign n3072 = {n3070, n3071};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3073 = n2627 ? m_wr_reg : n3072;
  assign n3074 = n3073[0]; // extract
  assign n3075 = n1339[89]; // extract
  assign n3076 = n3073[7:1]; // extract
  assign n3077 = {n3075, n3076};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3078 = n2628 ? m_wr_reg : n3077;
  assign n3079 = n3078[0]; // extract
  assign n3080 = n1339[90]; // extract
  assign n3081 = n3078[7:1]; // extract
  assign n3082 = {n3080, n3081};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3083 = n2629 ? m_wr_reg : n3082;
  assign n3084 = n3083[0]; // extract
  assign n3085 = n1339[91]; // extract
  assign n3086 = n3083[7:1]; // extract
  assign n3087 = {n3085, n3086};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3088 = n2630 ? m_wr_reg : n3087;
  assign n3089 = n3088[0]; // extract
  assign n3090 = n1339[92]; // extract
  assign n3091 = n3088[7:1]; // extract
  assign n3092 = {n3090, n3091};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3093 = n2631 ? m_wr_reg : n3092;
  assign n3094 = n3093[0]; // extract
  assign n3095 = n1339[93]; // extract
  assign n3096 = n3093[7:1]; // extract
  assign n3097 = {n3095, n3096};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3098 = n2632 ? m_wr_reg : n3097;
  assign n3099 = n3098[0]; // extract
  assign n3100 = n1339[94]; // extract
  assign n3101 = n3098[7:1]; // extract
  assign n3102 = {n3100, n3101};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3103 = n2633 ? m_wr_reg : n3102;
  assign n3104 = n3103[0]; // extract
  assign n3105 = n1339[95]; // extract
  assign n3106 = n3103[7:1]; // extract
  assign n3107 = {n3105, n3106};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3108 = n2634 ? m_wr_reg : n3107;
  assign n3109 = n3108[0]; // extract
  assign n3110 = n1339[96]; // extract
  assign n3111 = n3108[7:1]; // extract
  assign n3112 = {n3110, n3111};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3113 = n2635 ? m_wr_reg : n3112;
  assign n3114 = n3113[0]; // extract
  assign n3115 = n1339[97]; // extract
  assign n3116 = n3113[7:1]; // extract
  assign n3117 = {n3115, n3116};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3118 = n2636 ? m_wr_reg : n3117;
  assign n3119 = n3118[0]; // extract
  assign n3120 = n1339[98]; // extract
  assign n3121 = n3118[7:1]; // extract
  assign n3122 = {n3120, n3121};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3123 = n2637 ? m_wr_reg : n3122;
  assign n3124 = n3123[0]; // extract
  assign n3125 = n1339[99]; // extract
  assign n3126 = n3123[7:1]; // extract
  assign n3127 = {n3125, n3126};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3128 = n2638 ? m_wr_reg : n3127;
  assign n3129 = n3128[0]; // extract
  assign n3130 = n1339[100]; // extract
  assign n3131 = n3128[7:1]; // extract
  assign n3132 = {n3130, n3131};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3133 = n2639 ? m_wr_reg : n3132;
  assign n3134 = n3133[0]; // extract
  assign n3135 = n1339[101]; // extract
  assign n3136 = n3133[7:1]; // extract
  assign n3137 = {n3135, n3136};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3138 = n2640 ? m_wr_reg : n3137;
  assign n3139 = n3138[0]; // extract
  assign n3140 = n1339[102]; // extract
  assign n3141 = n3138[7:1]; // extract
  assign n3142 = {n3140, n3141};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3143 = n2641 ? m_wr_reg : n3142;
  assign n3144 = n3143[0]; // extract
  assign n3145 = n1339[103]; // extract
  assign n3146 = n3143[7:1]; // extract
  assign n3147 = {n3145, n3146};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3148 = n2642 ? m_wr_reg : n3147;
  assign n3149 = n3148[0]; // extract
  assign n3150 = n1339[104]; // extract
  assign n3151 = n3148[7:1]; // extract
  assign n3152 = {n3150, n3151};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3153 = n2643 ? m_wr_reg : n3152;
  assign n3154 = n3153[0]; // extract
  assign n3155 = n1339[105]; // extract
  assign n3156 = n3153[7:1]; // extract
  assign n3157 = {n3155, n3156};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3158 = n2644 ? m_wr_reg : n3157;
  assign n3159 = n3158[0]; // extract
  assign n3160 = n1339[106]; // extract
  assign n3161 = n3158[7:1]; // extract
  assign n3162 = {n3160, n3161};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3163 = n2645 ? m_wr_reg : n3162;
  assign n3164 = n3163[0]; // extract
  assign n3165 = n1339[107]; // extract
  assign n3166 = n3163[7:1]; // extract
  assign n3167 = {n3165, n3166};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3168 = n2646 ? m_wr_reg : n3167;
  assign n3169 = n3168[0]; // extract
  assign n3170 = n1339[108]; // extract
  assign n3171 = n3168[7:1]; // extract
  assign n3172 = {n3170, n3171};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3173 = n2647 ? m_wr_reg : n3172;
  assign n3174 = n3173[0]; // extract
  assign n3175 = n1339[109]; // extract
  assign n3176 = n3173[7:1]; // extract
  assign n3177 = {n3175, n3176};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3178 = n2648 ? m_wr_reg : n3177;
  assign n3179 = n3178[0]; // extract
  assign n3180 = n1339[110]; // extract
  assign n3181 = n3178[7:1]; // extract
  assign n3182 = {n3180, n3181};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3183 = n2649 ? m_wr_reg : n3182;
  assign n3184 = n3183[0]; // extract
  assign n3185 = n1339[111]; // extract
  assign n3186 = n3183[7:1]; // extract
  assign n3187 = {n3185, n3186};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3188 = n2650 ? m_wr_reg : n3187;
  assign n3189 = n3188[0]; // extract
  assign n3190 = n1339[112]; // extract
  assign n3191 = n3188[7:1]; // extract
  assign n3192 = {n3190, n3191};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3193 = n2651 ? m_wr_reg : n3192;
  assign n3194 = n3193[0]; // extract
  assign n3195 = n1339[113]; // extract
  assign n3196 = n3193[7:1]; // extract
  assign n3197 = {n3195, n3196};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3198 = n2652 ? m_wr_reg : n3197;
  assign n3199 = n3198[0]; // extract
  assign n3200 = n1339[114]; // extract
  assign n3201 = n3198[7:1]; // extract
  assign n3202 = {n3200, n3201};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3203 = n2653 ? m_wr_reg : n3202;
  assign n3204 = n3203[0]; // extract
  assign n3205 = n1339[115]; // extract
  assign n3206 = n3203[7:1]; // extract
  assign n3207 = {n3205, n3206};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3208 = n2654 ? m_wr_reg : n3207;
  assign n3209 = n3208[0]; // extract
  assign n3210 = n1339[116]; // extract
  assign n3211 = n3208[7:1]; // extract
  assign n3212 = {n3210, n3211};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3213 = n2655 ? m_wr_reg : n3212;
  assign n3214 = n3213[0]; // extract
  assign n3215 = n1339[117]; // extract
  assign n3216 = n3213[7:1]; // extract
  assign n3217 = {n3215, n3216};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3218 = n2656 ? m_wr_reg : n3217;
  assign n3219 = n3218[0]; // extract
  assign n3220 = n1339[118]; // extract
  assign n3221 = n3218[7:1]; // extract
  assign n3222 = {n3220, n3221};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3223 = n2657 ? m_wr_reg : n3222;
  assign n3224 = n3223[0]; // extract
  assign n3225 = n1339[119]; // extract
  assign n3226 = n3223[7:1]; // extract
  assign n3227 = {n3225, n3226};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3228 = n2658 ? m_wr_reg : n3227;
  assign n3229 = n3228[0]; // extract
  assign n3230 = n1339[120]; // extract
  assign n3231 = n3228[7:1]; // extract
  assign n3232 = {n3230, n3231};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3233 = n2659 ? m_wr_reg : n3232;
  assign n3234 = n3233[0]; // extract
  assign n3235 = n1339[121]; // extract
  assign n3236 = n3233[7:1]; // extract
  assign n3237 = {n3235, n3236};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3238 = n2660 ? m_wr_reg : n3237;
  assign n3239 = n3238[0]; // extract
  assign n3240 = n1339[122]; // extract
  assign n3241 = n3238[7:1]; // extract
  assign n3242 = {n3240, n3241};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3243 = n2661 ? m_wr_reg : n3242;
  assign n3244 = n3243[0]; // extract
  assign n3245 = n1339[123]; // extract
  assign n3246 = n3243[7:1]; // extract
  assign n3247 = {n3245, n3246};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3248 = n2662 ? m_wr_reg : n3247;
  assign n3249 = n3248[0]; // extract
  assign n3250 = n1339[124]; // extract
  assign n3251 = n3248[7:1]; // extract
  assign n3252 = {n3250, n3251};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3253 = n2663 ? m_wr_reg : n3252;
  assign n3254 = n3253[0]; // extract
  assign n3255 = n1339[125]; // extract
  assign n3256 = n3253[7:1]; // extract
  assign n3257 = {n3255, n3256};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3258 = n2664 ? m_wr_reg : n3257;
  assign n3259 = n3258[0]; // extract
  assign n3260 = n1339[126]; // extract
  assign n3261 = n3258[7:1]; // extract
  assign n3262 = {n3260, n3261};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3263 = n2665 ? m_wr_reg : n3262;
  assign n3264 = n3263[0]; // extract
  assign n3265 = n1339[127]; // extract
  assign n3266 = n3263[7:1]; // extract
  assign n3267 = {n3265, n3266};
  /* ../rtl/TMS5220.vhd:860:33  */
  assign n3268 = n2666 ? m_wr_reg : n3267;
  assign n3269 = {n3268, n3264, n3259, n3254, n3249, n3244, n3239, n3234, n3229, n3224, n3219, n3214, n3209, n3204, n3199, n3194, n3189, n3184, n3179, n3174, n3169, n3164, n3159, n3154, n3149, n3144, n3139, n3134, n3129, n3124, n3119, n3114, n3109, n3104, n3099, n3094, n3089, n3084, n3079, n3074, n3069, n3064, n3059, n3054, n3049, n3044, n3039, n3034, n3029, n3024, n3019, n3014, n3009, n3004, n2999, n2994, n2989, n2984, n2979, n2974, n2969, n2964, n2959, n2954, n2949, n2944, n2939, n2934, n2929, n2924, n2919, n2914, n2909, n2904, n2899, n2894, n2889, n2884, n2879, n2874, n2869, n2864, n2859, n2854, n2849, n2844, n2839, n2834, n2829, n2824, n2819, n2814, n2809, n2804, n2799, n2794, n2789, n2784, n2779, n2774, n2769, n2764, n2759, n2754, n2749, n2744, n2739, n2734, n2729, n2724, n2719, n2714, n2709, n2704, n2699, n2694, n2689, n2684, n2679, n2674, n2669};
endmodule

