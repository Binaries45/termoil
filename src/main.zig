const std = @import("std");
const Io = std.Io;

const compiler = @import("compiler.zig");

pub fn main(init: std.process.Init) !void {
    const input = 
        \\hello world how are you doing
        \\
        \\hello alien
        \\whats up
        ;

    var ast = try compiler.compile(init.gpa, input);
    defer ast.deinit();

    // TODO : generate layout
}
