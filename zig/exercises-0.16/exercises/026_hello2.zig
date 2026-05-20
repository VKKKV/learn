//
// 好消息！现在我们已经掌握了足够的知识来理解 Zig 中“真正”的 Hello World 程序
// ——一个使用系统标准输出 (Standard Out) 资源的程序...而这可能会失败！
//
const std = @import("std");

// 请注意，这个 main() 定义现在返回 "!void" 而不仅仅是 "void"。
// 由于没有指定具体的错误类型，这意味着 Zig 将推断错误类型。
// 这在 main() 的情况下是合适的，但在某些情况下会使函数难以处理（如函数指针）
// 甚至无法处理（如递归）。
//
// 你可以在此处找到更多信息：
// https://ziglang.org/documentation/master/#Inferred-Error-Sets
//
pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var stdout_writer = std.Io.File.stdout().writer(io, &.{});
    // ...and extract its interface so we can print() to it.
    const stdout = &stdout_writer.interface;

    try stdout.print("Hello world!\n", .{});
}
