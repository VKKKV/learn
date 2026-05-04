//
// 另一个常见问题是，一个代码块可能由于错误而在多个地方退出，
// 但在退出前需要执行某些操作（通常是为了清理工作）。
//
// "errdefer" 是一种只有在代码块以错误退出时才会运行的 defer：
//
//     {
//         errdefer cleanup();
//         try canFail();
//     }
//
// 只有当 "try" 语句返回 canFail() 产生的错误时，才会调用 cleanup() 函数。
//
const std = @import("std");

var counter: u32 = 0;

const MyErr = error{ GetFail, IncFail };

pub fn main() void {
    // 如果我们获取数字失败，我们就简单地退出整个程序：
    const a: u32 = makeNumber() catch return;
    const b: u32 = makeNumber() catch return;

    std.debug.print("Numbers: {}, {}\n", .{ a, b });
}

fn makeNumber() MyErr!u32 {
    std.debug.print("Getting number...", .{});

    // 请使 "failed" 消息仅在 makeNumber() 函数以错误退出时打印：
    errdefer std.debug.print("failed!\n", .{});

    var num = try getNumber(); // <-- 这可能会失败！

    num = try increaseNumber(num); // <-- 这也可能会失败！

    std.debug.print("got {}. ", .{num});

    return num;
}

fn getNumber() MyErr!u32 {
    // 我 *可能* 会失败...但我没有！
    return 4;
}

fn increaseNumber(n: u32) MyErr!u32 {
    // 在你第一次运行我之后，我就失败了！
    if (counter > 0) return MyErr.IncFail;

    // 鬼鬼祟祟、奇怪的全局变量操作。
    counter += 1;

    return n + 1;
}
