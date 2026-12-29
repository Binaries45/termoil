
const Token = @import("Token.zig");

const Lexer = @This();

src: [:0]const u8,
pos: u32 = 0,

const State = enum {
    start,
    invalid,

    seen_newline,
    text,
};

pub fn next(l: *Lexer) Token {
    var t: Token = .{ 
        .tag = undefined,
        .start = l.pos,
        .end = l.pos,
    };

    sw: switch (State.start) {
        .start => switch (l.src[l.pos]) {
            0 => t.tag = .eof,
            ' ', '\t', '\r' => {
                l.pos += 1;
                continue :sw .start;
            },
            '\n' => {
                l.pos += 1;
                continue :sw .seen_newline;
            },
            'a'...'z', 'A'...'Z' => {
                t.tag = .text;
                continue :sw .text;
            },
        },
        .invalid => {
            @panic("unbind your parry");
        },
        .seen_newline => switch (l.src[l.pos]) {
            '\n' => {
                l.pos += 1;
                t.tag = .paragraph_break;
            },
            else => continue :sw .start,
        },
        .text => {
            l.pos += 1;
            switch (l.src[l.pos]) {
                'a'...'z', 'A'...'Z', '0'...'9' => continue :sw .text,
                else => {},
            }
        },
    } 

    t.end = l.pos;
    return t;
}
