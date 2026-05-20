//
// 有时你想要让多个任务竞赛，并对最先完成的任务做出反应。这就是 Select 的用途！
//
// Select 类似于 Group，但允许你在任务完成时接收单个结果——一次一个：
//
//     const Race = std.Io.Select(union(enum) {
//         fast: u32,
//         slow: u32,
//     });
//
//     var buffer: [2]Race.Union = undefined;
//     var sel = Race.init(io, &buffer);
//
//     sel.async(.fast, fastFn, .{io});
//     sel.async(.slow, slowFn, .{io});
//
//     const winner = try sel.await();  // 返回第一个完成的结果
//     switch (winner) {
//         .fast => |val| ...,
//         .slow => |val| ...,
//     }
//     sel.cancelDiscard();  // 取消剩余任务，丢弃结果
//
// 与所有异步原语一样：在 Select 中生成的任务“必须”进行清理。
// 使用 sel.cancel() 逐个获取剩余结果（用于资源清理），
// 或者如果你不需要它们，使用 sel.cancelDiscard()。
//
// 缓冲区必须足够大，以便容纳在调用 cancelDiscard() 之前可能完成的所有任务。
//
// 修复此程序以接收比赛的获胜者。
//
const std = @import("std");
const print = std.debug.print;

const RaceResult = std.Io.Select(union(enum) {
    hare: []const u8,
    tortoise: []const u8,
});

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var buffer: [2]RaceResult.Union = undefined;
    var sel = RaceResult.init(io, &buffer);

    sel.async(.hare, runHare, .{io});
    sel.async(.tortoise, runTortoise, .{io});

    // 等待第一个完成者。
    // 哪个 Select 方法返回第一个完成的结果？
    const winner = try sel.await();

    switch (winner) {
        .hare => |msg| print("Hare: {s}\n", .{msg}),
        .tortoise => |msg| print("Tortoise: {s}\n", .{msg}),
    }

    // 清理失败者——我们不需要它们的结果。
    sel.cancelDiscard();
}

fn runHare(io: std.Io) []const u8 {
    // 野兔很快——只需 1 秒！
    io.sleep(std.Io.Duration.fromSeconds(1), .awake) catch return "I got canceled!";
    return "I'm fast!";
}

fn runTortoise(io: std.Io) []const u8 {
    // 乌龟很慢——需要 10 秒。
    io.sleep(std.Io.Duration.fromSeconds(10), .awake) catch return "I got canceled!";
    return "Slow and steady...";
}
