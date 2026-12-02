//-----------------------------------------------------------------------------
// Next-step hint for the tape overlay (~/dev2/tape-standard.md rules 25-28)
// and the tape's total play time, read from the .K7 as it downloads (never
// from the file name).
//
// A .K7 is the tape's byte stream, block by block: a 55h leader, a sync byte
// (70h), a 9-byte header [name x4 reversed, type, end (LE), start (LE)] and
// end - start + 3 data bytes. A BASIC program (SAVE "1.NAME") is two blocks of
// type 7Ah: a header block at C02A (C0CC on some tapes) and the program at
// 0F00 (0FDD). The first character of the name is stored complemented (bit 7
// set; B4h is "K"). 152 of the 157 TOSEC tapes start like this.
//
// Hint, only for a tape whose first block is such a header and whose name can
// be typed (letters, digits, punctuation, no quote; trailing spaces trimmed):
//   - tape at its start, stopped:   TYPE LOAD"1.NAME"<ret> ESC
//     (Exelbasic asks "ESC -> Lect." after LOAD; ESC starts reading.)
//     Removed by ESC.
//   - tape stopped within 64 bytes after the program block (the core stops
//     the tape there by itself, exl100.v; with Tape start = Manual a
//     one-program tape ends there):  TYPE RUN<ret>.  Removed by Return.
// Nothing else: binary images (type E6h at C0FB, 8000-BFFF: Animaux side B,
// Casse Briques, Sprite), data files and blank names get no hint. A program
// that loads the rest of its tape itself is not followed. Some C0CC tapes
// need the ExelBASIC+ cartridge (Civil War, Startrek): nothing on the tape
// says which, so that is in the README, not in the hint.
//
// Total time: what exl_k7.v takes to play the image: 4 half periods per bit
// (395 us for a 0, 203 us for a 1), 1 s after each block, 0.5 s at the start.
//-----------------------------------------------------------------------------

`define TH_RETURN 8'h01

module exl_tape_hint #(
  parameter int IDLE_BITS = 24       // the download is over after 2^IDLE_BITS clocks without a byte
)(
  input  logic         clk,
  input  logic         dl_wr,        // .K7 byte as it downloads (addresses in order from 0)
  input  logic  [16:0] dl_addr,
  input  logic   [7:0] dl_data,
  input  logic         loaded,       // a tape is mounted
  input  logic         playing,
  input  logic         rewind,
  input  logic  [16:0] position,     // exl_k7 byte pointer
  input  logic  [10:0] ps2_key,
  output logic         show,
  output logic   [4:0] len,
  output logic [175:0] text,
  output logic  [15:0] total_sec,
  output logic         total_ok
);
  // ---- scan the image as it downloads
  localparam logic [1:0] G_LEAD = 2'd0, G_HEAD = 2'd1, G_DATA = 2'd2;
  logic [1:0]  g = G_LEAD;
  logic [3:0]  nh = 0;
  logic [7:0]  h [0:8];
  logic [16:0] left = 0;
  logic [3:0]  nblk = 0;           // blocks seen (saturating)
  logic [31:0] name = 0;           // first block's name, in typing order
  logic        basic = 0;          // first block is a BASIC header
  logic [16:0] prog_end = 0;       // offset just after the second block
  logic        prog_ok = 0;
  logic [31:0] us = 0;             // play time in microseconds
  logic        old_wr = 0;
  logic        counting = 0;       // dl in progress, total pending
  logic [31:0] conv = 0;
  logic        converting = 0;
  logic [IDLE_BITS-1:0] idle = 0;

  wire [3:0] ones = 4'(dl_data[0]) + 4'(dl_data[1]) + 4'(dl_data[2]) + 4'(dl_data[3]) +
                    4'(dl_data[4]) + 4'(dl_data[5]) + 4'(dl_data[6]) + 4'(dl_data[7]);
  wire [31:0] byte_us = 32'd12640 - 32'd768 * {28'd0, ones};      // 8*4*395 - ones*4*(395-203)
  wire [15:0] h_end = {h[6], h[5]};
  wire [15:0] h_start_w = {dl_data, h[7]};                        // nh 8: start hi arrives

  always_ff @(posedge clk) begin
    if (dl_wr && dl_addr == 17'd0) begin
      g <= G_LEAD; nh <= 0; left <= 0; nblk <= 0; name <= 0; basic <= 0;
      prog_end <= 0; prog_ok <= 0; us <= 32'd500000 + byte_us; counting <= 1;
      total_ok <= 0; converting <= 0; idle <= 0;
      if (dl_data != 8'h55) begin g <= G_HEAD; nh <= 0; end
    end else if (dl_wr) begin
      us <= us + byte_us; idle <= 0;
      case (g)
        G_LEAD: if (dl_data != 8'h55) begin g <= G_HEAD; nh <= 0; end      // the sync byte
        G_HEAD: begin
          h[nh] <= dl_data;
          nh <= nh + 4'd1;
          if (nh == 4'd8) begin
            g <= G_DATA;
            left <= {1'b0, h_end - h_start_w} + 17'd3;
            if (nblk == 0) begin
              // name x4 reversed; the first character (h[3]) complemented
              name <= {(h[3][7] ? {1'b0, ~h[3][6:0]} : h[3]), h[2], h[1], h[0]};
              basic <= h[4] == 8'h7A && (h_start_w == 16'hC02A || h_start_w == 16'hC0CC) && h_end >= h_start_w;
            end
            if (h_end < h_start_w) g <= G_LEAD;                      // not a block: stop following
          end
        end
        G_DATA: begin
          if (left <= 17'd1) begin
            g <= G_LEAD;
            us <= us + byte_us + 32'd1000000;                         // the pause after the block
            if (nblk != 4'hF) nblk <= nblk + 4'd1;
            if (nblk == 4'd1) begin prog_end <= dl_addr + 17'd1; prog_ok <= 1; end
          end
          left <= left - 17'd1;
        end
        default: g <= G_LEAD;
      endcase
    end else if (counting) begin
      // the download is over when no byte has come for a while
      if (!(&idle)) idle <= idle + 1'd1;      // (not ~idle != 0: that is evaluated at 32 bits)
      else begin counting <= 0; conv <= us; total_sec <= 0; converting <= 1; end
    end else if (converting) begin
      if (conv >= 32'd1000000) begin conv <= conv - 32'd1000000; total_sec <= total_sec + 16'd1; end
      else begin converting <= 0; total_ok <= 1; end
    end
  end

  // ---- the name as typed: trailing spaces trimmed; typeable characters only
  function automatic logic typeable(input logic [7:0] c);
    return c >= 8'h21 && c <= 8'h5A && c != 8'h22;
  endfunction
  logic [2:0] nlen;
  logic       name_ok;
  always_comb begin
    nlen = 3'd4;
    if (name[7:0] == 8'h20) begin
      nlen = 3'd3;
      if (name[15:8] == 8'h20) begin
        nlen = 3'd2;
        if (name[23:16] == 8'h20) nlen = (name[31:24] == 8'h20) ? 3'd0 : 3'd1;
      end
    end
    name_ok = nlen != 0;
    for (int i = 0; i < 4; i++)
      if (i < nlen && !typeable(name[31 - 8 * i -: 8])) name_ok = 0;
  end

  // ---- which step
  logic old_tog = 0, load_done = 0, run_done = 0;
  wire  key_new = ps2_key[10] != old_tog && ps2_key[9];
  wire  at_start = position == 17'd0;
  wire  after_prog = prog_ok && position >= prog_end && position <= prog_end + 17'd64;
  wire  hint_ok = loaded && basic && name_ok && !counting;
  wire  show_load = hint_ok && !playing && at_start && !load_done;
  wire  show_run  = hint_ok && !playing && after_prog && !run_done;

  always_ff @(posedge clk) begin
    old_tog <= ps2_key[10];
    if (rewind || (dl_wr && dl_addr == 17'd0)) begin load_done <= 0; run_done <= 0; end
    else if (key_new) begin
      if (ps2_key[7:0] == 8'h76 && show_load) load_done <= 1;    // ESC
      if (ps2_key[7:0] == 8'h5A && show_run)  run_done <= 1;     // Return (also keypad Enter)
    end
  end

  // ---- text, first character in bits 175-168
  function automatic logic [7:0] suffix(input int i);     // after the name: "<ret> ESC
    case (i)
      0: return 8'h22;
      1: return `TH_RETURN;
      2: return 8'h20;
      3: return "E";
      4: return "S";
      default: return "C";
    endcase
  endfunction
  logic [175:0] t;
  logic   [4:0] l;
  always_comb begin
    t = {22{8'h20}};
    l = 0;
    if (show_run) begin
      t[175 -: 72] = {"TYPE RUN", `TH_RETURN};
      l = 5'd9;
    end else begin
      // TYPE LOAD"1.NAME"<ret> ESC
      t[175 -: 96] = {"TYPE LOAD\"1."};
      for (int i = 0; i < 4; i++) if (i < nlen) t[79 - 8 * i -: 8] = name[31 - 8 * i -: 8];
      for (int i = 0; i < 6; i++) t[79 - 8 * (nlen + i) -: 8] = suffix(i);
      l = 5'd18 + 5'(nlen);
    end
  end
  assign show = show_load || show_run;
  assign text = t;
  assign len  = l;
endmodule
