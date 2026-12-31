//! layout generator

const std = @import("std");
const Allocator = std.mem.Allocator;

const Layout = @import("../Layout.zig");

const compiler = @import("../compiler.zig");
const Token = compiler.Token;
const Ast = compiler.Ast;

const Gen = @This();

const GenError = error {
    OutOfMemory,
};

pub fn generate(ast: Ast, gpa: Allocator) GenError!Layout {
    var arena_alloc = std.heap.ArenaAllocator.init(gpa);
    errdefer arena_alloc.deinit();
    const arena = arena_alloc.allocator();

    // TODO : traverse the ast and generate layout nodes from it
    _ = arena; _ = ast;

    return Layout {
        .arena = arena_alloc,
        .root = undefined,
    };
}
