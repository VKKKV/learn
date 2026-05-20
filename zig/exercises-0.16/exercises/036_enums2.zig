//
// 枚举（Enums）实际上只是一组数字。你可以让编译器来编号，也可以显式地分配它们。
// 你甚至可以指定所使用的数值类型。
//
//     const Stuff = enum(u8){ foo = 16 };
//
// 你可以使用内置函数 @intFromEnum() 获取整数。我们将在后面的练习中正式学习内置函数。
//
//     const my_stuff: u8 = @intFromEnum(Stuff.foo);
//
// 注意该内置函数是如何以 "@" 开头的，就像我们一直在使用的 @import() 函数一样。
//
const std = @import("std");

// Zig 允许我们以十六进制格式编写整数：
//
//     0xf (是十六进制下的值 15)
//
// Web 浏览器允许我们使用十六进制数字指定颜色，其中每个字节代表红、绿或蓝分量（RGB）的亮度，
// 两个十六进制数字为一个字节，取值范围为 0-255：
//
//     #RRGGBB
//
// 请定义并使用纯蓝色值 Color：
const Color = enum(u32) {
    red = 0xff0000,
    green = 0x00ff00,
    blue = 0x0000ff,
};

pub fn main() void {
    // 还记得 Zig 的多行字符串吗？它们又出现了。
    // 另外，看看这个酷炫的格式化字符串：
    //
    //     {x:0>6}
    //      ^
    //      x       类型（'x' 是小写十六进制）
    //       :      分隔符（格式化语法所需）
    //        0     填充字符（默认为 ' '）
    //         >    对齐（'>' 右对齐）
    //          6   宽度（使用填充强制宽度）
    //
    // 请将此格式添加到蓝色值。
    // （更好的是，尝试不带它，或者尝试其中的一部分，看看打印出什么！）
    std.debug.print(
        \\<p>
        \\  <span style="color: #{x:0>6}">Red</span>
        \\  <span style="color: #{x:0>6}">Green</span>
        \\  <span style="color: #{x:0>6}">Blue</span>
        \\</p>
        \\
    , .{
        @intFromEnum(Color.red),
        @intFromEnum(Color.green),
        @intFromEnum(Color.blue), // 哎呀！我们漏掉了什么！
    });
}
