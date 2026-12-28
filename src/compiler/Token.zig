
const Token = @This();

tag  : Tag,
start: u32,
end  : u32,

pub const Tag = enum {
    /// a single alphanumeric word. 
    /// eg. "hello", "he11o"
    text,
    /// a break in between two paragraphs, represented by two
    /// successive newlines
    paragraph_break,
    eof,
};

/// return the raw value of a token from the given source
fn raw(t: Token, src: [:0]const u8) []const u8 {
    return src[t.start..t.end];
}
