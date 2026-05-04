//
// Zig 的 'while' 语句创建一个在条件为 true 时运行的循环。
// 这段代码最多运行一次：
//
//     while (condition) {
//         condition = false;
//     }
//
// 记住，条件必须是一个布尔值。我们可以从如下条件运算符中获取布尔值：
//
//     a == b   表示 "a 等于 b"
//     a < b    表示 "a 小于 b"
//     a > b    表示 "a 大于 b"
//     a != b   表示 "a 不等于 b"
//
const std = @import("std");

pub fn main() void {
    var n: u32 = 2;

    // 请使用一个在 "n" 达到 1024 之前一直为 true 的条件：
    while (n < 1024) {
        // 打印当前数字
        std.debug.print("{} ", .{n});

        // 将 n 设置为 n 乘以 2
        n *= 2;
    }

    // 一旦上述代码正确，这里将打印 "n=1024"
    std.debug.print("n={}\n", .{n});
}
