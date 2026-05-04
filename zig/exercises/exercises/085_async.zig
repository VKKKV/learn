//
// 在以前版本的 Zig 中，async/await 使用像 'suspend'、'resume' 和 'async' 这样
// 直接操作栈帧（stackframes）的特殊关键字。这些关键字现在已不存在！
//
// Zig 0.16 用统一的 I/O 接口 std.Io 取代了它们。该接口使用虚函数表（VTable）模式
// ——即函数指针结构体——来抽象不同的并发后端：
//
//   * Threaded  - 基于线程池的 I/O
//   * Evented   - 为你的操作系统选择最佳的事件循环后端：
//       * Uring    在 Linux 上 (io_uring)
//       * Kqueue   在 BSD/macOS 上
//       * Dispatch 在 macOS 上 (Grand Central Dispatch)
//
// Io 结构体本身非常小：
//
//     const Io = struct {
//         userdata: ?*anyopaque,   // 后端的透明状态（opaque state）
//         vtable: *const VTable,   // 函数指针表
//     };
//
// 你的代码接收一个 Io 值并在其上调用方法。后端在初始化时选择——你的代码不需要知道它是哪一个！
//
// 在 Zig 0.16 中，main() 接收一个 std.process.Init 结构体，以选择加入 I/O 和并发支持：
//
//     pub fn main(init: std.process.Init) !void {
//         const io = init.io;
//         // ... 使用 io ...
//     }
//
// 让我们从简单的开始。修复 main 函数以从 init 中提取 Io 接口，然后使用它来获取当前时间。
//
const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.???;

    // 使用 Io 接口获取当前的挂钟时间。
    // 提示：Timestamp.now() 接受一个 Io 和一个 Clock 类型（.real = 挂钟）。
    const timestamp = std.Io.Timestamp.now(io, .real);

    // 打印自 Unix 纪元以来的时间戳（以秒为单位）。
    std.debug.print("Current time: {}s since epoch\n", .{timestamp.toSeconds()});
}
