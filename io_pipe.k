namespace io_pipe;

import std;

struct Pipe { data: u8[8] = [0; 8], used: i64 = 0, closed: bool = false }
fn send(p: Pipe&, s: const u8[:]) -> i64 {
    if p.closed { return -1; } let n = min(s.len, 8 - p.used); for i in n { p.data[p.used + i] = s[i]; } p.used += n; return n;
}
fn close(p: Pipe&) { p.closed = true; }
fn pipe_to(p: Pipe&, dst: u8[:]) -> i64 {
    if p.closed && p.used == 0 { return -1; }
    let n = min(p.used, dst.len); for i in n { dst[i] = p.data[i]; }
    p.used -= n; for i in p.used { p.data[i] = p.data[i + n]; } return n;
}
