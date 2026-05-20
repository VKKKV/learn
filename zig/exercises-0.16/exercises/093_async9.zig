//
// 我们一直在使用 io.async() 来启动任务。但还有一个
// 更强大的变体：io.concurrent()。
//
// 区别如下：
//
//   io.async():
//     * 该函数可能在独立的并发单元上运行，
//       也可能在调用者上立即运行 (同步)。
//     * 永不失败 —— 如果没有可用的并发资源，它就会
//       立即运行该函数。
//     * 更具移植性，适用于所有 Io 后端。
//
//   io.concurrent():
//     * 保证 (GUARANTEES) 使用独立的并发单元。
//     * 如果资源枯竭或后端不支持，可能会失败并返回 error.ConcurrencyUnavailable。
//     * 当你“需要”任务独立于调用者运行时使用它。
//
// 什么是“并发单元”？这取决于后端！
// Threaded 后端使用操作系统线程。但 Evented 后端
// (Uring, Kqueue, Dispatch) 使用 M:N 绿线程 / 纤程 (fibers)，
// 即使在“单个”操作系统线程上也可以提供并发性。
// 你的代码不需要知道其中的区别。
//
// 因为 concurrent() 可能会失败，所以你必须处理错误：
//
//     var future = try io.concurrent(myFn, .{args});
//     defer _ = future.cancel(io);
//     const result = future.await(io);
//
// 让我们尝试一个来自信号处理的简化示例：
// 假设我们正在噪声水平之上寻找信号的起点。
// 为此，我们将每个条目从头到尾与阈值 (threshold) 进行比较。
// 为了稍微加快速度，我们将信号分成两半，并让两个并行工作者搜索它们。
// 谁先找到起点谁就“获胜”，从而结束另一个搜索。
//
// 正如我所说，这是一个简化的解释，
// 但在实践中，它的工作方式大致如此。
//
const std = @import("std");
const Io = std.Io;
const print = std.debug.print;

const SearchResult = struct {
    found: bool,
    worker_id: u8 = 0,
    index: usize = 0,
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    const data = [_]u32{ 10, 23, 45, 67, 12, 69, 3, 54, 69, 42, 68, 56, 71, 79, 79, 75, 70, 77 };
    const threshold = 70;
    const mid = data.len / 2;

    // 一个可容纳一个结果的队列。
    var buf: [1]SearchResult = undefined;
    var queue = Io.Queue(SearchResult).init(&buf);

    // 启动两个工作者，每个搜索数组的一半。
    // 记住，我们希望它们被保证是独立的并发单元。
    var f1 = try io.concurrent(searchThreshold, .{ io, data[0..mid], threshold, 0, 0, &queue });
    defer _ = f1.cancel(io);

    var f2 = try io.concurrent(searchThreshold, .{ io, data[mid..], threshold, mid, 1, &queue });
    defer _ = f2.cancel(io);

    // 等待第一个结果。
    const result = try queue.getOne(io);

    if (result.found)
        print("Worker {} found signal start over threshold at index {}!\n", .{ result.worker_id, result.index });
}

fn searchThreshold(
    io: Io,
    slice: []const u32,
    threshold: u32,
    base_offset: usize,
    worker_id: u8,
    queue: *Io.Queue(SearchResult),
) void {
    for (slice, 0..) |val, i| {
        // 这个暂停是必要的，以便在另一个进程已经完成时，
        // 该进程可以被取消。如果没有这个暂停，
        // 所有工作者都将继续运行直到结束。
        io.sleep(Io.Duration.fromMilliseconds(1), .awake) catch return;

        // 为了对此进行测试，你可以取消注释此行以查看工作者的工作情况，
        // 然后注释掉暂停。
        // print("id: {} - val: {}\n", .{ worker_id, val });

        if (val >= threshold) {
            queue.putOne(io, .{
                .found = true,
                .worker_id = worker_id,
                .index = base_offset + i,
            }) catch return;
            return;
        }
    }

    // 未找到任何内容
    queue.putOneUncancelable(io, .{ .found = false }) catch return;
}
