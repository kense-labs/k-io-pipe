import std;
import io_pipe from "..";

fn main() {
    var p = io_pipe::Pipe { .. }; assert(io_pipe::send(p, "abcdefghi") == 8 && io_pipe::send(p, "i") == 0); var b: u8[9] = [0; 9]; assert(io_pipe::pipe_to(p, b[..3]) == 3 && io_pipe::send(p, "i") == 1); io_pipe::close(p); assert(io_pipe::pipe_to(p, b[3..]) == 6 && b[..] == "abcdefghi" && io_pipe::pipe_to(p, b[..]) == -1);
    print("E2E OK");
}
