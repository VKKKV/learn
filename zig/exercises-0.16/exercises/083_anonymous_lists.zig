//
// 匿名结构体字面量语法也可以用于组合一个具有数组目标类型的“匿名列表”：
//
//     const foo: [3]u32 = .{10, 20, 30};
//
// 否则它就是一个“元组”：
//
//     const bar = .{10, 20, 30};
//
// 唯一的区别是目标类型。
//
const print = @import("std").debug.print;

pub fn main() void {
    // 请将 'hello' 设为一个类似于字符串的 u8 数组，而不改变值字面量。
    //
    // 不要改变这部分：
    //
    //     = .{ 'h', 'e', 'l', 'l', 'o' };
    //
    const hello: [5]u8 = .{ 'h', 'e', 'l', 'l', 'o' };
    print("I say {s}!\n", .{hello});
}
