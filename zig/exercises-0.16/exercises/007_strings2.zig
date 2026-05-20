//
// 这里有一个有趣的特性：Zig 拥有多行字符串！
//
// 要创建多行字符串，请在每行开头放置 '\\'，
// 就像代码注释一样，但使用反斜杠：
//
//     const two_lines =
//         \\Line One
//         \\Line Two
//     ;
//
// 看看你是否能让这个程序打印一些歌词。
//
const std = @import("std");

pub fn main() void {
    const lyrics =
        \\Ziggy played guitar
        \\Jamming good with Andrew Kelley
        \\And the Spiders from Mars
    ;

    std.debug.print("{s}\n", .{lyrics});
}
