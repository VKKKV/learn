//
// 任务经常需要通信！Io 为此提供了队列 (Queue) ——
// 一个用于在任务之间传递数据的有界、线程安全通道：
//
//     var backing: [16]u32 = undefined;
//     var queue: std.Io.Queue(u32) = .init(&backing);
//
//     // 生产者 (Producer) 任务：
//     try queue.putOne(io, value);    // 如果队列已满则阻塞
//
//     // 消费者 (Consumer) 任务：
//     const val = try queue.getOne(io);  // 如果队列为空则阻塞
//
// 当生产者完成后，它会调用 queue.close(io) 来发出信号，
// 表示不再有数据发送。之后，一旦队列排空，
// getOne() 将返回 error.Closed。
//
// 这是经典的生产者/消费者模式 —— 一个任务
// 生成工作，另一个任务处理工作，队列则自动处理
// 所有的同步工作。
//
// 修复此程序：生产者发送数字 1..10，
// 消费者对它们求和。预期的总和是 55。
//
const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var backing: [4]u32 = undefined;
    var queue: std.Io.Queue(u32) = .init(&backing);

    var group: std.Io.Group = .init;

    group.async(io, producer, .{ io, &queue });
    group.async(io, consumer, .{ io, &queue });

    try group.await(io);
}

fn producer(io: std.Io, queue: *std.Io.Queue(u32)) void {
    // 将数字 1 到 10 发送到队列中。
    for (1..11) |i| {
        // 哪种 Queue 方法会发送单个元素，并在已满时阻塞？
        queue.putOne(io, @intCast(i)) catch return;
    }
    // 发信号表示我们已完成发送。
    queue.close(io);
}

fn consumer(io: std.Io, queue: *std.Io.Queue(u32)) void {
    var sum: u32 = 0;
    while (true) {
        const value = queue.getOne(io) catch |err| switch (err) {
            error.Closed => break,
            error.Canceled => return,
        };
        sum += value;
    }
    print("Sum of 1..10 = {}\n", .{sum});
}
