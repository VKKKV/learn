//
// 当多个异步任务访问共享数据时，你需要
// 同步！Io 为此提供了一个互斥锁 (Mutex)：
//
//     var mutex: std.Io.Mutex = .init;
//
//     // 在任务中：
//     try mutex.lock(io);       // 阻塞直到获得锁
//     defer mutex.unlock(io);
//     // ... 临界区：可以安全地修改共享数据 ...
//
// 如果没有互斥锁，并发任务可能会同时读写
// 同一块内存，从而导致数据竞争 (data race) —— 结果
// 将是不可预测的。
//
// mutex.lock() 是一个取消点 (cancellation point) —— 它可能返回
// error.Canceled。还有一个 tryLock()，它会立即返回
// (如果获得锁则为 true，否则为 false)。
//
// 修复此程序，使计数器能够正确同步。
// 如果不修复，最终计数将是不可预测的。
// 修复后，四个任务各递增 100 次 = 400。
//
const std = @import("std");
const print = std.debug.print;

const SharedState = struct {
    counter: u32 = 0,
    mutex: std.Io.Mutex = .init,
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var state = SharedState{};

    var group: std.Io.Group = .init;

    group.async(io, increment, .{ io, &state, 100 });
    group.async(io, increment, .{ io, &state, 100 });
    group.async(io, increment, .{ io, &state, 100 });
    group.async(io, increment, .{ io, &state, 100 });

    try group.await(io);

    print("Counter: {}\n", .{state.counter});
}

fn increment(io: std.Io, state: *SharedState, times: u32) void {
    for (0..times) |_| {
        // 在修改共享状态之前获取锁。
        // 哪种 Mutex 方法会阻塞直到获得锁？
        state.mutex.lock(io) catch return;
        defer state.mutex.unlock(io); // <-- 这里缺少了什么？

        // 休眠以让其他任务在此期间有机会运行。
        // 我们这样做只是为了让非确定性更加明显。
        io.sleep(std.Io.Duration.fromMilliseconds(1), .awake) catch {};

        // 如果你忽略了锁定互斥锁会发生什么？

        state.counter += 1;
    }
}
