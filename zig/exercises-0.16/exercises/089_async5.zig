//
// 新 Io 系统最重要的特性之一是结构化取消（structured cancellation）！
//
// 每个 Future 都有一个 .cancel() 方法，它：
//   1. 请求任务停止（在下一个“取消点”通过 error.Canceled）
//   2. “阻塞”直到任务实际完成
//   3. 返回任务产生的任何结果
//
// “取消点”是任何可以返回 error.Canceled 的 Io 函数——最常见的是 io.sleep()：
//
//     fn myTask(io: std.Io) u32 {
//         io.sleep(...) catch |err| switch (err) {
//             error.Canceled => return 0,  // 错误处理
//         };
//         return 42;
//     }
//
// 这与杀死线程有本质的不同——任务有机会进行清理并返回一个值！
//
// 记住：.await() 和 .cancel() 都会阻塞并返回结果。唯一的区别是 .cancel() 还会发送取消请求。
// 而且两者都是幂等的——再次调用其中任何一个都只会返回相同的结果。
//
// 修复此程序：慢速任务本来需要 10 秒，但我们在 1 秒后将其取消。
// 任务应该检测到取消并提前返回。
//
const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var future = io.async(slowTask, .{io});
    defer _ = future.cancel(io); // 安全网

    // 等待 1 秒，然后取消而不是等待完整的 10 秒。
    io.sleep(std.Io.Duration.fromSeconds(1), .awake) catch {};

    print("Canceling slow task...\n", .{});

    // 我们不想等 10 秒！
    // 哪个 Future 方法会请求取消“并”返回结果？
    const result = future.cancel(io);

    print("Task returned: {}\n", .{result});
}

fn slowTask(io: std.Io) u32 {
    print("Starting long computation...\n", .{});

    // 尝试休眠 10 秒——但我们可能会被取消！
    io.sleep(std.Io.Duration.fromSeconds(10), .awake) catch |err| switch (err) {
        error.Canceled => {
            print("Task was canceled, cleaning up.\n", .{});
            return 0;
        },
    };

    print("Task completed normally.\n", .{});
    return 42;
}
