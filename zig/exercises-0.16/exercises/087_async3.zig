//
// 当你启动“多个”任务时，异步的真正威力才会显现出来！
//
// 使用 io.async()，你可以启动多个操作，然后等待它们全部完成。
// Io 后端可能会并发地运行它们：
//
//     var f1 = io.async(taskA, .{});
//     defer _ = f1.cancel(io);
//     var f2 = io.async(taskB, .{});
//     defer _ = f2.cancel(io);
//     const a = f1.await(io);
//     const b = f2.await(io);
//
// 注意 defer 模式：每个 async 调用之后都紧跟着一个 defer cancel。
// 这确保了即使我们提前返回或在到达 await 之前遇到错误，也能进行清理。
// 由于 await/cancel 是幂等的，如果我们已经调用过 await，那么 defer 就是无害的。
//
// 修复此程序以启动两个任务并收集它们的结果。
//
const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    // 异步启动这两个任务。
    var future_a = io.async(slowAdd, .{ 1, 2 });
    defer _ = future_a.cancel(io);
    var future_b = io.async(slowMul, .{ 6, 7 });
    defer _ = future_b.cancel(io);

    // 等待这两个结果。
    const sum = future_a.await(io);
    const product = future_b.await(io);

    print("{} + {} = {}\n", .{ 1, 2, sum });
    print("{} * {} = {}\n", .{ 6, 7, product });
    print("Total: {}\n", .{sum + product});
}

fn slowAdd(a: u32, b: u32) u32 {
    return a + b;
}

fn slowMul(a: u32, b: u32) u32 {
    return a * b;
}
