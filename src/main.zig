const std = @import("std");
const hsr = @import("hasherlib");

pub fn main(init: std.process.Init) !void {
    const arena = init.arena;
    const alloc = arena.allocator();
    const args = try init.minimal.args.toSlice(alloc);
    if (args.len != 3) {
        std.debug.print(
            "usage: hasher <sha256|sha512|blake3> <text>\n",
            .{},
        );
        std.process.exit(1);
    }
    const opt = args[1];
    const txt = args[2];
    const equal = std.ascii.eqlIgnoreCase;

    const hashr: hsr.Hash =
        if (equal(opt, "sha256"))
            .sha256
        else if (equal(opt, "blake3"))
            .blake3
        else if (equal(opt, "sha512"))
            .sha512
        else {
            std.debug.print(
                "unknown algorithm: {s}\n",
                .{opt},
            );
            std.process.exit(1);
        };

    var digestx: [64]u8 = undefined;
    const digest = try hashr.hashDigest(txt, &digestx);

    for (digest) |byte| {
        std.debug.print("{x:0>2}", .{byte});
    }

    std.debug.print("\n", .{});
}
