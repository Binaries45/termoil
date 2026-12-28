
const Token = @import("Token.zig");

const Lexer = @This();

src: [:0]const u8,
pos: u32 = 0,

pub fn next(l: *Lexer) Token {
    _ = l;
    @panic("TODO");
}
