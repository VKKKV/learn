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
// pub fn main(init: std.process.Init) !void {
// 0.15+
pub fn main() !void {
    // 1. 获取 stdout 文件句柄
    const file = std.fs.File.stdout();

    // 2. 创建一个带缓冲区的 writer (例如，1024 字节)
    // 默认缓冲：新的 I/O 子系统需要缓冲区以尽量减少昂贵的系统调用。
    // 如果你不需要缓冲区，可以传递一个空切片 (&.{}), 但这会比较慢。
    // var buffer: [1024]u8 = undefined;
    var stdout_writer = file.writer(&.{});

    // 3. 访问接口并打印
    const stdout = &stdout_writer.interface;
    try stdout.print("Hello world!\n", .{});
}
