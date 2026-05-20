//
// 在练习 089 中，我们了解到取消发生在
// “取消点” (cancellation points) —— 即任何可以返回
// error.Canceled 的 Io 函数。
//
// 但有时任务有一个“绝不能”被中断的临界区 ——
// 例如，将一致的状态写入磁盘，或完成一项事务。
//
// Io 为此提供了取消保护 (CancelProtection)：
//
//     const old = io.swapCancelProtection(.blocked);
//     defer _ = io.swapCancelProtection(old);

//     // 在此块中，没有 Io 函数会返回 error.Canceled。
//     // 取消请求将被保留，直到保护恢复。
//
// 有两种状态：
//   .unblocked —— 正常：取消点可以触发 (默认)
//   .blocked   —— 受保护：绝不会返回 error.Canceled
//
// 还有 io.checkCancel() —— 一个纯粹的取消点，
// 它除了在有待处理的取消请求时返回 error.Canceled 之外什么都不做。
// 在较长的 CPU 密集型循环中非常有用。
//
// 还有 io.recancel() —— 重新激活已消耗的取消请求，
// 以便下一个取消点再次触发。
//
// 修复此程序，使临界区即使在任务被取消时也能完成。
//
const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var future = io.async(importantTask, .{io});
    defer _ = future.cancel(io);

    // 给任务一些时间来启动并进入其临界区。
    io.sleep(std.Io.Duration.fromMilliseconds(200), .awake) catch {};

    // 在任务处于受保护部分时进行取消。
    const result = future.cancel(io);
    print("Task result: {s}\n", .{result});
}

fn importantTask(io: std.Io) []const u8 {
    print("Starting critical section...\n", .{});

    // 保护此部分不被取消。
    // 哪种方法可以交换取消保护状态？
    const old = io.swapCancelProtection(.blocked);
    defer _ = io.swapCancelProtection(old);

    // 即使我们在休眠期间被取消，由于保护处于激活状态，
    // 这个休眠也“不会”返回 error.Canceled！
    io.sleep(std.Io.Duration.fromMilliseconds(300), .awake) catch |err| switch (err) {
        error.Canceled => {
            // 在受保护状态下这绝不应该发生！
            return "ERROR: canceled during critical section!";
        },
    };

    print("Critical section completed safely.\n", .{});
    return "All data saved.";
}
