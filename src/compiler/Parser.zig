
const std = @import("std");
const Allocator = std.mem.Allocator;
const ArrayList = std.ArrayList;

const Token = @import("Token.zig");
const Lexer = @import("Lexer.zig");
const Ast = @import("Ast.zig");
const Node = Ast.Node;

const Parser = @This();

arena : Allocator, 
tokens: []const Token,
pos   : u32 = 0,
errors: ArrayList(ParseError) = .empty,

pub const Error = error {
    
};

pub const ParseError = struct {
    err  : Error,
    token: ?Token,
    pos  : u32,
};

pub fn parse(gpa: Allocator, src: [:0]const u8) error{OutOfMemory}!Ast {
    var arena_alloc = std.heap.ArenaAllocator.init(gpa);
    errdefer arena_alloc.deinit();
    const arena = arena_alloc.allocator();

    // tokenize
    var tokens: ArrayList(Token) = try .initCapacity(arena, src.len / 2);
    defer tokens.deinit(arena);
    var l: Lexer = .{ .src = src };
    
    while (true) {
        const t = l.next();
        try tokens.append(arena, t);
        if (t.tag == .eof) break;
    }

    var p: Parser = .{
        .arena = arena,
        .tokens = tokens.items,
    };
    const root = try p.parseRoot();
    
    return Ast {
        .arena  = arena_alloc,
        .src    = src,
        .tokens = try tokens.toOwnedSlice(arena),
        .root   = root,
        .errors = try p.errors.toOwnedSlice(arena),
    };
}

fn peek(p: *Parser) Token {
    return p.tokens[p.pos];
}

fn next(p: *Parser) Token {
    defer p.pos += 1;
    return p.tokens[p.pos];
}

fn expect(p: *Parser, tag: Token.Tag) ?Token {
    if (p.peek().tag != tag) return null;
    return p.next();
}

fn parseText(p: *Parser) error{OutOfMemory}!*Node {
    const start = p.pos;
    while (p.peek().tag == .text) {
        _ = p.next();
    }
    const end = p.pos;
    return Node.create(p.arena, .{
        .text = .{
            .start = start,
            .end = end,
        }
    });
}

fn parseRoot(p: *Parser) error{OutOfMemory}!*Node {
    var nodes: ArrayList(*Node) = .empty;

    while (p.tokens[p.pos].tag != .eof) {
        const n = switch (p.peek().tag) {
            .text => try p.parseText(),
            .paragraph_break => blk: {
                const t = p.next();
                break :blk try Node.create(p.arena, .{ 
                    .paragraph_break = t 
                });
            },
            else => @panic("TODO"),
        };
        try nodes.append(p.arena, n);
    }

    const root = try Node.create(p.arena, .{
        .document = try nodes.toOwnedSlice(p.arena),
    });

    return root;
}
