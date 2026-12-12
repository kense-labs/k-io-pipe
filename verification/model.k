import std;
import io_pipe from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 17 { var p = io_pipe::Pipe { .. }; var b: u8[8] = [0; 8]; let s = "0123456789abcdef"[..i]; let n = io_pipe::send(p, s); io_pipe::close(p); let got = io_pipe::pipe_to(p, b[..]); law(i, i <= 8, n == i, n == min(i, 8) && max(0, got) == n && b[..n] == s[..n] && io_pipe::send(p, "x") == -1); }
}
