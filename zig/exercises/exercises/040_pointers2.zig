//
// 请务必注意，变量指针和常量指针是不同的类型。
//
// 已知：
//
//     var foo: u8 = 5;
//     const bar: u8 = 5;
//
// 则：
//
//     &foo 的类型是 "*u8"
//     &bar 的类型是 "*const u8"
//
// 你总是可以创建一个指向可变值（var）的常量指针（const pointer），
// 但你不能创建一个指向不可变值（const）的可变指针（var pointer）。
// 这听起来像是一个逻辑谜题，但它只是意味着一旦数据被声明为不可变，
// 你就不能强行将其转换为可变类型。
// 将可变数据视为不稳定的甚至是危险的。Zig 总是让你“更安全”，而绝不会“不安全”。
//
const std = @import("std");

pub fn main() void {
    const a: u8 = 12;
    const b: *const u8 = &a; // 修复这个！

    std.debug.print("a: {}, b: {}\n", .{ a, b.* });
}
