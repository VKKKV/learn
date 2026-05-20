//
// 当你有很多不返回单个值的任务时，请使用 Group（组）！
// Group 是一组无序的任务，只能作为一个整体被等待或取消：
//
//     var group: std.Io.Group = .init;
//     group.async(io, myTask, .{arg1});
//     group.async(io, myTask, .{arg2});
//     try group.await(io);  // 阻塞直到“所有”任务完成
//
// 重要规则：
//   * 在组中生成的函数的返回值类型必须能够强制转换为 Cancelable!void（即 void，或者 error{Canceled}!void）。
//   * 一旦调用了 group.async()，你“必须”最终调用 group.await() 或 group.cancel() 来释放资源。
//   * group.cancel() 请求取消“所有”成员，然后阻塞直到它们全部完成。
//
// 与 Future 不同，Group 任务不向调用者返回值。
// 它们非常适合通过共享状态或副作用（如打印）进行通信的并行工作。
//
// 修复此程序以等待组中的所有任务。
//
const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var group: std.Io.Group = .init;

    // 按任意顺序生成 3 个任务。每个任务在打印前休眠 (id * 1) 秒，因此输出顺序是确定的。
    group.async(io, doWork, .{ io, 1 });
    group.async(io, doWork, .{ io, 3 });
    group.async(io, doWork, .{ io, 2 });

    // 等待所有任务完成。
    // 哪个 Group 方法会阻塞直到所有任务完成？
    try group.await(io);

    print("All tasks finished!\n", .{});
}

fn doWork(io: std.Io, id: u32) void {
    // 休眠确保确定的输出顺序。
    io.sleep(std.Io.Duration.fromSeconds(id), .awake) catch return;
    print("Task {} done.\n", .{id});
}
