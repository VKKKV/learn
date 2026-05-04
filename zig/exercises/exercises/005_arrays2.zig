//
// Zig 有一些有趣的数组操作符。
//
// 你可以使用 '++' 来连接两个数组：
//
//   const a = [_]u8{ 1,2 };
//   const b = [_]u8{ 3,4 };
//   const c = a ++ b ++ [_]u8{ 5 }; // 等于 1 2 3 4 5
//
// 你可以使用 '**' 来重复一个数组：
//
//   const d = [_]u8{ 1,2,3 } ** 2; // 等于 1 2 3 1 2 3
//
// 注意 '++' 和 '**' 仅在程序 _编译时_ (being compiled) 对数组进行操作。
// 这个特殊的时间在 Zig 术语中被称为 "comptime"，我们稍后会
// 学习更多相关内容。
//
const std = @import("std");

pub fn main() void {
    const le = [_]u8{ 1, 3 };
    const et = [_]u8{ 3, 7 };

    // (Problem 1)
    // 请通过连接上面的两个数组来设置这个数组。
    // 它的结果应该是：1 3 3 7
    const leet = le ++ et;

    // (Problem 2)
    // 请使用重复操作来设置这个数组。
    // 它的结果应该是：1 0 0 1 1 0 0 1 1 0 0 1
    const bit_pattern = [_]u8{ 1,0,0,1 } ** 3;

    // 好了，以上就是所有的问题。让我们看看结果。
    //
    // 我们可以用 leet[0], leet[1],... 来打印这些数组，但
    // 让我们先简单预览一下 Zig 的 'for' 循环：
    //
    //    for (<item array>) |item| { <do something with item> }
    //
    // 别担心，我们会在接下来的课程中
    // 正确地介绍循环。
    //
    std.debug.print("LEET: ", .{});

    for (leet) |n| {
        std.debug.print("{}", .{n});
    }

    std.debug.print(", Bits: ", .{});

    for (bit_pattern) |n| {
        std.debug.print("{}", .{n});
    }

    std.debug.print("\n", .{});
}
