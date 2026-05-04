//
// Zig 的 'while' 语句可以有一个可选的“继续表达式” (continue expression)，
// 它在每次 while 循环继续时运行（无论是在循环结束时，还是在调用显式的
// 'continue' 时——我们接下来会尝试这些）：
//
//     while (condition) : (continue expression) {
//         ...
//     }
//
// 示例：
//
//     var foo = 2;
//     while (foo < 10) : (foo += 2) {
//         // 处理小于 10 的偶数...
//     }
//
// 看看你是否能使用继续表达式重写上一个练习：
//
const std = @import("std");

pub fn main() void {
    var n: u32 = 2;

    // 请设置继续表达式，以便我们在下面的打印语句中得到预期的结果。
    while (n < 1024) : (n *= 2) {
        // 打印当前数字
        std.debug.print("{} ", .{n});
    }

    // 就像上一个练习一样，我们希望结果是 "n=1024"
    std.debug.print("n={}\n", .{n});
}
