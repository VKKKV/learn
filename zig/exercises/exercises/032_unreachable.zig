//
// Zig 有一个 "unreachable" 语句。当你想要告诉编译器某段代码分支永远不应该被执行，
// 并且到达该分支本身就是一个错误时，请使用它。
//
//     if (true) {
//         ...
//     } else {
//         unreachable;
//     }
//
// 这里我们制作了一个小型虚拟机，它对单个数值执行数学运算。它看起来很棒，
// 但有一个小问题：switch 语句没有覆盖 u8 数字的所有可能值！
//
// 我们知道只有三种操作，但 Zig 不知道。使用 unreachable 语句使 switch 完整。
// 否则后果自负（Or ELSE）。 :-)
//
const std = @import("std");

pub fn main() void {
    const operations = [_]u8{ 1, 1, 1, 3, 2, 2 };

    var current_value: u32 = 0;

    for (operations) |op| {
        switch (op) {
            1 => {
                current_value += 1;
            },
            2 => {
                current_value -= 1;
            },
            3 => {
                current_value *= current_value;
            },
            else => unreachable,
        }

        std.debug.print("{} ", .{current_value});
    }

    std.debug.print("\n", .{});
}
