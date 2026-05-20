//
// 既然我们已经知道如何获取 Io 值，那就让我们用它来进行异步执行吧！
//
// io.async() 启动一个函数并返回一个 Future。在对其调用 .await() 之前，结果不一定可用：
//
//     var future = io.async(someFunction, .{ arg1, arg2 });
//     const result = future.await(io);
//
// 该函数“可能”立即运行，也可能在另一个线程上运行——你的代码不需要关心！
// 这就是 Io 抽象之美。
//
// 重要提示：每个 Future “必须”被 .await() 或 .cancel()。否则会导致资源泄漏！
// 一个安全的模式是：
//
//     var future = io.async(myFn, .{});
//     defer _ = future.cancel(io);  // 安全网
//     // ... 稍后，如果我们想要结果：
//     const result = future.await(io);
//     // （在 cancel 之后调用 await 是可以的——它只是返回结果）
//
// .await() 和 .cancel() 都会阻塞直到任务完成并返回结果。
// 不同之处在于 .cancel() 还会请求任务在下一个取消点停止。
// 多次调用其中任何一个都是安全的——后续调用只会返回结果的副本。
//
// 修复此程序，使 computeAnswer 异步运行，并正确等待其结果。
//
const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    // Launch computeAnswer asynchronously.
    var future = io.async(computeAnswer, .{ 6, 7 });
    defer _ = future.cancel(io); // always clean up!

    print("Computing... ", .{});

    // 现在收集结果。Future 上的哪个方法可以给我们结果值，并阻塞直到结果准备好？
    const answer = future.result;

    print("The answer is: {}\n", .{answer});
}

fn computeAnswer(a: u32, b: u32) u32 {
    return a * b;
}
