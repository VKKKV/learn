//
// 看啊，'for' 循环！For 循环允许你为数组的每个元素执行代码：
//
//     for (items) |item| {
//
//         // 对 item 进行处理
//
//     }
//
const std = @import("std");

pub fn main() void {
    const story = [_]u8{ 'h', 'h', 's', 'n', 'h' };

    std.debug.print("A Dramatic Story: ", .{});

    for (story) |scene| {
        if (scene == 'h') std.debug.print(":-)  ", .{});
        if (scene == 's') std.debug.print(":-(  ", .{});
        if (scene == 'n') std.debug.print(":-|  ", .{});
    }

    std.debug.print("The End.\n", .{});
}
// 请注意，'for' 循环也适用于称为“切片” (slices) 的对象，我们稍后会看到它们。
//
// 另请注意，'for' 循环最近变得更加灵活和强大（在这个练习编写两年后）。
// 稍后会详细介绍。
