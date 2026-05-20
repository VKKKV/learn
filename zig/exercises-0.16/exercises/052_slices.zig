//
// 我们已经看到传递数组可能会很尴尬。也许你还记得 quiz3 中那个特别可怕的函数定义？
// 那个函数只能接收长度恰好为 4 的数组！
//
//     fn printPowersOfTwo(numbers: [4]u16) void { ... }
//
// 这就是数组的问题所在——它们的大小是数据类型的一部分，并且必须硬编码到该类型的每次使用中。
// 这个 digits 数组永远都是 [10]u8：
//
//     var digits = [10]u8{ 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 };
//
// 幸好，Zig 有切片（slices），它们允许你动态地指向起始项并提供长度。
// 下面是我们数字数组的切片：
//
//     const foo = digits[0..1];  // 0
//     const bar = digits[3..9];  // 3 4 5 6 7 8
//     const baz = digits[5..9];  // 5 6 7 8
//     const all = digits[0..];   // 0 1 2 3 4 5 6 7 8 9
//
// 如你所见，切片 [x..y] 从索引 x 处的第一个项开始，到索引 y-1 处的最后一项结束。
// 你可以省略 y 来获取“剩余的所有项”。
//
// u8 数组的切片类型是 []u8。
//
const std = @import("std");

pub fn main() void {
    var cards = [8]u8{ 'A', '4', 'K', '8', '5', '2', 'Q', 'J' };

    // 请将前 4 张牌放入 hand1，其余的放入 hand2。
    const hand1: []u8 = cards[0..4];
    const hand2: []u8 = cards[4..];

    std.debug.print("Hand1: ", .{});
    printHand(hand1);

    std.debug.print("Hand2: ", .{});
    printHand(hand2);
}

// 请帮帮这个函数（lend a hand）。确切地说，是一个 u8 切片类型的 hand。
fn printHand(hand: []u8) void {
    for (hand) |h| {
        std.debug.print("{u} ", .{h});
    }
    std.debug.print("\n", .{});
}
//
// 有趣的事实：在底层，切片被存储为一个指向第一项的指针和一个长度。
