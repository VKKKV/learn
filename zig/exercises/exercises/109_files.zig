//
// 直到现在，我们只在控制台打印输出，这对于对抗外星人和隐士记账来说已经足够了。
//
// 然而，许多其他任务需要与文件系统进行某些交互，文件系统是计算机上组织文件的基础结构。
//
// 文件系统为存储文件提供了层次结构，通过将文件组织到目录中（目录包含文件和其他目录），
// 从而创建一个可以导航的树状结构。
//
// 幸运的是，Zig 标准库提供了一个简单的 API 来与文件系统进行交互，详细文档请参阅此处：
//
// https://ziglang.org/documentation/master/std/#std.Io
//
// 在本练习中，我们将尝试：
//   - 创建一个新目录，
//   - 在目录中打开一个文件，
//   - 写入文件。
//
// 注意：为了简单起见，我们逐字节写入而不使用缓冲。在实际应用中，你通常会使用缓冲区以
// 获得更好的性能。我们将在以后的练习中学习缓冲 I/O。
//
const std = @import("std");

pub fn main(init: std.process.Init) !void {
    // 默认 I/O 实现
    const io = init.io;

    // 首先获取当前工作目录
    const cwd: std.Io.Dir = std.Io.Dir.cwd();

    // 然后我们将尝试创建一个新目录 /output/ 来存储我们的输出文件。
    cwd.createDir(io, "output", .default_dir) catch |e| switch (e) {
        // 你有可能想要多次运行此程序，并且路径可能已经创建，
        // 因此我们必须通过不执行任何操作来处理此错误。
        //
        // 我们想要捕获 error.PathAlreadyExists 并执行空操作
        ??? => {},
        // 如果有任何其他意外错误，我们直接将其透传
        else => return e,
    };

    // 然后我们将尝试打开我们刚创建的目录
    // 等一下...
    // 打开目录可能会失败！
    // 我们在这里该做什么？
    var output_dir: std.Io.Dir = try cwd.openDir(io, "output", .{});
    defer output_dir.close(io);

    // 我们尝试打开文件 `zigling.txt` 并将任何错误向上传递
    const file: std.Io.File = try output_dir.createFile(io, "zigling.txt", .{});
    // 在处理完文件后关闭它是一个好习惯，这样其他程序就可以读取它并防止数据损坏，
    // 但在这里我们还没有完成对文件的写入。
    // 如果 Zig 中有一个关键字允许你将代码执行“推迟”到作用域结束就好了……
    file.close(io);

    // 你不得将这些行移到文件关闭行之上！
    var file_writer = file.writer(io, &.{});
    const writer = &file_writer.interface;

    const byte_written = try writer.write("It's zigling time!");
    std.debug.print("Successfully wrote {d} bytes.\n", .{byte_written});
}
// 要检查你是否真的写入了文件，你可以：
// 1. 在文本编辑器中打开文件，或者
// 2. 使用以下命令之一在控制台打印文件内容：
//    Linux/macOS:   >> cat ./output/zigling.txt
//    Windows (CMD): >> type .\output\zigling.txt
//
//
// 更多关于创建文件的内容
//
// 注意在：
// ... try output_dir.createFile(io, "zigling.txt", .{});
//                                                  ^^^
//                 我们向函数调用传递了这个匿名结构体
//
// 这是具有默认字段的结构体 `CreateFlag`
// {
//      read: bool = false,
//      truncate: bool = true,
//      exclusive: bool = false,
//      lock: Lock = .none,
//      lock_nonblocking: bool = false,
//      mode: Mode = default_mode
// }
//
// 问题：
//   - 如果你想在打开文件后也能读取它，该怎么做？
//   - 查看结构体 `std.Io.Dir` 的文档：
//     https://ziglang.org/documentation/master/std/#std.Io.Dir
//       - 你能找到一个用于打开文件的函数吗？删除文件呢？
//       - 你可以对这些函数使用什么样的选项？
