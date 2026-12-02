// exl_tape_hint: feed a .K7 as it downloads, print name/total/prog_end and both hint lines.
//   iverilog -g2012 -I.. -o tb_tape_hint tb_tape_hint.sv ../exl_tape_hint.sv && vvp -n tb_tape_hint +K7=file.k7
`timescale 1ns/1ns
module tb_tape_hint;
  logic clk = 0; always #5 clk = ~clk;
  logic dl_wr = 0; logic [16:0] dl_addr = 0; logic [7:0] dl_data = 0;
  logic playing = 0, rewind = 0, loaded = 0; logic [16:0] position = 0; logic [10:0] ps2_key = 0;
  wire show; wire [4:0] len; wire [175:0] text; wire [15:0] total_sec; wire total_ok;
  exl_tape_hint #(.IDLE_BITS(6)) dut(.*);
  logic [7:0] img [0:131071]; integer n, fd, i; string f;
  task automatic line(string tag);
    string s; s = "";
    for (int k = 0; k < len; k++) begin
      logic [7:0] c; c = text[175 - 8*k -: 8];
      s = {s, (c == 8'h01) ? "<ret>" : string'(c)};
    end
    $display("%s show=%0d len=%0d [%s]", tag, show, len, s);
  endtask
  task automatic key(input [7:0] code);
    @(negedge clk); ps2_key = {~ps2_key[10], 1'b1, 1'b0, code}; @(negedge clk);
  endtask
  initial begin
    if (!$value$plusargs("K7=%s", f)) $fatal(1, "+K7=");
    fd = $fopen(f, "rb"); n = $fread(img, fd); $fclose(fd);
    for (i = 0; i < n; i++) begin @(negedge clk); dl_wr = 1; dl_addr = i; dl_data = img[i]; end
    @(negedge clk); dl_wr = 0; loaded = 1;
    wait (total_ok); @(negedge clk);
    $display("bytes=%0d name=%s basic=%0d nlen=%0d prog_end=%0d total=%0d s", n, string'(dut.name), dut.basic, dut.nlen, dut.prog_end, total_sec);
    line("start  ");
    key(8'h76); line("afterESC");
    playing = 1; position = 100; @(negedge clk); line("playing");
    playing = 0; position = dut.prog_end; @(negedge clk); line("end    ");
    key(8'h5A); line("afterRet");
    rewind = 1; position = 0; @(negedge clk); rewind = 0; @(negedge clk); line("rewound");
    $finish;
  end
endmodule
