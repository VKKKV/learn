//
// 现在你已经知道 "defer" 是如何工作的了，让我们用它做点更有趣的事情。
//
const std = @import("std");

pub fn main() void {
    const animals = [_]u8{ 'g', 'c', 'd', 'd', 'g', 'z' };

    for (animals) |a| printAnimal(a);

    std.debug.print("done.\n", .{});
}

// 这个函数 *应该* 在括号中打印动物名称，例如 "(Goat) "，
// 但我们需要以某种方式打印结束括号，即使这个函数可能在四个不同的地方返回！
fn printAnimal(animal: u8) void {
    std.debug.print("(", .{});

    defer std.debug.print(") ", .{}); // <---- 怎么做？！

    if (animal == 'g') {
        std.debug.print("Goat", .{});
        return;
    }
    if (animal == 'c') {
        std.debug.print("Cat", .{});
        return;
    }
    if (animal == 'd') {
        std.debug.print("Dog", .{});
        return;
    }

    std.debug.print("Unknown", .{});
}
