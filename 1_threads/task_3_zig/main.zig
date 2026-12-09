const std = @import("std");
const A = std.heap.page_allocator;

fn copyChannel(args: struct { channel: []u8, output: []u8, index: usize }) void {
    const n = args.channel.len;
    for (0..n) |i| {
        args.output[i * 3 + args.index] = args.channel[i];
    }
}
pub fn main() !void {
    const w: usize = 32; const h: usize = 24; const n = w * h;
    var channels: [3][]u8 = undefined;
    for (0..3) |c| {
        channels[c] = try A.alloc(u8, n);
        for (0..n) |i| {
            const x = i % w;
            const y = i / w;
            const value = switch (c) {
                0 => (x * 255) / (w - 1),
                1 => (y * 255) / (h - 1),
                else => ((x + y) * 255) / (w + h - 2),
            };
            channels[c][i] = @intCast(value);
        }
    }
    const rgb = try A.alloc(u8, n * 3);
    var threads: [3]std.Thread = undefined;
    for (0..3) |c| threads[c] = try std.Thread.spawn(.{}, copyChannel, .{.{.channel=channels[c],.output=rgb,.index=c}});
    for (threads) |thread| thread.join();
    var file = try std.fs.cwd().createFile("1_threads/task_3_zig/assembled.ppm", .{}); defer file.close();
    try file.writer().print("P6\n{d} {d}\n255\n", .{w,h}); try file.writeAll(rgb);
    std.debug.print("Собрано цветное изображение {d}x{d} в 1_threads/task_3_zig/assembled.ppm\n", .{w,h});
}
