
const std = @import("std");

const Token = @import("Token.zig");
const ParseError = @import("Parser.zig").ParseError;

const Ast = @This();

arena : std.heap.ArenaAllocator,
src   : [:0]const u8,
tokens: []const Token,
root  : *Node,
errors: []const ParseError,

pub const Node = union(enum) {
    /// a document, holds all top level nodes.
    /// The root is always this variant.
    document: []const *Node,
    /// a range into the token list
    text    : Range,

    pub const Range = struct {
        start: u32,
        end  : u32,
    };
};

pub fn deinit(ast: *Ast) void {
    ast.arena.deinit();
}

