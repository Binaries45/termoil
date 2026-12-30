
pub const Token = @import("compiler/Token.zig");
pub const Lexer = @import("compiler/Lexer.zig");
pub const Ast = @import("compiler/Ast.zig");
pub const Parser = @import("compiler/Parser.zig");

pub const CompileError = error{OutOfMemory};

const std = @import("std");
const Allocator = std.mem.Allocator;

pub fn compile(gpa: Allocator, src: [:0]const u8) CompileError!Ast {
    const ast = try Parser.parse(gpa, src);
    // TODO : modify the ast; expand calls and optimize
    return ast;
}
