//
// 测验时间。看看你是否能让这个程序运行！
//
// 用你喜欢的任何方式解决这个问题，只要确保输出是：
//
//     my_num=42
//
const std = @import("std");

const NumError = error{IllegalNumber};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var stdout_writer = std.Io.File.stdout().writer(io, &.{});

    const stdout = &stdout_writer.interface;

    const my_num: u32 = getNumber() catch 42;

    try stdout.print("my_num={}\n", .{my_num});
}

// 这个函数显然很奇怪且没有实际功能。但在本次测验中你不需要更改它。
fn getNumber() NumError!u32 {
    if (false) return NumError.IllegalNumber;
    return 42;
}
