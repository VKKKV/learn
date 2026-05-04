//
// 信不信由你，程序有时也会出错。
//
// 在 Zig 中，错误是一个值。错误被命名，以便我们可以识别可能出错的地方。
// 错误在“错误集” (error sets) 中创建，错误集只是命名错误的集合。
//
// 我们已经开始编写一个错误集了，但缺少 "TooSmall" 这个条件。请在需要的地方添加它！
const MyNumberError = error{
    TooBig,
    TooSmall,
    TooFour,
};

const std = @import("std");

pub fn main() void {
    const nums = [_]u8{ 2, 3, 4, 5, 6 };

    for (nums) |n| {
        std.debug.print("{}", .{n});

        const number_error = numberFail(n);

        if (number_error == MyNumberError.TooBig) {
            std.debug.print(">4. ", .{});
        }
        if (number_error == MyNumberError.TooSmall) {
            std.debug.print("<4. ", .{});
        }
        if (number_error == MyNumberError.TooFour) {
            std.debug.print("=4. ", .{});
        }
    }

    std.debug.print("\n", .{});
}

// 注意这个函数如何返回 MyNumberError 错误集中的任何成员。
fn numberFail(n: u8) MyNumberError {
    if (n > 4) return MyNumberError.TooBig;
    if (n < 4) return MyNumberError.TooSmall; // <---- 这个是免费赠送的！
    return MyNumberError.TooFour;
}
