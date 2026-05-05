//
// 还有一个“内联 while”（inline while）。就像 'inline for' 一样，它在编译时循环，
// 允许你做各种运行时无法实现的有趣事情。看看你是否能弄清楚这个相当疯狂的例子打印了什么：
//
//     const foo = [3]*const [5]u8{ "~{s}~", "<{s}>", "d{s}b" };
//     comptime var i = 0;
//
//     inline while ( i < foo.len ) : (i += 1) {
//         print(foo[i] ++ "\n", .{foo[i]});
//     }
//
// 你还没摘下那顶巫师帽，对吧？
//
const print = @import("std").debug.print;

pub fn main() void {
    // 这是一个包含一系列算术运算和个位十进制值的字符串。让我们把每个运算符和数字对称为一个“指令”（instruction）。
    const instructions = "+3 *5 -2 *2";

    // 这是一个 u32 变量，用于在运行时跟踪程序中的当前值。它从 0 开始，
    // 我们将通过执行上述指令序列得到最终值。
    var value: u32 = 0;

    // 这个 "index" 变量将仅在我们的循环中在编译时使用。
    comptime var i = 0;

    // 在这里，我们希望在编译时循环遍历字符串中的每个“指令”。
    //
    // 请修复此代码，使其每个“指令”循环一次：
    inline while (i < instructions.len) : (i+=3) {

        // 这将从“指令”中获取数字。你能弄清楚为什么我们要从中减去 '0' 吗？
        const digit = instructions[i + 1] - '0';

        // 这个 'switch' 语句包含运行时完成的实际工作。起初，这似乎并不令人兴奋...
        switch (instructions[i]) {
            '+' => value += digit,
            '-' => value -= digit,
            '*' => value *= digit,
            else => unreachable,
        }
        // ...但它比看起来要有趣得多。'inline while' 在运行时不再存在，任何未被运行时代码直接触及的其他东西也不存在。
        // 例如，'instructions' 字符串不会出现在编译后的程序中的任何地方，因为它没有被程序使用！
        //
        // 所以从真正意义上讲，这个循环实际上在编译时将字符串中包含的指令转换为了运行时代码。
        // 看来我们现在是编译器编写者了。看到了吗？巫师帽终究是名副其实的。
    }

    print("{}\n", .{value});
}
