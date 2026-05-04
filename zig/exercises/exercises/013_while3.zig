//
// 前两个练习在功能上是完全相同的。当与 'continue' 语句结合使用时，
// 继续表达式 (Continue expressions) 才能真正发挥其效用！
//
// 示例：
//
//     while (condition) : (continue expression) {
//
//         if (other condition) continue;
//
//     }
//
// 每当循环重新开始时，“继续表达式” (continue expression) 都会执行，
// 即使 `continue` 语句跳过了循环体的其余部分也是如此。
//
const std = @import("std");

pub fn main() void {
    var n: u32 = 1;

    // 我想打印 1 到 20 之间所有不能被 3 或 5 整除的数字。
    while (n <= 20) : (n += 1) {
        // '%' 符号是“取模” (modulo) 运算符，它返回除法后的余数。
        if (n % 3 == 0) continue;
        if (n % 5 == 0) continue;
        std.debug.print("{} ", .{n});
    }

    std.debug.print("\n", .{});
}
