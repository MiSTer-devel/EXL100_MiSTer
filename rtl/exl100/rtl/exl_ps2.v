//============================================================================
// Teclado PS/2 -> canal del mando MC14497 del EXL 100
//
// El teclado real solo transmite una tecla a la vez: los modificadores
// (SHIFT, CTL, FCT, LOCK) se pulsan y sueltan antes de la tecla. Aqui, si
// se pulsa una tecla con SHIFT/CTL/ALT mantenidos, se envia primero el
// modificador como tecla propia (unos 100 ms) y despues la tecla, que se
// mantiene mientras siga pulsada (repeticion a cargo del emisor).
//
// Entrada: key_strobe/key_code/key_pressed/key_extended de user_io (set 2).
// Salida: canal 0-61 (63 = ninguna).
//
// Canales (tabla de MAME, confirmada con la ROM del 7020):
//   0 Z   1 arriba 2 derecha 3 abajo 4 izquierda 5 E 6 espacio 7 =
//   8 CTL 9 LOCK 10 X 11 / 12 ESC 13 R 14 , 15 FCT
//  16 TAB 17 HOME 18 V 19 ' 20 1 21 6 22 8 23 0
//  24 A 25 borrar 26 C 27 . 28 2 29 3 30 9 31 -
//  32 SHIFT 33 O 34 H 35 ] 36 T 37 M 38 N 39 G
//  40 S 41 U 42 K 43 \ 44 Y 46 B 47 D
//  48 W 49 P 50 J 51 [ 52 4 53 7 54 ALT der 55 F
//  56 Q 57 I 58 L 59 ENTER 60 5 61 :
//============================================================================
`default_nettype none

module exl_ps2 #(
    parameter CLK_HZ = 29000000
) (
    input  wire       clk,
    input  wire       reset_n,
    input  wire       key_strobe,
    input  wire [7:0] key_code,
    input  wire       key_pressed,
    input  wire       key_extended,
    input  wire       espanol,       // 1: mapa por caracter (teclado de PC espanol, o de EE. UU. si us=1)
    input  wire       us,            // con espanol=1: tabla de caracteres de un teclado de PC de EE. UU.
    input  wire       amper,         // 1: Exeltel/Amper (n~, N~, !~, ?~ y vocales con tilde)
    output reg  [5:0] canal
);

function [5:0] mapa; input [7:0] c; input ext;
    if (ext) case (c)
        8'h75: mapa = 6'd1;   // arriba
        8'h74: mapa = 6'd2;   // derecha
        8'h72: mapa = 6'd3;   // abajo
        8'h6B: mapa = 6'd4;   // izquierda
        8'h6C: mapa = 6'd17;  // inicio -> HOME
        8'h71: mapa = 6'd25;  // supr -> borrar (borra el caracter bajo el cursor)
        8'h11: mapa = 6'd54;  // alt derecho
        8'h14: mapa = 6'd8;   // ctrl derecho -> CTL
        8'h5A: mapa = 6'd59;  // intro del teclado numerico
        default: mapa = 6'd63;
    endcase else case (c)
        8'h1A: mapa = 6'd0;   // Z
        8'h24: mapa = 6'd5;   // E
        8'h29: mapa = 6'd6;   // espacio
        8'h55: mapa = 6'd7;   // =
        8'h14: mapa = 6'd8;   // ctrl -> CTL
        8'h58: mapa = 6'd9;   // bloq mayus -> LOCK
        8'h22: mapa = 6'd10;  // X
        8'h4A: mapa = 6'd11;  // /
        8'h76: mapa = 6'd12;  // esc
        8'h2D: mapa = 6'd13;  // R
        8'h41: mapa = 6'd14;  // ,
        8'h11: mapa = 6'd15;  // alt izquierdo -> FCT
        8'h0D: mapa = 6'd16;  // tab
        8'h2A: mapa = 6'd18;  // V
        8'h52: mapa = 6'd19;  // '
        8'h16: mapa = 6'd20;  // 1
        8'h36: mapa = 6'd21;  // 6
        8'h3E: mapa = 6'd22;  // 8
        8'h45: mapa = 6'd23;  // 0
        8'h1C: mapa = 6'd24;  // A
        8'h66: mapa = 6'd4;   // retroceso -> izquierda y luego borrar (ver bs_pend)
        8'h21: mapa = 6'd26;  // C
        8'h49: mapa = 6'd27;  // .
        8'h1E: mapa = 6'd28;  // 2
        8'h26: mapa = 6'd29;  // 3
        8'h46: mapa = 6'd30;  // 9
        8'h4E: mapa = 6'd31;  // -
        8'h12, 8'h59: mapa = 6'd32;  // shift
        8'h44: mapa = 6'd33;  // O
        8'h33: mapa = 6'd34;  // H
        8'h5B: mapa = 6'd35;  // ]
        8'h2C: mapa = 6'd36;  // T
        8'h3A: mapa = 6'd37;  // M
        8'h31: mapa = 6'd38;  // N
        8'h34: mapa = 6'd39;  // G
        8'h1B: mapa = 6'd40;  // S
        8'h3C: mapa = 6'd41;  // U
        8'h42: mapa = 6'd42;  // K
        8'h5D: mapa = 6'd43;  // \
        8'h35: mapa = 6'd44;  // Y
        8'h32: mapa = 6'd46;  // B
        8'h23: mapa = 6'd47;  // D
        8'h1D: mapa = 6'd48;  // W
        8'h4D: mapa = 6'd49;  // P
        8'h3B: mapa = 6'd50;  // J
        8'h54: mapa = 6'd51;  // [
        8'h25: mapa = 6'd52;  // 4
        8'h3D: mapa = 6'd53;  // 7
        8'h2B: mapa = 6'd55;  // F
        8'h15: mapa = 6'd56;  // Q
        8'h43: mapa = 6'd57;  // I
        8'h4B: mapa = 6'd58;  // L
        8'h5A: mapa = 6'd59;  // intro
        8'h2E: mapa = 6'd60;  // 5
        8'h4C: mapa = 6'd61;  // ; -> :
        default: mapa = 6'd63;
    endcase
endfunction


//----------------------------------------------------------------------------
// Teclado espanol de PC. Cada tecla (con SHIFT o AltGr) es un caracter; se
// busca que canal y que tabla del 7041 lo dan. Tablas del 7041 (F6A2 / F6E2):
// sin LOCK, la tecla sola da la tabla "may" (mayusculas, cifras) y con SHIFT
// la "min" (minusculas, simbolos); LOCK lo invierte. Caracteres del Amper
// (firmware del 7042, hacer_7042.py) con CTL + canal.
// Codigos internos: ASCII, e acentuada = 11, c cedilla = 14, y E0-E8 para los
// del Amper (en pantalla: n~ 7C, N~ 5C, !~ 5B, ?~ 5D, a' 0F, i' 12, o' 15, u' 1C, u" 1A).
//----------------------------------------------------------------------------
localparam [7:0] C_E_AG = 8'h11,      // codigos internos (el Amper los muestra en 7C 5C 5B 5D 0F 12 15 1C 1A)
                 C_NN = 8'hE0, C_NNM = 8'hE1, C_ADM = 8'hE2, C_INT = 8'hE3,
                 C_A_AG = 8'hE4, C_I_AG = 8'hE5, C_O_AG = 8'hE6, C_U_AG = 8'hE7, C_U_DI = 8'hE8,
                 M_AGUDO = 8'hF1, M_DIER = 8'hF2;     // teclas muertas

// caracter de una tecla del PC espanol (0 = ninguno, o es letra/especial)
function [7:0] caracter; input [7:0] c; input ext, sh, gr;
    caracter = 8'h00;
    if (ext) case (c)
        8'h4A: caracter = 8'h2F;
        default: ;
    endcase else if (gr) case (c)
        8'h0E: caracter = 8'h5C;
        8'h1E: caracter = 8'h40;
        8'h26: caracter = 8'h23;
        8'h25: caracter = 8'h7E;
        8'h54: caracter = 8'h5B;
        8'h5B: caracter = 8'h5D;
        default: ;
    endcase else case (c)
        8'h16: caracter = sh ? 8'h21 : 8'h31;
        8'h1E: caracter = sh ? 8'h22 : 8'h32;
        8'h26: caracter = sh ? 8'h00 : 8'h33;
        8'h25: caracter = sh ? 8'h24 : 8'h34;
        8'h2E: caracter = sh ? 8'h25 : 8'h35;
        8'h36: caracter = sh ? 8'h26 : 8'h36;
        8'h3D: caracter = sh ? 8'h2F : 8'h37;
        8'h3E: caracter = sh ? 8'h28 : 8'h38;
        8'h46: caracter = sh ? 8'h29 : 8'h39;
        8'h45: caracter = sh ? 8'h3D : 8'h30;
        8'h4E: caracter = sh ? 8'h3F : 8'h27;
        8'h55: caracter = sh ? C_INT : C_ADM;
        8'h54: caracter = sh ? 8'h5E : 8'h00;
        8'h5B: caracter = sh ? 8'h2A : 8'h2B;
        8'h4C: caracter = sh ? C_NNM : C_NN;
        8'h52: caracter = sh ? M_DIER : M_AGUDO;
        8'h5D: caracter = sh ? 8'h00 : 8'h14;           // c cedilla
        8'h61: caracter = sh ? 8'h3E : 8'h3C;
        8'h41: caracter = sh ? 8'h3B : 8'h2C;
        8'h49: caracter = sh ? 8'h3A : 8'h2E;
        8'h4A: caracter = sh ? 8'h5F : 8'h2D;
        // teclado numerico
        8'h70: caracter = 8'h30; 8'h69: caracter = 8'h31; 8'h72: caracter = 8'h32; 8'h7A: caracter = 8'h33;
        8'h6B: caracter = 8'h34; 8'h73: caracter = 8'h35; 8'h74: caracter = 8'h36; 8'h6C: caracter = 8'h37;
        8'h75: caracter = 8'h38; 8'h7D: caracter = 8'h39; 8'h71: caracter = 8'h2E;
        8'h79: caracter = 8'h2B; 8'h7B: caracter = 8'h2D; 8'h7C: caracter = 8'h2A;
        default: ;
    endcase
endfunction

// caracter de una tecla del PC de EE. UU. (sin teclas muertas ni AltGr)
function [7:0] caracter_us; input [7:0] c; input ext, sh;
    caracter_us = 8'h00;
    if (ext) case (c)
        8'h4A: caracter_us = 8'h2F;                      // / del teclado numerico
        default: ;
    endcase else case (c)
        8'h16: caracter_us = sh ? 8'h21 : 8'h31;         // 1 !
        8'h1E: caracter_us = sh ? 8'h40 : 8'h32;         // 2 @
        8'h26: caracter_us = sh ? 8'h23 : 8'h33;         // 3 #
        8'h25: caracter_us = sh ? 8'h24 : 8'h34;         // 4 $
        8'h2E: caracter_us = sh ? 8'h25 : 8'h35;         // 5 %
        8'h36: caracter_us = sh ? 8'h5E : 8'h36;         // 6 ^
        8'h3D: caracter_us = sh ? 8'h26 : 8'h37;         // 7 &
        8'h3E: caracter_us = sh ? 8'h2A : 8'h38;         // 8 *
        8'h46: caracter_us = sh ? 8'h28 : 8'h39;         // 9 (
        8'h45: caracter_us = sh ? 8'h29 : 8'h30;         // 0 )
        8'h4E: caracter_us = sh ? 8'h5F : 8'h2D;         // - _
        8'h55: caracter_us = sh ? 8'h2B : 8'h3D;         // = +
        8'h54: caracter_us = sh ? 8'h00 : 8'h5B;         // [
        8'h5B: caracter_us = sh ? 8'h00 : 8'h5D;         // ]
        8'h5D: caracter_us = sh ? 8'h00 : 8'h5C;         // backslash
        8'h61: caracter_us = sh ? 8'h00 : 8'h5C;         // backslash (tecla ISO)
        8'h4C: caracter_us = sh ? 8'h3A : 8'h3B;         // ; :
        8'h52: caracter_us = sh ? 8'h22 : 8'h27;         // ' "
        8'h0E: caracter_us = sh ? 8'h7E : 8'h00;         // ~
        8'h41: caracter_us = sh ? 8'h3C : 8'h2C;         // , <
        8'h49: caracter_us = sh ? 8'h3E : 8'h2E;         // . >
        8'h4A: caracter_us = sh ? 8'h3F : 8'h2F;         // / ?
        // teclado numerico
        8'h70: caracter_us = 8'h30; 8'h69: caracter_us = 8'h31; 8'h72: caracter_us = 8'h32; 8'h7A: caracter_us = 8'h33;
        8'h6B: caracter_us = 8'h34; 8'h73: caracter_us = 8'h35; 8'h74: caracter_us = 8'h36; 8'h6C: caracter_us = 8'h37;
        8'h75: caracter_us = 8'h38; 8'h7D: caracter_us = 8'h39; 8'h71: caracter_us = 8'h2E;
        8'h79: caracter_us = 8'h2B; 8'h7B: caracter_us = 8'h2D; 8'h7C: caracter_us = 8'h2A;
        default: ;
    endcase
endfunction

// canal y tabla del EXL para un caracter: {valido, ctl, min, canal[5:0]}
function [8:0] exl; input [7:0] ch; input am;
    case (ch)
        8'h31: exl = {3'b100, 6'd20}; 8'h32: exl = {3'b100, 6'd28}; 8'h33: exl = {3'b100, 6'd29};
        8'h34: exl = {3'b100, 6'd52}; 8'h35: exl = {3'b100, 6'd60}; 8'h36: exl = {3'b100, 6'd21};
        8'h37: exl = {3'b100, 6'd53}; 8'h38: exl = {3'b100, 6'd22}; 8'h39: exl = {3'b100, 6'd30};
        8'h30: exl = {3'b100, 6'd23};
        8'h26: exl = {3'b101, 6'd20}; C_E_AG: exl = {3'b101, 6'd28}; 8'h22: exl = {3'b101, 6'd29};
        8'h27: exl = {3'b101, 6'd52}; 8'h28: exl = {3'b101, 6'd60}; 8'h24: exl = {3'b101, 6'd21};
        8'h21: exl = {3'b101, 6'd22}; 8'h14: exl = {3'b101, 6'd30};
        8'h5F: exl = {3'b100, 6'd7};  8'h2D: exl = {3'b101, 6'd7};
        8'h2F: exl = {3'b100, 6'd11}; 8'h3A: exl = {3'b101, 6'd11};
        8'h3F: exl = {3'b100, 6'd14}; 8'h2C: exl = {3'b101, 6'd14};
        8'h2B: exl = {3'b100, 6'd19}; 8'h3D: exl = {3'b101, 6'd19};
        8'h2E: exl = {3'b100, 6'd27}; 8'h3B: exl = {3'b101, 6'd27};
        8'h23: exl = {3'b100, 6'd31}; 8'h29: exl = {3'b101, 6'd31};
        8'h3C: exl = {3'b100, 6'd35}; 8'h5B: exl = {3'b101, 6'd35};
        8'h3E: exl = {3'b100, 6'd43}; 8'h5D: exl = {3'b101, 6'd43};
        8'h7E: exl = {3'b100, 6'd51}; 8'h5E: exl = {3'b101, 6'd51};
        8'h2A: exl = {3'b100, 6'd54}; 8'h5C: exl = {3'b101, 6'd54};
        8'h25: exl = {3'b100, 6'd61}; 8'h40: exl = {3'b101, 6'd61};
        // solo en el Amper (CTL + canal)
        C_NN:   exl = am ? {3'b110, 6'd7}  : 9'd0;
        C_NNM:  exl = am ? {3'b110, 6'd11} : 9'd0;
        C_ADM:  exl = am ? {3'b110, 6'd19} : 9'd0;
        C_INT:  exl = am ? {3'b110, 6'd14} : 9'd0;
        C_A_AG: exl = am ? {3'b110, 6'd27} : 9'd0;
        C_I_AG: exl = am ? {3'b110, 6'd31} : 9'd0;
        C_O_AG: exl = am ? {3'b110, 6'd45} : 9'd0;
        C_U_AG: exl = am ? {3'b110, 6'd6}  : 9'd0;
        C_U_DI: exl = am ? {3'b110, 6'd25} : 9'd0;
        default: exl = 9'd0;
    endcase
endfunction

localparam [31:0] T_MOD = CLK_HZ / 10;      // 100 ms para el modificador
localparam [31:0] T_MIN = CLK_HZ / 33;      // 30 ms minimos con la tecla puesta
localparam [31:0] T_HUECO = CLK_HZ / 11;    // 90 ms sin tecla: el emisor manda el 62 y
                                            // espera 60 ms antes de leer otra (exl_ir_tx)

// Cola de pulsaciones: cada una ({prefijo, tecla}) sale entera aunque la tecla
// del PC se suelte antes (escritura rapida o pegada desde el OSD): prefijo
// T_MOD, tecla T_MIN o mientras siga pulsada, y T_HUECO sin tecla.
reg [5:0]  tecla;        // tecla del PC pulsada ahora, ya traducida (63 = ninguna)
reg [8:0]  tecla_fis;    // su codigo PS/2 {extendido, codigo}: se suelta por la tecla fisica,
                         // no por su traduccion (que cambia si SHIFT se suelta antes)
reg        bs_pend;      // retroceso: tras la izquierda, a la cola el borrar (canal 25)
reg        shift, ctl, alt, altgr, lock_on;
reg [7:0]  muerta;       // tecla muerta pendiente (acento)
reg [31:0] t;
reg [11:0] cola [0:7];
reg [2:0]  c_ent, c_sal;
reg [3:0]  c_n;
reg [1:0]  fase;         // 0 libre, 1 prefijo, 2 tecla, 3 hueco
reg [5:0]  actual;       // tecla que se esta enviando
localparam [1:0] F_LIBRE = 2'd0, F_PRE = 2'd1, F_TECLA = 2'd2, F_HUECO = 2'd3;
wire [5:0] c = mapa(key_code, key_extended);
wire es_mod = (c == 6'd32) || (c == 6'd8) || (c == 6'd15) || (c == 6'd54);
wire es_letra = (c == 6'd0) || (c == 6'd5) || (c == 6'd10) || (c == 6'd13) || (c == 6'd18) || (c == 6'd24) ||
                (c == 6'd26) || (c == 6'd33) || (c == 6'd34) || (c == 6'd36) || (c == 6'd37) || (c == 6'd38) ||
                (c == 6'd39) || (c == 6'd40) || (c == 6'd41) || (c == 6'd42) || (c == 6'd44) || (c == 6'd46) ||
                (c == 6'd47) || (c == 6'd48) || (c == 6'd49) || (c == 6'd50) || (c == 6'd55) || (c == 6'd56) ||
                (c == 6'd57) || (c == 6'd58);
wire es_altgr = key_extended && key_code == 8'h11;
wire es_alt_iz = !key_extended && key_code == 8'h11;
wire es_shift = !key_extended && (key_code == 8'h12 || key_code == 8'h59);
wire es_ctrl  = key_code == 8'h14;
wire es_lock  = !key_extended && key_code == 8'h58;
// caracter de la tecla, con las teclas muertas resueltas sobre las vocales
wire [7:0] car0 = us ? caracter_us(key_code, key_extended, shift) : caracter(key_code, key_extended, shift, altgr);
wire [7:0] car  = (muerta == M_AGUDO && c == 6'd24) ? C_A_AG :
                  (muerta == M_AGUDO && c == 6'd5)  ? C_E_AG :
                  (muerta == M_AGUDO && c == 6'd57) ? C_I_AG :
                  (muerta == M_AGUDO && c == 6'd33) ? C_O_AG :
                  (muerta == M_AGUDO && c == 6'd41) ? C_U_AG :
                  (muerta == M_DIER  && c == 6'd41) ? C_U_DI : car0;
wire [8:0] dest = exl(car, amper);
wire       por_caracter = espanol && (car != 8'h00) && !(es_letra && car == car0);
// prefijo (modificador del EXL) y tecla a enviar
reg  [5:0] pre, sig;
always @(*) begin
    pre = 6'd63; sig = c;
    if (espanol) begin
        if (por_caracter) begin
            sig = dest[8] ? dest[5:0] : 6'd63;
            pre = !dest[8] ? 6'd63 : dest[7] ? 6'd8 : (dest[6] ^ lock_on) ? 6'd32 : 6'd63;
        end else begin
            if (ctl) pre = 6'd8; else if (alt) pre = 6'd15; else if (shift) pre = 6'd32;
        end
    end else begin
        if (shift) pre = 6'd32; else if (ctl) pre = 6'd8; else if (alt) pre = 6'd15;
    end
end

wire       pulsa = key_strobe && key_pressed && !(espanol && (car0 == M_AGUDO || car0 == M_DIER)) &&
                   !(espanol && (es_shift || es_ctrl || es_alt_iz || es_altgr)) && (sig != 6'd63);
wire       es_bs = !key_extended && key_code == 8'h66;
wire [5:0] pre_ef = ((es_mod && !espanol) || es_bs) ? 6'd63 : pre;   // un modificador solo (mapa original) va sin prefijo
// entrada a la cola: la pulsacion, o el borrar que sigue a un retroceso
wire        mete = pulsa || bs_pend;
wire [11:0] ent  = bs_pend ? {6'd63, 6'd25} : {pre_ef, sig};
wire [11:0] sal = cola[c_sal];

always @(posedge clk) begin
    if (!reset_n) begin
        tecla <= 6'd63; tecla_fis <= 9'h1FF; bs_pend <= 1'b0; canal <= 6'd63; t <= 32'd0; fase <= F_LIBRE; actual <= 6'd63;
        c_ent <= 3'd0; c_sal <= 3'd0; c_n <= 4'd0;
        shift <= 1'b0; ctl <= 1'b0; alt <= 1'b0; altgr <= 1'b0; lock_on <= 1'b0; muerta <= 8'h00;
    end else begin
        if (key_strobe) begin
            if (espanol) begin
                if (es_shift) shift <= key_pressed;
                if (es_ctrl)  ctl   <= key_pressed;
                if (es_alt_iz) alt  <= key_pressed;
                if (es_altgr) altgr <= key_pressed;
            end else begin
                if (c == 6'd32) shift <= key_pressed;
                if (c == 6'd8)  ctl   <= key_pressed;
                if (c == 6'd15 || c == 6'd54) alt <= key_pressed;
            end
            if (key_pressed && espanol && (car0 == M_AGUDO || car0 == M_DIER))
                muerta <= car0;                                   // tecla muerta: espera la vocal
            else if (!key_pressed && {key_extended, key_code} == tecla_fis)
                tecla <= 6'd63;
        end
        // a la cola (si esta llena, la pulsacion se pierde)
        bs_pend <= pulsa && es_bs;
        if (pulsa) begin
            if (espanol) muerta <= 8'h00;
            if (es_lock) lock_on <= ~lock_on;
            tecla <= sig; tecla_fis <= {key_extended, key_code};
        end
        if (mete && c_n != 4'd8) begin cola[c_ent] <= ent; c_ent <= c_ent + 3'd1; end
        // emisor de la cola
        if (t != 32'd0) t <= t - 32'd1;
        case (fase)
            F_LIBRE: if (c_n != 4'd0) begin
                actual <= sal[5:0];
                if (sal[11:6] != 6'd63) begin canal <= sal[11:6]; t <= T_MOD; fase <= F_PRE; end
                else begin canal <= sal[5:0]; t <= T_MIN; fase <= F_TECLA; end
            end
            F_PRE: if (t == 32'd0) begin canal <= actual; t <= T_MIN; fase <= F_TECLA; end
            // se sigue enviando mientras la tecla siga pulsada y no haya otra en la cola
            F_TECLA: if (t == 32'd0 && !(tecla == actual && c_n == 4'd1)) begin
                canal <= 6'd63; t <= T_HUECO; fase <= F_HUECO;
            end
            F_HUECO: if (t == 32'd0) fase <= F_LIBRE;
        endcase
        // c_n: entradas sin terminar (la que se envia sale al acabar el hueco)
        if (mete && c_n != 4'd8 && !(fase == F_HUECO && t == 32'd0)) c_n <= c_n + 4'd1;
        else if (!(mete && c_n != 4'd8) && fase == F_HUECO && t == 32'd0) begin c_n <= c_n - 4'd1; c_sal <= c_sal + 3'd1; end
        else if (mete && c_n != 4'd8 && fase == F_HUECO && t == 32'd0) c_sal <= c_sal + 3'd1;
    end
end

endmodule
