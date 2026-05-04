//
// 还记得我们使用 "unreachable" 语句制作的那个小型数学虚拟机吗？
// 好吧，我们使用操作码（op codes）的方式存在两个问题：
//
//   1. 必须通过数字来记忆操作码是不好的。
//   2. 我们必须使用 "unreachable"，因为 Zig 无法知道有多少个有效的操作码。
//
// “enum” 是一种 Zig 构造，它允许你为数值命名并将它们存储在一个集合中。
// 它们看起来很像错误集（error sets）：
//
//     const Fruit = enum{ apple, pear, orange };
//
//     const my_fruit = Fruit.apple;
//
// 让我们用枚举（enum）来代替上一个版本中使用的数字！
//
const std = @import("std");

// 请完成枚举！
const Ops = enum { inc, dec, pow };

pub fn main() void {
    const operations = [_]Ops{
        Ops.inc,
        Ops.inc,
        Ops.inc,
        Ops.pow,
        Ops.dec,
        Ops.dec,
    };

    var current_value: u32 = 0;

    for (operations) |op| {
        switch (op) {
            Ops.inc => {
                current_value += 1;
            },
            Ops.dec => {
                current_value -= 1;
            },
            Ops.pow => {
                current_value *= current_value;
            },
            // 不需要 "else"！这是为什么？
        }

        std.debug.print("{} ", .{current_value});
    }

    std.debug.print("\n", .{});
}
