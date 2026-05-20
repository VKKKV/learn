//
// 哎呀！这个程序本该像我们的 Hello World 示例一样打印
// 一行文字。但我们忘记了如何导入 Zig 标准库 (Zig Standard Library)。
//
// @import() 函数是 Zig 内置的。它返回一个代表被导入代码的
// 值。将导入的值存储为一个与导入名同名的常量
// 是个好主意：
//
//     const foo = @import("foo");
//
// 请完成下方的导入：
//

const std = @import("std");

pub fn main() void {
    std.debug.print("Standard Library.\n", .{});
}

// 好奇者的补充：导入必须声明为常量 (constant)，因为它们
// 只能在编译时 (compile time) 而不是运行时 (run time) 使用。Zig 在
// 编译时评估常量值。别担心，我们稍后会详细介绍
// 导入。
// 另请参阅此回答：https://stackoverflow.com/a/62567550/695615
