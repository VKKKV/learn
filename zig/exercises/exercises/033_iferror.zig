//
// 让我们回顾一下第一个错误练习。这一次，我们将研究 "if" 语句的一种错误处理变体。
//
//     if (foo) |value| {
//
//         // foo 不是错误；value 是 foo 的非错误值
//
//     } else |err| {
//
//         // foo 是一个错误；err 是 foo 的错误值
//
//     }
//
// 我们将更进一步，使用 switch 语句来处理错误类型。
//
//     if (foo) |value| {
//         ...
//     } else |err| switch (err) {
//         ...
//     }
//
const MyNumberError = error{
    TooBig,
    TooSmall,
};

const std = @import("std");

pub fn main() void {
    const nums = [_]u8{ 2, 3, 4, 5, 6 };

    for (nums) |num| {
        std.debug.print("{}", .{num});

        const n = numberMaybeFail(num);
        if (n) |value| {
            std.debug.print("={}. ", .{value});
        } else |err| switch (err) {
            MyNumberError.TooBig => std.debug.print(">4. ", .{}),
            MyNumberError.TooSmall => std.debug.print("<4. ", .{}),
            // 请在此处为 TooSmall 添加匹配项，并让它打印："<4. "
        }
    }

    std.debug.print("\n", .{});
}

// 这一次我们将让 numberMaybeFail() 返回一个错误联合（error union），而不是直接返回错误。
fn numberMaybeFail(n: u8) MyNumberError!u8 {
    if (n > 4) return MyNumberError.TooBig;
    if (n < 4) return MyNumberError.TooSmall;
    return n;
}
