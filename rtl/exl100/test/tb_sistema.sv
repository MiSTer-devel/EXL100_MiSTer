`ifndef CARTHEX
`define CARTHEX "../roms/cartucho.hex"
`endif
`ifndef SISHEX
`define SISHEX "../roms/sistema_exeltel.hex"
`endif
`ifdef CLK29
`define TB_CLK_HZ 29000000
`else
`define TB_CLK_HZ 14500000
`endif
// Banco de pruebas del sistema EXL 100 (Verilator): carga de ROMs, teclas
// por infrarrojos y volcado de un cuadro y de la VRAM.
module tb_sistema(input wire clk, input wire [63:0] nmax_i, input wire [63:0] ncuadro_i, output reg fin_o);
reg cen = 0, cen_pix = 0;
reg [3:0] div = 0;
reg [19:0] acc_cpu = 0;
wire k7_rapido;
always @(posedge clk) begin
`ifdef CLK29
    // reloj de 29 MHz y acumulador de fase como en EXL100.sv: 2,4576 MHz, x5 con turbo
    div <= div + 1;
    {cen, acc_cpu} <= {1'b0, acc_cpu} + (k7_rapido ? 21'd444400 : 21'd88880);
    cen_pix <= (div[1:0] == 3);
`else
    div <= (div == 5) ? 0 : div + 1;   // reloj de simulacion de 14,5 MHz (la mitad que en la placa)
    cen <= (div == 5);              // 14,5 MHz / 6 = 2,42 MHz
    cen_pix <= div[0];              // 14,5 MHz / 2 = 7,25 MHz
`endif
end
// las ROMs y el cartucho van precargados (parametros *_INIT); sin carga por ld_*
reg [7:0] arranque = 0;
always @(posedge clk) if (arranque != 8'hFF) arranque <= arranque + 8'd1;
wire cargando = (arranque != 8'hFF);
reg reset_n = 0;
`ifdef SDRAM
always @(posedge clk) reset_n <= !cargando && dl_hecho;
`else
always @(posedge clk) reset_n <= !cargando;
`endif

// teclas: +TECLAS=cadena (letras mayusculas, espacio, \n) o +NUMERICO=1 con pares hex
string teclas, teclas2; integer nt, tk, numerico, kpulsa, kpausa; longint tini, ncen, t2espera;  // 64 bits: >887 s de maquina
string dir_sal;   // +OUT=dir: carpeta de salida (cuadros, vram); por defecto build
reg [5:0] canal = 6'd63;
function [5:0] canal_de; input [7:0] c;
    case (c)
    "Z": canal_de=0; "E": canal_de=5; " ": canal_de=6; "=": canal_de=7; "X": canal_de=10; "/": canal_de=11;
    "R": canal_de=13; ",": canal_de=14; "V": canal_de=18; "'": canal_de=19; "1": canal_de=20; "6": canal_de=21;
    "8": canal_de=22; "0": canal_de=23; "A": canal_de=24; "C": canal_de=26; ".": canal_de=27; "2": canal_de=28;
    "3": canal_de=29; "9": canal_de=30; "-": canal_de=31; "O": canal_de=33; "H": canal_de=34; "]": canal_de=35;
    "T": canal_de=36; "M": canal_de=37; "N": canal_de=38; "G": canal_de=39; "S": canal_de=40; "U": canal_de=41;
    "K": canal_de=42; "Y": canal_de=44; "B": canal_de=46; "D": canal_de=47; "W": canal_de=48; "P": canal_de=49;
    "J": canal_de=50; "[": canal_de=51; "4": canal_de=52; "7": canal_de=53; "F": canal_de=55; "Q": canal_de=56;
    "I": canal_de=57; "L": canal_de=58; "|": canal_de=59; "5": canal_de=60; ":": canal_de=61;
    default: canal_de=63;
    endcase
endfunction
function [3:0] hexv; input [7:0] c; hexv = (c >= "a") ? c - "a" + 10 : (c >= "A") ? c - "A" + 10 : c - "0"; endfunction
function [5:0] canal_num; input string s; input integer i; canal_num = (hexv(s[2*i]) << 4) | hexv(s[2*i+1]); endfunction
initial begin
    if (!$value$plusargs("TECLAS=%s", teclas)) teclas = "";
    if (!$value$plusargs("TINI=%d", tini)) tini = 5500000;
    if (!$value$plusargs("NUMERICO=%d", numerico)) numerico = 0;
    if (!$value$plusargs("KPULSA=%d", kpulsa)) kpulsa = 290000;   // ciclos de CPU (120 ms)
    if (!$value$plusargs("KPAUSA=%d", kpausa)) kpausa = 145000;   // (60 ms)
    if (!$value$plusargs("TECLAS2=%s", teclas2)) teclas2 = "";   // pares hex, tras acabar la cinta
    if (!$value$plusargs("T2ESPERA=%d", t2espera)) t2espera = 2420000;  // 1 s
    if (!$value$plusargs("OUT=%s", dir_sal)) dir_sal = "build";
    nt = 0; tk = 0; ncen = 0; fin_o = 0;
end
// +PS2=tokens de 3 cifras hex (f cc: f=1 con SHIFT, cc = codigo PS/2 set 2, f=2 extendida):
// el teclado pasa por exl_ps2 como en la placa. Cada tecla: pulsada PS2HOLD ms, luego
// PS2GAP ms (como kvms: 80 / 120). Empieza en TINI.
string ps2s; integer ps2_hold, ps2_gap; longint ps2_t = 0; integer ps2_n = 0, ps2_paso = 0;
reg ps2_stb = 0, ps2_pr = 0, ps2_ext = 0; reg [7:0] ps2_code = 0; wire [5:0] canal_ps2;
initial begin
    if (!$value$plusargs("PS2=%s", ps2s)) ps2s = "";
    if (!$value$plusargs("PS2HOLD=%d", ps2_hold)) ps2_hold = 80;
    if (!$value$plusargs("PS2GAP=%d", ps2_gap)) ps2_gap = 120;
end
wire usa_ps2 = (ps2s.len() != 0);
exl_ps2 #(.CLK_HZ(`TB_CLK_HZ)) ps2 (.clk(clk), .reset_n(reset_n), .key_strobe(ps2_stb), .key_code(ps2_code),
    .key_pressed(ps2_pr), .key_extended(ps2_ext), .espanol(1'b1), .us(1'b1), .amper(1'b0), .canal(canal_ps2));
localparam longint MSC = `TB_CLK_HZ / 1000;
always @(posedge clk) begin
    ps2_stb <= 1'b0;
    if (usa_ps2 && ncen >= tini && ps2_n < ps2s.len()/3) begin
        ps2_t <= ps2_t + 1;
        // pasos: 0 shift abajo, 1 tecla abajo, 2 tecla arriba, 3 shift arriba
        if (ps2_t == 0 && hexv(ps2s[3*ps2_n]) == 1) begin ps2_stb <= 1; ps2_code <= 8'h12; ps2_ext <= 0; ps2_pr <= 1; end
        if (ps2_t == MSC) begin ps2_stb <= 1; ps2_code <= (hexv(ps2s[3*ps2_n+1]) << 4) | hexv(ps2s[3*ps2_n+2]);
                                ps2_ext <= hexv(ps2s[3*ps2_n]) == 2; ps2_pr <= 1;
                                $display("%0d PS2 %s", ncen, ps2s.substr(3*ps2_n, 3*ps2_n+2)); end
        if (ps2_t == MSC * (1 + ps2_hold)) begin ps2_stb <= 1; ps2_pr <= 0; end
        if (ps2_t == MSC * (2 + ps2_hold) && hexv(ps2s[3*ps2_n]) == 1) begin ps2_stb <= 1; ps2_code <= 8'h12; ps2_ext <= 0; ps2_pr <= 0; end
        if (ps2_t == MSC * (3 + ps2_hold + ps2_gap)) begin ps2_t <= 0; ps2_n <= ps2_n + 1; end
    end
end
reg [5:0] canal_ps2_a = 63;
always @(posedge clk) begin canal_ps2_a <= canal_ps2; if (usa_ps2 && canal_ps2 != canal_ps2_a) $display("%0d canal %0d", ncen, canal_ps2); end
`ifdef CONVOZ
// +VSPT=1: estado interno del TMS5220 (FIFO, DDIS, SPEN, TALK, TALKD, READY) y cada escritura
integer vspt; initial if (!$value$plusargs("VSPT=%d", vspt)) vspt = 0;
reg [15:0] vsp_est_a = 0; reg ws_ant = 1;
wire [15:0] vsp_est = {maquina.g_voz.vsp.m_fifo_ptr[4:0], maquina.g_voz.vsp.m_ddis, maquina.g_voz.vsp.m_spen,
                       maquina.g_voz.vsp.m_talk, maquina.g_voz.vsp.m_talkd, maquina.g_voz.vsp.m_io_ready,
                       maquina.g_voz.vsp.m_uf, maquina.g_voz.vsp.m_buffer_low, maquina.pb41[1:0], maquina.g_voz.vsp.m_new_frame_stop, 1'b0};
always @(posedge clk) if (vspt != 0) begin
    vsp_est_a <= vsp_est; ws_ant <= maquina.pb41[0];
    if (vsp_est != vsp_est_a)
        $display("%0d VSP fifo=%0d ddis=%b spen=%b talk=%b talkd=%b io_rdy=%b uf=%b bl=%b rs=%b ws=%b stop=%b", ncen,
                 vsp_est[15:11], vsp_est[10], vsp_est[9], vsp_est[8], vsp_est[7], vsp_est[6], vsp_est[5], vsp_est[4], vsp_est[3], vsp_est[2], vsp_est[1]);
    if (ws_ant && !maquina.pb41[0]) $display("%0d VSP escribe %02X", ncen, maquina.pd41_out);
end
`endif
wire teclas_hechas = (nt >= (numerico ? teclas.len()/2 : teclas.len()));
always @(posedge clk) if (cen) begin
    ncen <= ncen + 1;
    if (ncen >= tini && nt < (numerico ? teclas.len()/2 : teclas.len())) begin
        tk <= tk + 1;
        if (tk == 0) canal <= numerico ? canal_num(teclas, nt) : canal_de(teclas[nt]);
        if (tk == kpulsa) canal <= 6'd63;                  // tiempo pulsada
        if (tk == kpulsa + kpausa) begin tk <= 0; nt <= nt + 1; end
    end
end

wire vr, vg, vb, vhs, vvs, vhb, vvb, vde, cas_out;
wire [15:0] pc20, pc41;
exl100 #(.CLK_HZ(`TB_CLK_HZ), .ROM20_INIT("../roms/tms7020_7040.hex"), .ROM41_INIT("../roms/tms7041_7042.hex"), .CART_INIT(`CARTHEX),
    .SIS_INIT(`SISHEX), .DISK_INIT("../roms/exeldisk.hex"), .CROS_INIT("../roms/cros.hex"), .VOZROM_INIT("../roms/vozrom.hex")
`ifdef CONVOZ
    , .VOZ(1)
`else
    , .VOZ(0)
`endif
`ifdef MEMEXT
    , .MEM_EXT(1)
`endif
`ifdef SDRAM
    , .MEM_EXT(1)
`endif
    ) maquina (
    .clk(clk), .cen_cpu(cen), .cen_pix(cen_pix), .reset_n(reset_n),
    .ld_wr(1'b0), .ld_sel(2'd0), .ld_addr(15'd0), .ld_data(8'd0),
    .canal_kb(usa_ps2 ? canal_ps2 : canal), .canal_joy1(6'd63), .cas_in(1'b0), .cas_out(cas_out),
    .r(vr), .g(vg), .b(vb), .hsync_n(vhs), .vsync_n(vvs), .hblank(vhb), .vblank(vvb), .disp_en(vde),
    .sp_data(), .sp_ws_n(), .sp_rs_n(), .voz(voz), .voz_activa(voz_act != 0),
    .k7_wr(k7_carga), .k7_addr(k7_dir), .k7_data(cinta[k7_dir]), .k7_len(k7_long), .k7_play(k7_play), .k7_rewind(1'b0),
    .k7_marcha(k7_marcha), .k7_senal(),
    .k7_turbo(turbo_on != 0), .k7_auto(auto_on != 0), .k7_rapido(k7_rapido), .k7_seg(k7_seg), .k7_pos(),
    .memoire_activa(memo_on != 0), .cros_wr(1'b0), .xt_cartucho(xtcart_on != 0),
    .vozrom_wr(1'b0), .vozrom_addr(14'd0), .vsm_mem_rd(), .vsm_mem_addr(), .vsm_mem_q(8'h00), .vsm_mem_ack(1'b0),
    .raton_activo(1'b0), .ps2_raton_stb(1'b0), .ps2_raton_x(9'd0), .ps2_raton_y(9'd0), .ps2_raton_bot(2'b00), .prn_txd(), .prn_cts(1'b1),
    .modem_txd(), .modem_rxd(1'b1), .modem_portadora(1'b0), .modem_descolgado(), .modem_vel(2'd0),
`ifdef EXELTEL
    .exeltel(1'b1),
`else
    .exeltel(xt_on != 0),
`endif
    .xt_wr(1'b0), .xt_sel(2'd0), .xt_addr(16'd0),
    .memo_cpu_wr(memo_cpu_wr), .memo_cpu_addr(memo_cpu_addr),
    .mram2_addr(memo_ram_addr), .mram2_we(memo_ram_wr), .mram2_din(memo_ram_din), .mram2_q(mram2_q),
    .disco_activo(disco_on != 0), .img_mounted(img_mounted[1:0]), .img_size(32'd655360), .img_wp(1'b0),
    .sd_lba(fdc_sd_lba), .sd_rd(fdc_sd_rd), .sd_wr(fdc_sd_wr), .sd_ack(sd_ack & ~memo_activo), .sd_buff_addr(sd_buff_addr),
    .sd_dout(sd_dout), .sd_din(fdc_sd_din), .sd_dout_strobe(sd_dout_strobe & ~memo_activo), .led_disco(),
    .mem_req(mem_req), .mem_we(mem_we), .mem_addr(mem_addr), .mem_din(mem_din), .mem_q(mem_q), .mem_ack(mem_ack),
    .k7_mem_rd(k7_mem_rd), .k7_mem_addr(k7_mem_addr), .k7_mem_q(k7_mem_q), .k7_mem_ack(k7_mem_ack),
    .dbg_pc20(pc20), .dbg_pc41(pc41), .dbg_wx_wr());

// ---- memoria externa
wire mem_req, mem_we, k7_mem_rd; wire [18:0] mem_addr; wire [7:0] mem_din; wire [16:0] k7_mem_addr;
`ifdef SDRAM
// controlador real + modelo de SDRAM; la ROM ampliada se carga como lo haria
// data_io (un byte cada DLRITMO ciclos, frenado por dl_ocupado = clkref_n)
wire [7:0] mem_q, k7_mem_q; wire mem_ack, k7_mem_ack;
wire [12:0] sd_a; wire [15:0] sd_dq; wire sd_dqml, sd_dqmh, sd_nwe, sd_ncas, sd_nras, sd_ncs, sd_clk, sd_cke; wire [1:0] sd_ba;
integer ncen_libre = 0;
always @(posedge clk) ncen_libre <= ncen_libre + 1;
reg [7:0] romx [0:46591];
integer dl_i = 0, dl_t = 0, dl_ritmo;
reg dl_wr = 0; reg [17:0] dl_dir = 0; reg [7:0] dl_dato = 0; wire dl_ocupado;
reg dl_hecho = 0, dl_espera = 0;
initial begin
    $readmemh("roms/exl100rom.hex", romx);
    if (!$value$plusargs("DLRITMO=%d", dl_ritmo)) dl_ritmo = 10;
end
always @(posedge clk) begin
    dl_wr <= 0;
    if (!dl_hecho && ncen_libre > 300) begin
        if (dl_espera) begin
            if (!dl_ocupado) dl_espera <= 0;
        end else if (dl_t > 0) dl_t <= dl_t - 1;
        else if (dl_i < 46592) begin
            if (dl_i >= 16'h1800) begin
                dl_wr <= 1; dl_dato <= romx[dl_i];
                dl_dir <= (dl_i < 16'h9600) ? 18'(dl_i - 16'h1800) : 18'h12000 + 18'(dl_i - 16'h9600);
                dl_espera <= 1;
            end
            dl_i <= dl_i + 1; dl_t <= dl_ritmo;
        end else begin dl_hecho <= 1; $display("carga terminada en %0d ciclos de reloj; chip: %04X %04X %04X  (7FFC-> %04X)", ncen_libre, chip.mem[0], chip.mem[1], chip.mem[2], chip.mem[19'h3FFE]); end
    end
end
exl_mem #(.CLK_HZ(`TB_CLK_HZ)) memoria (.clk(clk), .reset(ncen_libre < 50), .antes(1'b0),
    .dl_wr(dl_wr), .dl_dir(dl_dir), .dl_dato(dl_dato), .dl_ocupado(dl_ocupado),
    .mem_req(mem_req), .mem_we(mem_we), .mem_addr(mem_addr), .mem_din(mem_din), .mem_q(mem_q), .mem_ack(mem_ack),
    .k7_rd(k7_mem_rd), .k7_addr(k7_mem_addr), .k7_q(k7_mem_q), .k7_ack(k7_mem_ack),
    .SDRAM_A(sd_a), .SDRAM_DQ(sd_dq), .SDRAM_DQML(sd_dqml), .SDRAM_DQMH(sd_dqmh), .SDRAM_nWE(sd_nwe),
    .SDRAM_nCAS(sd_ncas), .SDRAM_nRAS(sd_nras), .SDRAM_nCS(sd_ncs), .SDRAM_BA(sd_ba), .SDRAM_CLK(sd_clk), .SDRAM_CKE(sd_cke));
integer nml = 0;
always @(posedge clk) begin
    if ((memoria.b_rd || memoria.b_wr) && memoria.b_addr >= 24'h011C00 && memoria.b_addr < 24'h011C0A && nml < 40) begin
        nml = nml + 1; $display("%0d %s %06X dato %02X  cpu_a20=%04X wr20=%b rd20=%b", ncen_libre, memoria.b_wr ? "b_wr" : "b_rd", memoria.b_addr, memoria.b_din, maquina.a20, maquina.wr20, maquina.rd20); end
end
sdram_modelo chip (.clk(sd_clk), .cke(sd_cke), .ncs(sd_ncs), .nras(sd_nras), .ncas(sd_ncas), .nwe(sd_nwe),
    .ba(sd_ba), .a(sd_a), .dq(sd_dq), .dqml(sd_dqml), .dqmh(sd_dqmh));
`else
// memoria externa de pega: latencia variable 5..15 ciclos
reg  [7:0] mem_q = 0, k7_mem_q = 0; reg mem_ack = 0, k7_mem_ack = 0;
reg  [7:0] ext [0:262143];
integer ext_t = 0, k7_t = 0, semilla = 1, ei;
initial begin
`ifdef MEMEXT
    $readmemh("../roms/cartucho.hex", ext, 0);
    $readmemh("../roms/exeldisk.hex", ext, 18'h12000);
`endif
end
always @(posedge clk) begin
    mem_ack <= 0; k7_mem_ack <= 0;
    if (mem_req && ext_t == 0 && !mem_ack) ext_t <= 5 + ($random(semilla) & 7) + ($random(semilla) & 3);
    else if (ext_t > 1) ext_t <= ext_t - 1;
    else if (ext_t == 1) begin
        ext_t <= 0; mem_ack <= 1;
        if (mem_we) ext[mem_addr] <= mem_din; else mem_q <= ext[mem_addr];
    end
    if (k7_mem_rd) k7_t <= 9;
    else if (k7_t > 1) k7_t <= k7_t - 1;
    else if (k7_t == 1) begin k7_t <= 0; k7_mem_ack <= 1; k7_mem_q <= ext[18'h20000 + k7_mem_addr]; end
end
always @(posedge clk) if (k7_carga) ext[18'h20000 + k7_dir] <= cinta[k7_dir];
`endif

// traza del EXL135
integer ntr = 0, ndat = 0;
always @(posedge clk) if (cen && ntr < 120 && disco_on != 0) begin
    if (maquina.wr20 && maquina.a20 == 16'h0140) begin ntr = ntr + 1; $display("%0d P64 <- %02X", ncen, maquina.do20); end
    if (maquina.wr20 && maquina.a20 == 16'h0141) begin ntr = ntr + 1; $display("%0d WD[%0d] <- %02X", ncen, maquina.exl135.latch[1:0], maquina.do20); end
    if (maquina.rd20 && maquina.a20 == 16'h0143) begin
        if (maquina.exl135.latch[1:0] != 3) begin ntr = ntr + 1; $display("%0d WD[%0d] -> %02X", ncen, maquina.exl135.latch[1:0], maquina.exl135.wd_guardado); end
        else begin ndat = ndat + 1; if (ndat < 6 || ndat % 128 == 0) begin ntr = ntr + 1; $display("%0d DATO %0d -> %02X", ncen, ndat, maquina.exl135.wd_guardado); end end
    end
end
// traza de saltos del 7020 entre zonas de memoria
longint tini_tr; integer nsal = 0; reg [3:0] zona_ant = 0;
initial if (!$value$plusargs("TRAZA=%d", tini_tr)) tini_tr = 64'h0FFFFFFF_FFFFFFFF;
always @(posedge clk) if (maquina.cpu.dbg_fin && ncen > tini_tr && nsal < 80) begin
    if (maquina.cpu.dbg_pc[15:12] != zona_ant) begin
        nsal = nsal + 1; zona_ant <= maquina.cpu.dbg_pc[15:12];
        $display("%0d PC %04X (op %02X) latch=%02X B=%02X", ncen, maquina.cpu.dbg_pc, maquina.cpu.dbg_op, maquina.exl135.latch, maquina.pb20);
    end
end
// ---- cartucho: +CART=fichero (+CARTSALTA=n bytes del principio que no se cargan;
// +CARTBORRA=1 llena antes de FF). Como en la MiSTer, se escribe desde 0200.
always @(posedge clk) if (arranque == 8'd2) begin : cartbin
    string fc; integer fd, n, salta, borra, k;
    if ($value$plusargs("CART=%s", fc)) begin
        if (!$value$plusargs("CARTSALTA=%d", salta)) salta = 0;
        if (!$value$plusargs("CARTBORRA=%d", borra)) borra = 0;
        if (borra != 0) for (k = 0; k < 32768; k = k + 1) maquina.cart[k] = 8'hFF;
        fd = $fopen(fc, "rb");
        if (fd == 0) begin $display("no se puede abrir %s", fc); $finish; end
        if (salta != 0) n = $fseek(fd, salta, 0);
        n = $fread(maquina.cart, fd, 0, 32768); $fclose(fd);
        maquina.cart_fin = n - 1;                     // como la ultima escritura de ld_addr
        $display("cartucho %s: %0d bytes (saltados %0d)", fc, n, salta);
    end
end
// ---- cinta: +CINTA=1 carga discos/cinta.hex; +PLAY=ciclo pulsa play
integer cinta_on, k7_long; longint play_en;
// +TURBO=1 (solo con CLK29: hace falta el acumulador de fase), +AUTOK7=1: arranque automatico
integer turbo_on, auto_on; wire k7_seg; integer nseg = 0;
initial begin if (!$value$plusargs("TURBO=%d", turbo_on)) turbo_on = 0; if (!$value$plusargs("AUTOK7=%d", auto_on)) auto_on = 0;
`ifndef CLK29
    if (turbo_on != 0) begin $display("+TURBO necesita CLK29 (make sistema29)"); turbo_on = 0; end
`endif
end
always @(posedge clk) if (k7_seg) nseg <= nseg + 1;
// +VDPT=n: escrituras del 7020 en el VDP (012D/012E) y lecturas (0125/0128) durante 600000 ciclos desde n
longint vdpt; initial if (!$value$plusargs("VDPT=%d", vdpt)) vdpt = 64'h0FFFFFFF_FFFFFFFF;
always @(posedge clk) if (cen && ncen >= vdpt && ncen < vdpt + 600000 && (maquina.wr20 || maquina.rd20) &&
    (maquina.a20 == 16'h012D || maquina.a20 == 16'h012E || maquina.a20 == 16'h0125 || maquina.a20 == 16'h0128 || maquina.a20 == 16'h0124))
    $display("%0d VDP %s %04X %02X PC=%04X pos=%0d a=%04X xy=%04X p=%04X rc=%04X ld=%b%b", ncen, maquina.wr20 ? "wr" : "rd", maquina.a20, maquina.wr20 ? maquina.do20 : maquina.vdp.rd_data, pc20, maquina.k7.p,
             maquina.vdp.a_addr, maquina.vdp.acmpxy, maquina.vdp.acmp, maquina.vdp.rowcol, maquina.vdp.xy_load, maquina.vdp.p_load);
// +VRAMW=dir: cada escritura del VDP en dir..dir+15 (puerto de la CPU)
longint vramw; initial if (!$value$plusargs("VRAMW=%h", vramw)) vramw = -1;
always @(posedge clk) if (vramw >= 0 && maquina.vdp.a_we && maquina.vdp.a_addr >= vramw && maquina.vdp.a_addr < vramw + 16)
    $display("%0d VRAM[%04X] <= %02X PC=%04X", ncen, maquina.vdp.a_addr, maquina.vdp.a_wdata, pc20);
reg esc_ant = 0; always @(posedge clk) begin esc_ant <= maquina.escribe; if (esc_ant != maquina.escribe) $display("%0d escritura en cinta %s", ncen, maquina.escribe ? "SI" : "NO"); end
reg rap_ant = 0; integer nrap = 0; longint ciclos_rap = 0;   // el turbo entra y sale miles de veces por carga: solo las 4 primeras
always @(posedge clk) begin rap_ant <= k7_rapido; if (cen && k7_rapido) ciclos_rap <= ciclos_rap + 1;
    if (rap_ant != k7_rapido) begin nrap <= nrap + 1; if (nrap < 4) $display("%0d turbo %s (pos %0d)", ncen, k7_rapido ? "SI" : "NO", maquina.k7.p); end end
reg [7:0] cinta [0:131071];
reg [16:0] k7_dir = 0; reg k7_carga = 0; reg k7_play = 0;
wire k7_marcha;
initial begin
    if (!$value$plusargs("CINTA=%d", cinta_on)) cinta_on = 0;
    if (!$value$plusargs("PLAY=%d", play_en)) play_en = 64'h0FFFFFFF_FFFFFFFF;
    if (!$value$plusargs("K7LEN=%d", k7_long)) k7_long = 0;
    if (cinta_on != 0) $readmemh("discos/cinta.hex", cinta);
    begin : k7bin string fk7; integer fd;
        if ($value$plusargs("K7=%s", fk7)) begin
            fd = $fopen(fk7, "rb");
            if (fd == 0) begin $display("no se puede abrir %s", fk7); $finish; end
            k7_long = $fread(cinta, fd); $fclose(fd); cinta_on = 1;
            $display("cinta %s: %0d bytes", fk7, k7_long);
        end
    end
    if (!$value$plusargs("AUTOPLAY=%d", autoplay)) autoplay = 0;
end
// +AUTOPLAY=1: play 1 s despues de la ultima tecla; al acabar la cinta,
// +TECLAS2 (pares hex) T2ESPERA ciclos despues
integer autoplay; longint t_fin_teclas = 0, t_fin_cinta = 0; reg cinta_acabada = 0, t2_lanzado = 0;
always @(posedge clk) if (cen) begin
    // +AUTOK7=1: la cinta la arranca el core; "acabada" = la primera vez que para sola
    if (auto_on != 0 && k7_marcha && play_en > ncen + 64'd100000000) begin
        play_en <= ncen; $display("%0d cinta arrancada por el core", ncen);
    end
    if (autoplay != 0 && auto_on == 0 && teclas_hechas && t_fin_teclas == 0 && ncen > tini) begin
        t_fin_teclas <= ncen; play_en <= ncen + 2420000;
        $display("%0d teclas hechas; play en %0d", ncen, ncen + 2420000);
    end
    if (cinta_on != 0 && !cinta_acabada && ncen > play_en + 1000 && !k7_marcha) begin
        cinta_acabada <= 1; t_fin_cinta <= ncen;
        $display("%0d CINTA ACABADA (pos %0d de %0d)", ncen, maquina.k7.p, k7_long);
    end
    if (cinta_acabada && !t2_lanzado && teclas2.len() > 0 && ncen >= t_fin_cinta + t2espera) begin
        t2_lanzado <= 1; teclas <= teclas2; numerico <= 1; nt <= 0; tk <= 0; tini <= ncen;
        $display("%0d TECLAS2", ncen);
    end
end
always @(posedge clk) begin
    k7_carga <= (cinta_on != 0) && (k7_dir < k7_long - 1) && (ncen > 50);
    if (k7_carga) k7_dir <= k7_dir + 1;
    k7_play <= (auto_on == 0) && (ncen >= play_en && ncen < play_en + 1000);
end
reg marcha_ant = 0;
always @(posedge clk) begin marcha_ant <= k7_marcha; if (marcha_ant != k7_marcha) $display("%0d cinta %s (pos %0d)", ncen, k7_marcha ? "EN MARCHA" : "PARADA", maquina.k7.p); end
always @(posedge clk) if (maquina.cpu.dbg_fin && (maquina.cpu.dbg_pc == 16'hFCA8 || maquina.cpu.dbg_pc == 16'hFCFE || maquina.cpu.dbg_pc == 16'hFD2D || maquina.cpu.dbg_pc == 16'hFD5E))
    $display("%0d TRAP14 PC=%04X R32=%02X", ncen, maquina.cpu.dbg_pc, maquina.cpu.ram[32]);
integer ncas = 0; reg en_cas = 0; integer regs_on; initial if (!$value$plusargs("REGS=%d", regs_on)) regs_on = 0;
always @(posedge clk) if (maquina.cpu.dbg_fin) begin
    if (maquina.cpu.dbg_pc >= 16'hFCA1 && maquina.cpu.dbg_pc < 16'hFEA0) begin
        if (!en_cas && ncas < 8) begin ncas = ncas + 1; $display("%0d entra en cinta PC=%04X R31:R32=%02X%02X", ncen, maquina.cpu.dbg_pc, maquina.cpu.ram[31], maquina.cpu.ram[32]); end
        en_cas <= 1;
    end else begin
        if (en_cas && ncas < 8) $display("%0d sale de cinta a %04X R32=%02X", ncen, maquina.cpu.dbg_pc, maquina.cpu.ram[32]);
        if (en_cas && regs_on != 0) begin : rg integer q; $write("%0d REGS", ncen); for (q = 0; q < 64; q = q + 1) $write(" %02X", maquina.cpu.ram[q]); $display(""); end
        en_cas <= 0;
    end
    if (maquina.cpu.dbg_pc >= 16'h7C36 && maquina.cpu.dbg_pc <= 16'h7C3C && ncas < 8) begin ncas = ncas + 1; $display("%0d rutina de carga 7C36", ncen); end
    if (maquina.cpu.dbg_pc == 16'h7CAF && ncas < 8) begin ncas = ncas + 1; $display("%0d despacho 7CAF R30=%02X", ncen, maquina.cpu.ram[30]); end
end
// mailbox 7041 -> 7020 (teclas)
reg [7:0] pb41_a = 0;
always @(posedge clk) begin pb41_a <= maquina.pb41;
    if (!pb41_a[6] && maquina.pb41[6] && ncen > tini) $display("%0d 7041->7020 %02X  canal_ir=%0d", ncen, maquina.pc41_out, canal); end
// lecturas de datos del cartucho en una ventana (+DLEC=ini)
longint dlec; integer fdl;
initial begin if (!$value$plusargs("DLEC=%d", dlec)) dlec = 64'h0FFFFFFF_FFFFFFFF; fdl = 0; end
always @(posedge clk) if (cen && ncen >= dlec && ncen < dlec + 400000 && maquina.rd20 &&
        maquina.a20 >= 16'h0200 && maquina.a20 < 16'h8000 &&
        !(maquina.cpu.s >= 1 && maquina.cpu.s <= 7)) begin
    if (fdl == 0) fdl = $fopen("build/lecturas.txt", "w");
    $fwrite(fdl, "%04X\n", maquina.a20);
end
// historial de PCs y volcado al lanzar un error (TRAP 23)
reg mbx_visto = 0;
always @(posedge clk) if (cen && maquina.wr20 && maquina.a20 == 16'h0130 && maquina.do20 == dumppc[7:0] && dumppc >= 32'h10000) mbx_visto <= 1;
integer dumppc; initial if (!$value$plusargs("DUMPPC=%h", dumppc)) dumppc = 0;
reg [15:0] hist [0:127]; reg [7:0] hist_a [0:127]; integer hi = 0, hk, ndump = 0;
always @(posedge clk) if (maquina.cpu.dbg_fin) begin
    hist[hi % 128] <= maquina.cpu.dbg_pc; hist_a[hi % 128] <= maquina.cpu.dbg_a; hi <= hi + 1;
    if (((dumppc == 0 && maquina.cpu.dbg_op == 8'hE8) || (dumppc != 0 && dumppc < 32'h10000 && maquina.cpu.dbg_pc == dumppc[15:0]) ||
         (dumppc >= 32'h10000 && mbx_visto)) && ncen > tini && ndump < 1) begin
        ndump = ndump + 1;
        $display("%0d ERROR %0d en: ", ncen, maquina.cpu.dbg_a);
        for (hk = 0; hk < 128; hk = hk + 1) $write("%04X/%02X ", hist[(hi + hk) % 128], hist_a[(hi + hk) % 128]);
        $display("");
    end
end
// medidas de periodo de la rutina de cinta (R16 al salir de FE4E)
integer nmed = 0;
always @(posedge clk) if (maquina.cpu.dbg_fin && maquina.cpu.dbg_pc == 16'hFE81 && nmed < 70) begin
    nmed = nmed + 1; $write("%0d:%02X/%02X ", nmed, maquina.cpu.ram[16], maquina.cpu.ram[19]);
    if (nmed % 10 == 0) $display(" ncen=%0d pos=%0d", ncen, maquina.k7.p);
end
// progreso cada 250000 ciclos de CPU
always @(posedge clk) if (cen && ncen % 250000 == 0 && ncen > 0)
    $display("%0d  7020 PC=%04X  7041 PC=%04X  A41=%02X  wsrs=%b%b", ncen, pc20, pc41, maquina.pa41_in, maquina.pb41[0], maquina.pb41[1]);
// ---- voz: build/voz.raw, muestras de 16 bits a 8 kHz (+VOZRAW=1)
wire signed [13:0] voz;
integer fvoz = 0, voz_on, nvoz = 0; integer acc8k = 0;
initial if (!$value$plusargs("VOZRAW=%d", voz_on)) voz_on = 0;
always @(posedge clk) if (voz_on != 0) begin
    acc8k = acc8k + 8000;
    if (acc8k >= 14500000) begin
        acc8k = acc8k - 14500000;
        if (fvoz == 0) fvoz = $fopen("build/voz.raw", "wb");
        $fwrite(fvoz, "%c%c", {voz[13], voz[13], voz[13:8]}, voz[7:0]);
        if (voz != 0) nvoz = nvoz + 1;
    end
end
`ifdef CONVOZ
integer nvz = 0; reg [7:0] vz_ant = 0;
wire [7:0] vz_estado = {maquina.g_voz.vsp.m_ddis, maquina.g_voz.vsp.m_spen, maquina.g_voz.vsp.m_talkd, maquina.g_voz.vsp.m_buffer_low,
                        maquina.g_voz.vsp.m_irq_pin, maquina.g_voz.vsp.m_wr_pending, maquina.g_voz.vsp.m_sxt_cmd, maquina.g_voz.vsp.m_rst};
always @(posedge clk) if (vz_estado != vz_ant && nvz < 0) begin
    nvz = nvz + 1; vz_ant <= vz_estado;
    $display("%0d VSP ddis spen talkd bl irq wrp sxt rst = %b  fifo_ptr=%0d  ws/rs=%b%b dbus=%02X", ncen, vz_estado,
             maquina.g_voz.vsp.m_fifo_ptr, maquina.pb41[0], maquina.pb41[1], maquina.pd41_out);
end
`endif
integer voz_act; initial if (!$value$plusargs("VOZON=%d", voz_act)) voz_act = 1;
integer xt_on; initial if (!$value$plusargs("EXELTEL=%d", xt_on)) xt_on = 0;
integer memo_on; initial if (!$value$plusargs("MEMOIRE=%d", memo_on)) memo_on = 0;
// mailbox CPU principal -> CPU de E/S
integer nmbx = 0;
always @(posedge clk) if (cen && maquina.wr20 && maquina.a20 == 16'h0130 && nmbx < 400) begin nmbx = nmbx + 1; $display("%0d principal->E/S %02X", ncen, maquina.do20); end
// ---- Exelmemoire en la SD (como en el top)
wire [31:0] fdc_sd_lba, memo_sd_lba; wire [1:0] fdc_sd_rd, fdc_sd_wr; wire [7:0] fdc_sd_din, memo_sd_din;
wire memo_sd_rd, memo_sd_wr, memo_activo, memo_cpu_wr, memo_ram_rd, memo_ram_wr;
wire [13:0] memo_cpu_addr, memo_ram_addr; wire [7:0] memo_ram_din, mram2_q;
reg [7:0] memo_ram_q; reg memo_ram_ack = 0, memo_d1 = 0;
always @(posedge clk) begin memo_d1 <= memo_ram_rd | memo_ram_wr; memo_ram_ack <= memo_d1; memo_ram_q <= mram2_q; end
wire [31:0] sd_lba = memo_activo ? memo_sd_lba : fdc_sd_lba;
wire [2:0]  sd_rd  = {memo_sd_rd, memo_activo ? 2'b00 : fdc_sd_rd};
wire [2:0]  sd_wr  = {memo_sd_wr, memo_activo ? 2'b00 : fdc_sd_wr};
wire [7:0]  sd_din = memo_activo ? memo_sd_din : fdc_sd_din;
exl_memoire_sd #(.CLK_HZ(`TB_CLK_HZ)) memoire_sd (.clk(clk), .reset(ncen < 20),
    .img_mounted(img_mounted[2]), .img_size(32'd16384), .sd_rd(memo_sd_rd), .sd_wr(memo_sd_wr), .sd_lba(memo_sd_lba),
    .sd_ack(sd_ack), .sd_buff_addr(sd_buff_addr), .sd_dout(sd_dout), .sd_dout_strobe(sd_dout_strobe), .sd_din(memo_sd_din),
    .fdc_quieto(fdc_sd_rd == 2'b00 && fdc_sd_wr == 2'b00), .activo(memo_activo), .cpu_wr(memo_cpu_wr), .cpu_addr(memo_cpu_addr),
    .ram_rd(memo_ram_rd), .ram_wr(memo_ram_wr), .ram_addr(memo_ram_addr), .ram_din(memo_ram_din), .ram_q(memo_ram_q),
    .ram_ack(memo_ram_ack), .presente());

// Exeltel: aviso si se ejecuta la rutina del cartucho de prueba en la pagina 6
integer ncartxt = 0;
always @(posedge clk) if (maquina.cpu.dbg_fin && maquina.exeltel && maquina.xt_cart && ncartxt < 4 &&
                          (maquina.cpu.dbg_pc == 16'h0212 || maquina.cpu.dbg_pc == 16'h0222)) begin
    ncartxt = ncartxt + 1; $display("%0d CARTUCHO EXELTEL ejecutado en la pagina 6: PC=%04X", ncen, maquina.cpu.dbg_pc); end
integer xtcart_on; initial if (!$value$plusargs("XTCART=%d", xtcart_on)) xtcart_on = 0;
// traza del reproductor de la ROM de voz (exl_vsm.v)
integer nvsm = 0; reg [3:0] vsm_s_ant = 0;
always @(posedge clk) if (cen && nvsm < 80) begin
    if ((maquina.rd41 || maquina.wr41) && maquina.a41[15:2] == 14'b0000_0001_0010_00) begin
        nvsm = nvsm + 1;
        $display("%0d ACCESO VSM %s %04X %02X  hay_voz=%b hablando=%b", ncen, maquina.wr41 ? "W" : "R", maquina.a41,
                 maquina.wr41 ? maquina.do41 : maquina.vsm_cpu_q, maquina.vsm_hay_voz, maquina.vsm.hablando);
    end
end
always @(posedge clk) if (maquina.vsm.s != vsm_s_ant && nvsm < 200) begin vsm_s_ant <= maquina.vsm.s; nvsm = nvsm + 1;
    $display("%0d VSM estado %0d dir=%04X", ncen, maquina.vsm.s, maquina.vsm.dir); end
// traza de los accesos de la CPU principal a la TACH06 del modem (013A/013B)
integer nmod = 0;
always @(posedge clk) if (cen && maquina.exeltel && (maquina.rd20 || maquina.wr20) && nmod < 300 &&
                          (maquina.a20 == 16'h013A || maquina.a20 == 16'h013B)) begin
    nmod = nmod + 1;
    $display("%0d ACCESO MODEM %s %04X %02X PC=%04X", ncen, maquina.wr20 ? "W" : "R", maquina.a20,
             maquina.wr20 ? maquina.do20 : maquina.di20, maquina.cpu.dbg_pc);
end
// ---- tarjeta SD de pega: imagen 0 = discos/disco.hex, imagen 2 = discos/hd2.hex (+HD2=1)
integer disco_on, hd2_on;
reg [7:0] imgdisco [0:655359];
reg [7:0] hd2 [0:16383];
reg [2:0] img_mounted = 3'b000;
reg sd_ack = 0, sd_dout_strobe = 0; reg [8:0] sd_buff_addr = 0; reg [7:0] sd_dout = 0;
integer sd_fase = 0, sd_n = 0, nlect = 0, sd_img = 0, nescr = 0;
initial begin
    if (!$value$plusargs("DISCO=%d", disco_on)) disco_on = 0;
    if (!$value$plusargs("HD2=%d", hd2_on)) hd2_on = 0;
    if (disco_on != 0) $readmemh("discos/disco.hex", imgdisco);
    if (hd2_on != 0) $readmemh("discos/hd2.hex", hd2);
end
always @(posedge clk) begin
    img_mounted <= {(ncen > 100 && ncen < 200 && hd2_on != 0), 1'b0, (ncen > 100 && ncen < 200 && disco_on != 0)};
    sd_dout_strobe <= 0;
    case (sd_fase)
    0: if (sd_rd != 0) begin sd_img <= sd_rd[2] ? 2 : 0; sd_ack <= 1; sd_n <= 0; sd_fase <= 1; nlect = nlect + 1;
           if (sd_rd[2]) $display("%0d SD lee HD2 bloque %0d", ncen, sd_lba); end
       else if (sd_wr != 0) begin sd_img <= sd_wr[2] ? 2 : 0; sd_ack <= 1; sd_n <= 0; sd_fase <= 10; nescr = nescr + 1;
           $display("%0d SD escribe %s bloque %0d", ncen, sd_wr[2] ? "HD2" : "disco", sd_lba); end
    1: begin
           sd_buff_addr <= sd_n[8:0];
           sd_dout <= (sd_img == 2) ? hd2[sd_lba*512 + sd_n] : imgdisco[sd_lba*512 + sd_n];
           sd_dout_strobe <= 1; sd_fase <= 2;
       end
    2: begin sd_n <= sd_n + 1; sd_fase <= (sd_n == 511) ? 3 : 1; end
    3: begin sd_ack <= 0; if (sd_rd == 0 && sd_wr == 0) sd_fase <= 0; end
    // escritura: el core da sd_din a partir de sd_buff_addr (un ciclo despues)
    10: begin sd_buff_addr <= sd_n[8:0]; sd_fase <= 11; end
    11: sd_fase <= 12;
    12: begin if (sd_img == 2) hd2[sd_lba*512 + sd_n] <= sd_din; sd_n <= sd_n + 1; sd_fase <= (sd_n == 511) ? 3 : 10; end
    endcase
end

`ifdef OVERLAY
// ---- la barra de estado y la pista de la cinta del top de MiSTer (EXL100.sv, ../../exl_tape_*.sv)
wire         hint_show, total_ok; wire [4:0] hint_len; wire [175:0] hint_text; wire [15:0] total_sec;
wire [223:0] tape_word; wire tape_req, tape_ack; wire [23:0] rgb_ov;
exl_tape_hint tape_hint (.clk(clk), .dl_wr(k7_carga), .dl_addr(k7_dir), .dl_data(cinta[k7_dir]),
    .loaded(k7_long != 0), .playing(k7_marcha), .rewind(1'b0), .position(maquina.k7.p), .ps2_key(11'd0),
    .show(hint_show), .len(hint_len), .text(hint_text), .total_sec(total_sec), .total_ok(total_ok));
exl_tape_status tape_status (.clk(clk), .rewind(k7_carga && k7_dir == 0), .loaded(k7_long != 0), .playing(k7_marcha),
    .fast(k7_rapido), .sec_tick(k7_seg), .total_sec(total_sec), .total_ok(total_ok),
    .position({8'd0, maquina.k7.p}), .data_start(25'd0), .data_end(25'(k7_long)),
    .hint_show(hint_show), .hint_len(hint_len), .hint_text(hint_text), .status(tape_word), .req(tape_req), .ack(tape_ack));
exl_tape_overlay #(.FACTOR(4'd5)) tape_overlay (.clk(clk), .ce_pix(cen_pix), .hblank(vhb), .vblank(vvb), .enable(1'b1),
    .status(tape_word), .req(tape_req), .ack(tape_ack), .rgb_in({{8{vr}}, {8{vg}}, {8{vb}}}), .rgb_out(rgb_ov));
reg hs_ant = 0; always @(posedge clk) begin hs_ant <= hint_show; if (hs_ant != hint_show) $display("%0d pista %s len=%0d", ncen, hint_show ? "SI" : "NO", hint_len); end
wire [7:0] sal_r = rgb_ov[23:16], sal_g = rgb_ov[15:8], sal_b = rgb_ov[7:0];
`else
wire [7:0] sal_r = vr ? 255 : 0, sal_g = vg ? 255 : 0, sal_b = vb ? 255 : 0;
`endif
// volcado de un cuadro
// +CUADRO=n: build/cuadro.ppm desde el ciclo n. +EVERY=n: ademas un cuadro cada
// n ciclos en OUT/fNNNN.ppm (NNNN = ciclo / 100000).
integer fppm, npix, capt, k, fv; longint cada, prox;
string nombre_cuadro;
initial begin capt = 0; npix = 0; if (!$value$plusargs("EVERY=%d", cada)) cada = 0; prox = cada; end
always @(posedge clk) if (cen_pix) begin
    if (capt == 0 && maquina.vdp.hc == 0 && maquina.vdp.vc == 0 &&
        (ncen >= ncuadro_i || (cada != 0 && ncen >= prox))) begin
        if (cada != 0 && ncen >= prox) begin
            nombre_cuadro = $sformatf("%s/f%04d.ppm", dir_sal, ncen / 100000);
            prox = prox + cada;
        end else nombre_cuadro = $sformatf("%s/cuadro.ppm", dir_sal);
        capt = 1; npix = 0; fppm = $fopen(nombre_cuadro, "w"); $fwrite(fppm, "P6\n464 313\n255\n");
    end
    if (capt == 1) begin
        $fwrite(fppm, "%c%c%c", sal_r, sal_g, sal_b);
        npix = npix + 1;
        if (npix == 464*313) begin $fclose(fppm); capt = (ncen >= ncuadro_i) ? 2 : 0; end
    end
end
always @(posedge clk) if (ncen >= nmax_i && !fin_o && memo_on != 0) begin
    begin : chk integer k, mal; mal = 0; for (k = 0; k < 16384; k = k + 1) if (maquina.mram[k] != hd2[k]) mal = mal + 1;
        $display("RAM de la Exelmemoire distinta del fichero HD2 en %0d bytes; escrituras a la SD: %0d", mal, nescr); end
    $display("Exelmemoire RAM 8000: %02X %02X %02X %02X  BF00: %02X %02X %02X %02X", maquina.mram[0], maquina.mram[1], maquina.mram[2], maquina.mram[3],
             maquina.mram[14'h3F00], maquina.mram[14'h3F01], maquina.mram[14'h3F02], maquina.mram[14'h3F03]);
    begin : vmd integer k, fm; fm = $fopen("build/mram.bin", "wb"); for (k = 0; k < 16384; k = k + 1) $fwrite(fm, "%c", maquina.mram[k]); $fclose(fm); end
    begin : vm integer k, nz; nz = 0; for (k = 0; k < 16384; k = k + 1) if (maquina.mram[k] != 0) nz = nz + 1; $display("bytes no nulos en la RAM de la Exelmemoire: %0d", nz); end
end
always @(posedge clk) if (ncen >= nmax_i && !fin_o) begin
`ifdef SDRAM
    $display("chip EC00 (palabra 8E00): %04X %04X %04X %04X", chip.mem[19'h8E00], chip.mem[19'h8E01], chip.mem[19'h8E02], chip.mem[19'h8E03]);
`endif
    $display("fin: 7020 PC=%04X 7041 PC=%04X  muestras de voz no nulas: %0d", pc20, pc41, nvoz);
    if (turbo_on != 0) $display("turbo: %0d ciclos de CPU a x5, %0d cambios", ciclos_rap, nrap);
    fv = $fopen($sformatf("%s/vram.bin", dir_sal), "wb");
    for (k = 0; k < 32768; k = k + 1) $fwrite(fv, "%c", maquina.vdp.vram[k]);
    $fclose(fv);
    // SRAM C000-C7FF, RAM interna del 7020 y ultimos 128 PCs (para cuelgues)
    fv = $fopen($sformatf("%s/sram.bin", dir_sal), "wb");
    for (k = 0; k < 2048; k = k + 1) $fwrite(fv, "%c", maquina.sram[k]);
    $fclose(fv);
    fv = $fopen($sformatf("%s/ram20.bin", dir_sal), "wb");
    for (k = 0; k < 256; k = k + 1) $fwrite(fv, "%c", maquina.cpu.ram[k]);
    $fclose(fv);
    $write("ultimos PCs: ");
    for (k = 0; k < 128; k = k + 1) $write("%04X/%02X ", hist[(hi + k) % 128], hist_a[(hi + k) % 128]);
    $display("");
    fin_o <= 1;
end
endmodule
