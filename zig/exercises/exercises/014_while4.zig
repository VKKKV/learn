//
// 你可以使用 "break" 语句强制循环立即退出：
//
//     while (condition) : (continue expression) {
//
//         if (other condition) break;
//
//     }
//
// 当 while 循环因为 break 而停止时，继续表达式 (Continue expressions) *不会* 执行！
//
const std = @import("std");

pub fn main() void {
    var n: u32 = 1;

    // 噢天哪！这个 while 循环会永远运行下去吗？！
    // 请修复这个问题，使下面的打印语句给出预期的输出。
    while (true) : (n += 1) {
        if (n == 4) break;
    }

    // 结果：我们需要 n=4
    std.debug.print("n={}\n", .{n});
}
