//
// "switch" 语句允许你匹配表达式的可能值，并为每个值执行不同的操作。
//
// 这个 switch：
//
//     switch (players) {
//         1 => startOnePlayerGame(),
//         2 => startTwoPlayerGame(),
//         else => {
//             alert();
//             return GameError.TooManyPlayers;
//         }
//     }
//
// 等同于这个 if/else:
//
//     if (players == 1) startOnePlayerGame();
//     else if (players == 2) startTwoPlayerGame();
//     else {
//         alert();
//         return GameError.TooManyPlayers;
//     }
//
const std = @import("std");

pub fn main() void {
    const lang_chars = [_]u8{ 26, 9, 7, 42 };

    for (lang_chars) |c| {
        switch (c) {
            1 => std.debug.print("A", .{}),
            2 => std.debug.print("B", .{}),
            3 => std.debug.print("C", .{}),
            4 => std.debug.print("D", .{}),
            5 => std.debug.print("E", .{}),
            6 => std.debug.print("F", .{}),
            7 => std.debug.print("G", .{}),
            8 => std.debug.print("H", .{}),
            9 => std.debug.print("I", .{}),
            10 => std.debug.print("J", .{}),
            // ... 我们不需要中间的所有内容 ...
            25 => std.debug.print("Y", .{}),
            26 => std.debug.print("Z", .{}),
            else => std.debug.print("?", .{}),
            // Switch 语句必须是“穷举式” (exhaustive) 的（必须匹配所有可能的值）。
            // 请为此 switch 添加一个 "else"，以便当 c 不属于任何现有匹配项时
            // 打印一个问号 "?"。
        }
    }

    std.debug.print("\n", .{});
}
