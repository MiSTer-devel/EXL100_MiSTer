// Prueba de exl_ps2: teclea por PS/2 (set 2) y comprueba la secuencia de canales.
//   iverilog -g2012 -o build/tb_ps2 tb_ps2.v ../rtl/exl_ps2.v && vvp -n build/tb_ps2
// Cada caso: {extendido, shift, codigo} -> {modificador esperado, canal esperado}
// (63 = sin modificador). Modo US (espanol=1, us=1) y espanol (us=0).
`timescale 1ns/1ns
module tb_ps2;
reg clk = 0; always #5 clk = ~clk;
reg reset_n = 0, stb = 0, pressed = 0, ext = 0, us = 1, esp = 1;
reg [7:0] code = 0;
wire [5:0] canal;
exl_ps2 #(.CLK_HZ(1000)) dut (.clk(clk), .reset_n(reset_n), .key_strobe(stb), .key_code(code),
    .key_pressed(pressed), .key_extended(ext), .espanol(esp), .us(us), .amper(1'b0), .canal(canal));

integer errores = 0;
reg [5:0] vistos [0:3]; integer nv;
reg [5:0] ult;
// secuencia completa de canales (con 63) para la prueba de escritura rapida
reg [5:0] seq [0:63]; integer ns = 0;
always @(posedge clk) begin
    ult <= canal;
    if (canal != ult && canal != 6'd63 && nv < 4) begin vistos[nv] = canal; nv = nv + 1; end
    if (canal != ult && ns < 64) begin seq[ns] = canal; ns = ns + 1; end
end
task rapida(input e, input [7:0] c, input sh);
    begin
        if (sh) envia(0, 8'h12, 1);
        envia(e, c, 1); repeat (5) @(negedge clk); envia(e, c, 0);
        if (sh) envia(0, 8'h12, 0);
        repeat (5) @(negedge clk);
    end
endtask

task envia(input e, input [7:0] c, input p);
    begin @(negedge clk); ext = e; code = c; pressed = p; stb = 1; @(negedge clk); stb = 0; end
endtask

// pulsa una tecla (con shift opcional) y devuelve los canales vistos
task tecla(input [255:0] nombre, input sh, input e, input [7:0] c, input [5:0] m_esp, input [5:0] k_esp);
    reg [5:0] m, k;
    begin
        nv = 0;
        if (sh) envia(0, 8'h12, 1);
        envia(e, c, 1);
        repeat (300) @(negedge clk);          // > T_MOD (100 ciclos)
        envia(e, c, 0);
        if (sh) envia(0, 8'h12, 0);
        repeat (20) @(negedge clk);
        if (m_esp == 6'd63) begin m = 6'd63; k = (nv > 0) ? vistos[0] : 6'd63; end
        else begin m = (nv > 0) ? vistos[0] : 6'd63; k = (nv > 1) ? vistos[1] : 6'd63; end
        if (m != m_esp || k != k_esp || (m_esp == 6'd63 && nv != 1) || (m_esp != 6'd63 && nv != 2)) begin
            $display("FALLO %0s: esperado mod=%0d tecla=%0d, visto %0d canales: %0d %0d", nombre, m_esp, k_esp, nv,
                     (nv > 0) ? vistos[0] : 63, (nv > 1) ? vistos[1] : 63);
            errores = errores + 1;
        end
    end
endtask

localparam N = 63, SH = 32;
initial begin
    repeat (5) @(negedge clk); reset_n = 1; repeat (5) @(negedge clk);
    // --- US
    us = 1;
    tecla("A",        0, 0, 8'h1C, N, 24);
    tecla("shift A",  1, 0, 8'h1C, SH, 24);
    tecla("1",        0, 0, 8'h16, N, 20);
    tecla("!",        1, 0, 8'h16, SH, 22);
    tecla("@",        1, 0, 8'h1E, SH, 61);
    tecla("#",        1, 0, 8'h26, N, 31);
    tecla("$",        1, 0, 8'h25, SH, 21);
    tecla("%",        1, 0, 8'h2E, N, 61);
    tecla("^",        1, 0, 8'h36, SH, 51);
    tecla("&",        1, 0, 8'h3D, SH, 20);
    tecla("*",        1, 0, 8'h3E, N, 54);
    tecla("(",        1, 0, 8'h46, SH, 60);
    tecla(")",        1, 0, 8'h45, SH, 31);
    tecla("-",        0, 0, 8'h4E, SH, 7);
    tecla("_",        1, 0, 8'h4E, N, 7);
    tecla("=",        0, 0, 8'h55, SH, 19);
    tecla("+",        1, 0, 8'h55, N, 19);
    tecla("[",        0, 0, 8'h54, SH, 35);
    tecla("]",        0, 0, 8'h5B, SH, 43);
    tecla("\\",       0, 0, 8'h5D, SH, 54);
    tecla(";",        0, 0, 8'h4C, SH, 27);
    tecla(":",        1, 0, 8'h4C, SH, 11);
    tecla("'",        0, 0, 8'h52, SH, 52);
    tecla("\"",       1, 0, 8'h52, SH, 29);
    tecla(",",        0, 0, 8'h41, SH, 14);
    tecla("<",        1, 0, 8'h41, N, 35);
    tecla(".",        0, 0, 8'h49, N, 27);
    tecla(">",        1, 0, 8'h49, N, 43);
    tecla("/",        0, 0, 8'h4A, N, 11);
    tecla("?",        1, 0, 8'h4A, N, 14);
    tecla("~",        1, 0, 8'h0E, N, 51);
    tecla("kp *",     0, 0, 8'h7C, N, 54);
    tecla("kp /",     0, 1, 8'h4A, N, 11);
    tecla("enter",    0, 0, 8'h5A, N, 59);
    tecla("up",       0, 1, 8'h75, N, 1);
    tecla("backspace",0, 0, 8'h66, 4, 25);      // izquierda y borrar
    tecla("delete",   0, 1, 8'h71, N, 25);
    // SHIFT soltado antes que la tecla: la tecla no debe quedarse puesta
    repeat (300) @(negedge clk); ns = 0;
    envia(0, 8'h12, 1); envia(0, 8'h52, 1); repeat (300) @(negedge clk);
    envia(0, 8'h12, 0); repeat (5) @(negedge clk); envia(0, 8'h52, 0);
    repeat (1000) @(negedge clk);
    if (ns != 3 || seq[0] != 32 || seq[1] != 29 || seq[2] != 63) begin
        $write("FALLO shift soltado antes: visto"); for (nv = 0; nv < ns; nv = nv + 1) $write(" %0d", seq[nv]); $display("");
        errores = errores + 1;
    end
    // --- espanol: el * esta en SHIFT + tecla 5B
    us = 0;
    tecla("es *",     1, 0, 8'h5B, N, 54);
    tecla("es (",     1, 0, 8'h3E, SH, 60);
    tecla("es \"",    1, 0, 8'h1E, SH, 29);
    // --- escritura rapida (US): L L * ! 1, cada tecla 5 ciclos (el prefijo dura 100)
    us = 1; repeat (300) @(negedge clk); ns = 0;
    rapida(0, 8'h4B, 0); rapida(0, 8'h4B, 0); rapida(0, 8'h3E, 1); rapida(0, 8'h16, 1); rapida(0, 8'h16, 0);
    repeat (2000) @(negedge clk);
    begin : rap integer k; reg [5:0] esp [0:11]; integer ne; reg mal;
        // L, 63, L, 63, *, 63, SHIFT, !, 63, 1, 63
        esp[0]=58; esp[1]=63; esp[2]=58; esp[3]=63; esp[4]=54; esp[5]=63; esp[6]=32; esp[7]=22; esp[8]=63; esp[9]=20; esp[10]=63;
        ne = 11; mal = (ns != ne);
        for (k = 0; k < ne && k < ns; k = k + 1) if (seq[k] != esp[k]) mal = 1;
        if (mal) begin
            $write("FALLO escritura rapida: visto"); for (k = 0; k < ns; k = k + 1) $write(" %0d", seq[k]); $display("");
            errores = errores + 1;
        end
    end
    if (errores == 0) $display("OK: exl_ps2, todos los casos");
    else $display("%0d fallos", errores);
    $finish;
end
endmodule
