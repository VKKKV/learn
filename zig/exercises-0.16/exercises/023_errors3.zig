//
// 处理错误联合 (error unions) 的一种方法是 "catch" 任何错误并将其替换为默认值。
//
//     foo = canFail() catch 6;
//
// 如果 canFail() 失败，foo 将等于 6。
//
const std = @import("std");

const MyNumberError = error{TooSmall};

pub fn main() void {
    const a: u32 = addTwenty(44) catch 22;
    const b: u32 = addTwenty(4) catch 22;

    std.debug.print("a={}, b={}\n", .{ a, b });
}

// 请提供此函数的返回类型。
// 提示：它将是一个错误联合 (error union)。
fn addTwenty(n: u32) MyNumberError!u32 {
    if (n < 5) {
        return MyNumberError.TooSmall;
    } else {
        return n + 20;
    }
}
