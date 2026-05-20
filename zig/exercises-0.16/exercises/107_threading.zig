//
// 在练习 84-91 中，我们了解了用于并发执行的 Zig Io 接口：
// io.async(), Group, Select 和 Futures。在底层，Threaded
// 后端为你管理一个真实的操作系统线程池 —— 包括调度、
// 取消和资源清理。
//
// 但有时你需要直接控制线程：
//   * 长生命周期的专用工作线程
//   * 特定的栈大小或线程数
//   * 没有 Io 接口可用的代码
//   * 细粒度的同步模式
//
// 这就是 std.Thread 发挥作用的地方。它为你提供了一个原始的操作系统线程，
// 由你自行创建、管理和加入 (join)。没有池，没有 Futures，没有自动取消
// —— 但拥有完全控制权。
//
// 下图大致说明了各种类型的进程执行之间的区别：
//
//
// Synchronous  Asynchronous
// Processing   Processing        Multithreading
// ┌──────────┐ ┌──────────┐  ┌──────────┐ ┌──────────┐
// │ Thread 1 │ │ Thread 1 │  │ Thread 1 │ │ Thread 2 │
// ├──────────┤ ├──────────┤  ├──────────┤ ├──────────┤    总耗时
// └──┼┼┼┼┼───┴─┴──┼┼┼┼┼───┴──┴──┼┼┼┼┼───┴─┴──┼┼┼┼┼───┴──┬───────┬───────┬──
//    ├───┤        ├───┤         ├───┤        ├───┤      │       │       │
//    │ T │        │ T │         │ T │        │ T │      │       │       │
//    │ a │        │ a │         │ a │        │ a │      │       │       │
//    │ s │        │ s │         │ s │        │ s │      │       │       │
//    │ k │        │ k │         │ k │        │ k │      │       │       │
//    │   │        │   │         │   │        │   │      │       │       │
//    │ 1 │        │ 1 │         │ 1 │        │ 3 │      │       │       │
//    └─┬─┘        └─┬─┘         └─┬─┘        └─┬─┘      │       │       │
//      │            │             │            │      5 Sec     │       │
// ┌────┴───┐      ┌─┴─┐         ┌─┴─┐        ┌─┴─┐      │       │       │
// │ 阻塞   │      │ T │         │ T │        │ T │      │       │       │
// └────┬───┘      │ a │         │ a │        │ a │      │       │       │
//      │          │ s │         │ s │        │ s │      │     8 Sec     │
//    ┌─┴─┐        │ k │         │ k │        │ k │      │       │       │
//    │ T │        │   │         │   │        │   │      │       │       │
//    │ a │        │ 2 │         │ 2 │        │ 4 │      │       │       │
//    │ s │        └─┬─┘         ├───┤        ├───┤      │       │       │
//    │ k │          │           │┼┼┼│        │┼┼┼│      ▼       │    10 Sec
//    │   │        ┌─┴─┐         └───┴────────┴───┴─────────     │       │
//    │ 1 │        │ T │                                         │       │
//    └─┬─┘        │ a │                                         │       │
//      │          │ s │                                         │       │
//    ┌─┴─┐        │ k │                                         │       │
//    │ T │        │   │                                         │       │
//    │ a │        │ 1 │                                         │       │
//    │ s │        ├───┤                                         │       │
//    │ k │        │┼┼┼│                                         ▼       │
//    │   │        └───┴────────────────────────────────────────────     │
//    │ 2 │                                                              │
//    ├───┤                                                              │
//    │┼┼┼│                                                              ▼
//    └───┴────────────────────────────────────────────────────────────────
//
//
// 该图仿照了一篇博客中的图表，该博客详细解释了异步处理和多线程之间的区别：
// https://blog.devgenius.io/multi-threading-vs-asynchronous-programming-what-is-the-difference-3ebfe1179a5
//
// 我们的练习本质上是阐明 Zig 中的方法，因此我们尽量保持简单。
// 多线程本身已经够难了。 ;-)
//
const std = @import("std");

pub fn main() !void {
    // 这是在并行处理开始之前进行准备工作的地方。
    std.debug.print("Starting work...\n", .{});

    // 这些花括号非常重要，它们对于封闭调用线程的区域是必要的。
    // 如果没有这些括号，程序就不会等待线程结束，它们会继续运行直到超出
    // 程序终点。
    {
        // 现在我们启动第一个线程，以数字作为参数
        const handle = try std.Thread.spawn(.{}, thread_function, .{1});

        // 等待线程完成，然后释放 `spawn()` 时创建的所有资源。
        defer handle.join();

        // 第二个线程
        const handle2 = try std.Thread.spawn(.{}, thread_function, .{4}); // 这不对吧？
        defer handle2.join();

        // 第三个线程
        const handle3 = try std.Thread.spawn(.{}, thread_function, .{3});
        defer handle3.join(); // <-- 缺少了一些东西

        // 线程启动后，它们并行运行，我们仍然可以在中间做一些工作。
        var io_instance: std.Io.Threaded = .init_single_threaded;
        const io = io_instance.io();
        try io.sleep(std.Io.Duration.fromMilliseconds(400), .awake);
        std.debug.print("Some weird stuff, after starting the threads.\n", .{});
    }
    // 在我们离开封闭区域后，我们会等待线程运行完毕（如果尚未运行完毕）。
    std.debug.print("Zig is cool!\n", .{});
}

// 此函数随我们设置的每个线程启动。在我们的示例中，
// 我们将线程编号作为参数传递。
fn thread_function(id: usize) !void {
    var io_instance: std.Io.Threaded = .init_single_threaded;
    const io = io_instance.io();
    try io.sleep(std.Io.Duration.fromMilliseconds(100 * @as(isize, @intCast(id))), .awake);
    std.debug.print("thread {d}: {s}\n", .{ id, "started." });

    // 此计时器模拟线程的工作。
    const work_time = 300 * ((5 - id % 3) - 2);
    try io.sleep(std.Io.Duration.fromMilliseconds(@intCast(work_time)), .awake);

    std.debug.print("thread {d}: {s}\n", .{ id, "finished." });
}
// 这是并行运行线程最简单的方法。但在一般情况下，需要更多的管理工作，
// 例如通过建立线程池并允许线程使用信号量 (semaphores) 相互通信。
//
// 但那是另一个练习的主题。
