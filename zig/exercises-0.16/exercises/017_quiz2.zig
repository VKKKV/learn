//
// 又到了测验时间！看看你是否能解决著名的 "Fizz Buzz" 问题！
//
//     "玩家轮流递增计数，将任何能被三整除的数字替换为单词 "fizz"，
//      将任何能被五整除的数字替换为单词 "buzz"。"
//          - 摘自 https://en.wikipedia.org/wiki/Fizz_buzz
//
// 让我们从 1 数到 16。程序已经为你起好了头，但还有一些问题。:-(
//
const std = @import("std");

pub fn main() void {
    var i: u8 = 1;
    const stop_at: u8 = 16;

    // 这是哪种循环？'for' 还是 'while'？
    while (i <= stop_at) : (i += 1) {
        if (i % 3 == 0) std.debug.print("Fizz", .{});
        if (i % 5 == 0) std.debug.print("Buzz", .{});
        if (!(i % 3 == 0) and !(i % 5 == 0)) {
            std.debug.print("{}", .{i});
        }
        std.debug.print(", ", .{});
    }
    std.debug.print("\n", .{});
}
