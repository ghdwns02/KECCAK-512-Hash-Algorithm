`define rot_up(in, n) {in[63-n:0], in[63:63-n+1]}
`define rot_up_1(in) {in[62:0], in[63]}

module round(
    input [1599:0] data_in,
    input [63:0] round_const_1,
    input [63:0] round_const_2,
    output [1599:0] round_out
    );

wire [63:0] a00, a10, a20, a30, a40, a01, a11, a21, a31, a41, a02, a12, a22, a32, a42, a03, a13, a23, a33, a43, a04, a14, a24, a34, a44;
wire [63:0] b0, b1, b2, b3, b4;
wire [63:0] c00, c10, c20, c30, c40, c01, c11, c21, c31, c41, c02, c12, c22, c32, c42, c03, c13, c23, c33, c43, c04, c14, c24, c34, c44;
wire [63:0] d00, d10, d20, d30, d40, d01, d11, d21, d31, d41, d02, d12, d22, d32, d42, d03, d13, d23, d33, d43, d04, d14, d24, d34, d44;
wire [63:0] e00, e10, e20, e30, e40, e01, e11, e21, e31, e41, e02, e12, e22, e32, e42, e03, e13, e23, e33, e43, e04, e14, e24, e34, e44;
wire [63:0] f00, f10, f20, f30, f40, f01, f11, f21, f31, f41, f02, f12, f22, f32, f42, f03, f13, f23, f33, f43, f04, f14, f24, f34, f44;
wire [63:0] g00, g10, g20, g30, g40, g01, g11, g21, g31, g41, g02, g12, g22, g32, g42, g03, g13, g23, g33, g43, g04, g14, g24, g34, g44;

wire [63:0] bb0, bb1, bb2, bb3, bb4;
wire [63:0] cc00, cc10, cc20, cc30, cc40, cc01, cc11, cc21, cc31, cc41, cc02, cc12, cc22, cc32, cc42, cc03, cc13, cc23, cc33, cc43, cc04, cc14, cc24, cc34, cc44;
wire [63:0] dd00, dd10, dd20, dd30, dd40, dd01, dd11, dd21, dd31, dd41, dd02, dd12, dd22, dd32, dd42, dd03, dd13, dd23, dd33, dd43, dd04, dd14, dd24, dd34, dd44;
wire [63:0] ee00, ee10, ee20, ee30, ee40, ee01, ee11, ee21, ee31, ee41, ee02, ee12, ee22, ee32, ee42, ee03, ee13, ee23, ee33, ee43, ee04, ee14, ee24, ee34, ee44;
wire [63:0] ff00, ff10, ff20, ff30, ff40, ff01, ff11, ff21, ff31, ff41, ff02, ff12, ff22, ff32, ff42, ff03, ff13, ff23, ff33, ff43, ff04, ff14, ff24, ff34, ff44;
wire [63:0] gg00, gg10, gg20, gg30, gg40, gg01, gg11, gg21, gg31, gg41, gg02, gg12, gg22, gg32, gg42, gg03, gg13, gg23, gg33, gg43, gg04, gg14, gg24, gg34, gg44;

assign a00 = data_in[1599:1536]; assign a10 = data_in[1535:1472]; assign a20 = data_in[1471:1408]; assign a30 = data_in[1407:1344]; assign a40 = data_in[1343:1280];
assign a01 = data_in[1279:1216]; assign a11 = data_in[1215:1152]; assign a21 = data_in[1151:1088]; assign a31 = data_in[1087:1024]; assign a41 = data_in[1023: 960];
assign a02 = data_in[ 959: 896]; assign a12 = data_in[ 895: 832]; assign a22 = data_in[ 831: 768]; assign a32 = data_in[ 767: 704]; assign a42 = data_in[ 703: 640];
assign a03 = data_in[ 639: 576]; assign a13 = data_in[ 575: 512]; assign a23 = data_in[ 511: 448]; assign a33 = data_in[ 447: 384]; assign a43 = data_in[ 383: 320];
assign a04 = data_in[ 319: 256]; assign a14 = data_in[ 255: 192]; assign a24 = data_in[ 191: 128]; assign a34 = data_in[ 127:  64]; assign a44 = data_in[  63:   0];

assign b0 = a00^a01^a02^a03^a04; assign b1 = a10^a11^a12^a13^a14; assign b2 = a20^a21^a22^a23^a24; assign b3 = a30^a31^a32^a33^a34; assign b4 = a40^a41^a42^a43^a44;
assign c00 = a00 ^ b4 ^ `rot_up_1(b1); assign c10 = a10 ^ b0 ^ `rot_up_1(b2); assign c20 = a20 ^ b1 ^ `rot_up_1(b3); assign c30 = a30 ^ b2 ^ `rot_up_1(b4); assign c40 = a40 ^ b3 ^ `rot_up_1(b0);
assign c01 = a01 ^ b4 ^ `rot_up_1(b1); assign c11 = a11 ^ b0 ^ `rot_up_1(b2); assign c21 = a21 ^ b1 ^ `rot_up_1(b3); assign c31 = a31 ^ b2 ^ `rot_up_1(b4); assign c41 = a41 ^ b3 ^ `rot_up_1(b0);
assign c02 = a02 ^ b4 ^ `rot_up_1(b1); assign c12 = a12 ^ b0 ^ `rot_up_1(b2); assign c22 = a22 ^ b1 ^ `rot_up_1(b3); assign c32 = a32 ^ b2 ^ `rot_up_1(b4); assign c42 = a42 ^ b3 ^ `rot_up_1(b0);
assign c03 = a03 ^ b4 ^ `rot_up_1(b1); assign c13 = a13 ^ b0 ^ `rot_up_1(b2); assign c23 = a23 ^ b1 ^ `rot_up_1(b3); assign c33 = a33 ^ b2 ^ `rot_up_1(b4); assign c43 = a43 ^ b3 ^ `rot_up_1(b0);
assign c04 = a04 ^ b4 ^ `rot_up_1(b1); assign c14 = a14 ^ b0 ^ `rot_up_1(b2); assign c24 = a24 ^ b1 ^ `rot_up_1(b3); assign c34 = a34 ^ b2 ^ `rot_up_1(b4); assign c44 = a44 ^ b3 ^ `rot_up_1(b0);

assign d00 = c00;               assign d10 = `rot_up_1(c10); assign d20 = `rot_up(c20, 62); assign d30 = `rot_up(c30, 28); assign d40 = `rot_up(c40, 27);
assign d01 = `rot_up(c01, 36);  assign d11 = `rot_up(c11, 44); assign d21 = `rot_up(c21, 6);  assign d31 = `rot_up(c31, 55); assign d41 = `rot_up(c41, 20);
assign d02 = `rot_up(c02, 3);   assign d12 = `rot_up(c12, 10); assign d22 = `rot_up(c22, 43); assign d32 = `rot_up(c32, 25); assign d42 = `rot_up(c42, 39);
assign d03 = `rot_up(c03, 41);  assign d13 = `rot_up(c13, 45); assign d23 = `rot_up(c23, 15); assign d33 = `rot_up(c33, 21); assign d43 = `rot_up(c43, 8);
assign d04 = `rot_up(c04, 18);  assign d14 = `rot_up(c14, 2);  assign d24 = `rot_up(c24, 61); assign d34 = `rot_up(c34, 56); assign d44 = `rot_up(c44, 14);

assign e00=d00; assign e10=d11; assign e20=d22; assign e30=d33; assign e40=d44;
assign e01=d30; assign e11=d41; assign e21=d02; assign e31=d13; assign e41=d24;
assign e02=d10; assign e12=d21; assign e22=d32; assign e32=d43; assign e42=d04;
assign e03=d40; assign e13=d01; assign e23=d12; assign e33=d23; assign e43=d34;
assign e04=d20; assign e14=d31; assign e24=d42; assign e34=d03; assign e44=d14;

assign f00 = e00 ^ ((~e10) & e20); assign f10 = e10 ^ ((~e20) & e30); assign f20 = e20 ^ ((~e30) & e40); assign f30 = e30 ^ ((~e40) & e00); assign f40 = e40 ^ ((~e00) & e10);
assign f01 = e01 ^ ((~e11) & e21); assign f11 = e11 ^ ((~e21) & e31); assign f21 = e21 ^ ((~e31) & e41); assign f31 = e31 ^ ((~e41) & e01); assign f41 = e41 ^ ((~e01) & e11);
assign f02 = e02 ^ ((~e12) & e22); assign f12 = e12 ^ ((~e22) & e32); assign f22 = e22 ^ ((~e32) & e42); assign f32 = e32 ^ ((~e42) & e02); assign f42 = e42 ^ ((~e02) & e12);
assign f03 = e03 ^ ((~e13) & e23); assign f13 = e13 ^ ((~e23) & e33); assign f23 = e23 ^ ((~e33) & e43); assign f33 = e33 ^ ((~e43) & e03); assign f43 = e43 ^ ((~e03) & e13);
assign f04 = e04 ^ ((~e14) & e24); assign f14 = e14 ^ ((~e24) & e34); assign f24 = e24 ^ ((~e34) & e44); assign f34 = e34 ^ ((~e44) & e04); assign f44 = e44 ^ ((~e04) & e14);

assign g00 = f00 ^ round_const_1;
assign g10=f10; assign g20=f20; assign g30=f30; assign g40=f40;
assign g01=f01; assign g11=f11; assign g21=f21; assign g31=f31; assign g41=f41;
assign g02=f02; assign g12=f12; assign g22=f22; assign g32=f32; assign g42=f42;
assign g03=f03; assign g13=f13; assign g23=f23; assign g33=f33; assign g43=f43;
assign g04=f04; assign g14=f14; assign g24=f24; assign g34=f34; assign g44=f44;

assign bb0 = g00^g01^g02^g03^g04; assign bb1 = g10^g11^g12^g13^g14; assign bb2 = g20^g21^g22^g23^g24; assign bb3 = g30^g31^g32^g33^g34; assign bb4 = g40^g41^g42^g43^g44;
assign cc00 = g00 ^ bb4 ^ `rot_up_1(bb1); assign cc10 = g10 ^ bb0 ^ `rot_up_1(bb2); assign cc20 = g20 ^ bb1 ^ `rot_up_1(bb3); assign cc30 = g30 ^ bb2 ^ `rot_up_1(bb4); assign cc40 = g40 ^ bb3 ^ `rot_up_1(bb0);
assign cc01 = g01 ^ bb4 ^ `rot_up_1(bb1); assign cc11 = g11 ^ bb0 ^ `rot_up_1(bb2); assign cc21 = g21 ^ bb1 ^ `rot_up_1(bb3); assign cc31 = g31 ^ bb2 ^ `rot_up_1(bb4); assign cc41 = g41 ^ bb3 ^ `rot_up_1(bb0);
assign cc02 = g02 ^ bb4 ^ `rot_up_1(bb1); assign cc12 = g12 ^ bb0 ^ `rot_up_1(bb2); assign cc22 = g22 ^ bb1 ^ `rot_up_1(bb3); assign cc32 = g32 ^ bb2 ^ `rot_up_1(bb4); assign cc42 = g42 ^ bb3 ^ `rot_up_1(bb0);
assign cc03 = g03 ^ bb4 ^ `rot_up_1(bb1); assign cc13 = g13 ^ bb0 ^ `rot_up_1(bb2); assign cc23 = g23 ^ bb1 ^ `rot_up_1(bb3); assign cc33 = g33 ^ bb2 ^ `rot_up_1(bb4); assign cc43 = g43 ^ bb3 ^ `rot_up_1(bb0);
assign cc04 = g04 ^ bb4 ^ `rot_up_1(bb1); assign cc14 = g14 ^ bb0 ^ `rot_up_1(bb2); assign cc24 = g24 ^ bb1 ^ `rot_up_1(bb3); assign cc34 = g34 ^ bb2 ^ `rot_up_1(bb4); assign cc44 = g44 ^ bb3 ^ `rot_up_1(bb0);

assign dd00 = cc00;               assign dd10 = `rot_up_1(cc10); assign dd20 = `rot_up(cc20, 62); assign dd30 = `rot_up(cc30, 28); assign dd40 = `rot_up(cc40, 27);
assign dd01 = `rot_up(cc01, 36);  assign dd11 = `rot_up(cc11, 44); assign dd21 = `rot_up(cc21, 6);  assign dd31 = `rot_up(cc31, 55); assign dd41 = `rot_up(cc41, 20);
assign dd02 = `rot_up(cc02, 3);   assign dd12 = `rot_up(cc12, 10); assign dd22 = `rot_up(cc22, 43); assign dd32 = `rot_up(cc32, 25); assign dd42 = `rot_up(cc42, 39);
assign dd03 = `rot_up(cc03, 41);  assign dd13 = `rot_up(cc13, 45); assign dd23 = `rot_up(cc23, 15); assign dd33 = `rot_up(cc33, 21); assign dd43 = `rot_up(cc43, 8);
assign dd04 = `rot_up(cc04, 18);  assign dd14 = `rot_up(cc14, 2);  assign dd24 = `rot_up(cc24, 61); assign dd34 = `rot_up(cc34, 56); assign dd44 = `rot_up(cc44, 14);

assign ee00=dd00; assign ee10=dd11; assign ee20=dd22; assign ee30=dd33; assign ee40=dd44;
assign ee01=dd30; assign ee11=dd41; assign ee21=dd02; assign ee31=dd13; assign ee41=dd24;
assign ee02=dd10; assign ee12=dd21; assign ee22=dd32; assign ee32=dd43; assign ee42=dd04;
assign ee03=dd40; assign ee13=dd01; assign ee23=dd12; assign ee33=dd23; assign ee43=dd34;
assign ee04=dd20; assign ee14=dd31; assign ee24=dd42; assign ee34=dd03; assign ee44=dd14;

assign ff00 = ee00 ^ ((~ee10) & ee20); assign ff10 = ee10 ^ ((~ee20) & ee30); assign ff20 = ee20 ^ ((~ee30) & ee40); assign ff30 = ee30 ^ ((~ee40) & ee00); assign ff40 = ee40 ^ ((~ee00) & ee10);
assign ff01 = ee01 ^ ((~ee11) & ee21); assign ff11 = ee11 ^ ((~ee21) & ee31); assign ff21 = ee21 ^ ((~ee31) & ee41); assign ff31 = ee31 ^ ((~ee41) & ee01); assign ff41 = ee41 ^ ((~ee01) & ee11);
assign ff02 = ee02 ^ ((~ee12) & ee22); assign ff12 = ee12 ^ ((~ee22) & ee32); assign ff22 = ee22 ^ ((~ee32) & ee42); assign ff32 = ee32 ^ ((~ee42) & ee02); assign ff42 = ee42 ^ ((~ee02) & ee12);
assign ff03 = ee03 ^ ((~ee13) & ee23); assign ff13 = ee13 ^ ((~ee23) & ee33); assign ff23 = ee23 ^ ((~ee33) & ee43); assign ff33 = ee33 ^ ((~ee43) & ee03); assign ff43 = ee43 ^ ((~ee03) & ee13);
assign ff04 = ee04 ^ ((~ee14) & ee24); assign ff14 = ee14 ^ ((~ee24) & ee34); assign ff24 = ee24 ^ ((~ee34) & ee44); assign ff34 = ee34 ^ ((~ee44) & ee04); assign ff44 = ee44 ^ ((~ee04) & ee14);

assign gg00 = ff00 ^ round_const_2;
assign gg10=ff10; assign gg20=ff20; assign gg30=ff30; assign gg40=ff40;
assign gg01=ff01; assign gg11=ff11; assign gg21=ff21; assign gg31=ff31; assign gg41=ff41;
assign gg02=ff02; assign gg12=ff12; assign gg22=ff22; assign gg32=ff32; assign gg42=ff42;
assign gg03=ff03; assign gg13=ff13; assign gg23=ff23; assign gg33=ff33; assign gg43=ff43;
assign gg04=ff04; assign gg14=ff14; assign gg24=ff24; assign gg34=ff34; assign gg44=ff44;

assign round_out = {gg00, gg10, gg20, gg30, gg40,
              gg01, gg11, gg21, gg31, gg41,
              gg02, gg12, gg22, gg32, gg42,
              gg03, gg13, gg23, gg33, gg43,
              gg04, gg14, gg24, gg34, gg44};

endmodule

`undef rot_up
`undef rot_up_1