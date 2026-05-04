//
// 糟糕，这段代码本该打印 "Hello world!"，但它需要
// 你的帮助。
//
// Zig 函数默认是私有的 (private)，但 main() 函数
// 必须是公有的 (public)。
//
// 使用 "pub" 语句可以让函数变为公有，如下所示：
//
//     pub fn foo() void {
//         ...
//     }
//
// 或许了解这一点能帮我们解决这个小程序
// 产生的错误？
//
const std = @import("std");

pub fn main() void {
    std.debug.print("Hello world!\n", .{});
}
