
const std = @import("std");
const Allocator = std.mem.Allocator;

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
    /// a break signaling the end of a paragraph
    paragraph_break: Token,

    pub const Range = struct {
        start: u32,
        end  : u32,
    };

    pub fn create(gpa: Allocator, n: Node) error{OutOfMemory}!*Node {
        const ptr = try gpa.create(Node);
        ptr.* = n;
        return ptr;
    }
};

pub fn deinit(ast: *Ast) void {
    ast.arena.deinit();
}

