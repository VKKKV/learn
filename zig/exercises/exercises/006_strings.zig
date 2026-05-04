//
// 现在我们已经学习了数组，可以谈谈字符串了。
//
// 我们已经见过 Zig 的字符串字面量："Hello world.\n"
//
// Zig 将字符串存储为字节数组。
//
//     const foo = "Hello";
//
// 几乎* 与以下代码相同：
//
//     const foo = [_]u8{ 'H', 'e', 'l', 'l', 'o' };
//
// (* 我们将在练习 77 中看到 Zig 字符串到底是什么。)
//
// 注意单个字符使用单引号 ('H')，而字符串使用双引号 ("H")。
// 它们不可互换！
//
const std = @import("std");

pub fn main() void {
    const ziggy = "stardust";

    // (Problem 1)
    // 使用数组方括号语法从上面的字符串 "stardust" 中获取字母 'd'。
    const d: u8 = ziggy[4];

    // (Problem 2)
    // 使用数组重复 '**' 运算符生成 "ha ha ha "。
    const laugh = "ha " ** 3;

    // (Problem 3)
    // 使用数组拼接 '++' 运算符生成 "Major Tom"。
    // (你还需要添加一个空格！)
    const major = "Major";
    const tom = "Tom";
    const major_tom = major ++ " " ++ tom;

    // 以上就是所有问题。让我们看看结果：
    std.debug.print("d={u} {s}{s}\n", .{ d, laugh, major_tom });
    // 敏锐的读者会注意到我们在上面格式字符串的 '{}' 占位符中放入了 'u' 和 's'。
    // 这告诉 print() 函数分别将值格式化为 UTF-8 字符和 UTF-8 字符串。
    // 如果我们不这样做，我们会看到 '100'，这是 UTF-8 中 'd' 字符对应的十进制数字。
    // (对于字符串则会报错。)
    //
    // 顺便提一下，'c' (ASCII 编码字符) 可以替代 'u'，
    // 因为 UTF-8 的前 128 个字符与 ASCII 相同！
    //
}
