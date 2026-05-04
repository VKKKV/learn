//
// 前提条件：
//    - 练习/109_files.zig，或者
//    - 创建文件 {project_root}/output/zigling.txt
//      内容为 `It's zigling time!` (总共 18 字节)
//
// 现在，如果我们不读取文件，那么写入文件就没有意义了，对吧？
// 让我们编写一个程序来读取我们刚创建的文件内容。
//
// 我假设你已经创建了适当的文件以使其正常运行。
//
// 好了，伙计，听仔细了。这是我们的行动计划。
//    - 首先，我们打开 {project_root}/output/ 目录
//    - 其次，我们在该目录中打开文件 `zigling.txt`
//    - 然后，我们初始化一个全为字母 'A' 的字符数组，并打印它
//    - 之后，我们将文件的内容读入数组
//    - 最后，我们打印出刚刚读取的内容
//
// 注意：为了简单起见，我们逐字节读取而不使用缓冲。在实际应用中，你通常会使用缓冲区以
// 获得更好的性能。我们将在以后的练习中学习缓冲 I/O。

const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    // 获取当前工作目录
    const cwd = std.Io.Dir.cwd();

    // 尝试打开 ./output，假设你已经完成了 109_files 练习
    var output_dir = try cwd.openDir(io, "output", .{});
    defer output_dir.close(io);

    // 尝试打开文件
    const file = try output_dir.openFile(io, "zigling.txt", .{});
    defer file.close(io);

    // 初始化一个全为字母 'A' 的 u8 数组
    // 我们需要选择数组的大小，64 看起来是个不错的数字
    // 修正下方的初始化
    var content = ['A']*64;
    // 这应该会打印出：`AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA`
    std.debug.print("{s}\n", .{content});

    var file_reader = file.reader(io, &.{});
    const reader = &file_reader.interface;

    // 好吧，看来在这种情况下武力威胁并不是解决办法
    // 你能到这里找到读取内容的方法吗？
    // https://ziglang.org/documentation/master/std/#std.Io.Reader
    // 提示：寻找一个读入切片 (slice) 的方法
    const bytes_read = zig_read_the_file_or_i_will_fight_you(&content);

    // 哇，太吵了。我知道你对 zigling time 感到兴奋，但请低调一点。
    // 你能只打印我们从文件中读取的内容吗？
    std.debug.print("Successfully Read {d} bytes: {s}\n", .{
        bytes_read,
        content, // 仅更改此行
    });
}
