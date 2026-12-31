
const std = @import("std");
const Allocator = std.mem.Allocator;

const Gen = @import("layout/Gen.zig");

// TODO : style info for everything

const Layout = @This();

/// arena which owns all layout data
arena: std.heap.ArenaAllocator,
root: *Node,

/// a single node of the layout
pub const Node = union(enum) {
    /// a paragraph of text
    text: []const u8,
    box : Box,

    /// a box containing content. this will also always be the root
    /// node, as a document is just one big box.
    const Box = struct {
        content: []const *Node,
    };

    pub fn create(gpa: Allocator, n: Node) error{OutOfMemory}!Node {
        const ptr = try gpa.create(Node);
        ptr.* = n;
        return ptr;
    }
};

pub fn deinit(l: *Layout) void {
    l.arena.deinit();
}
