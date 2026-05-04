//
// 测验时间！看看你是否能修复整个程序。
//
// 你需要对这个稍作思考。
//
// 让编译器告诉你哪里错了。
//
// 从顶部开始。
//
const std = @import("std");

pub fn main() void {
    // 这是什么胡言乱语？:-)
    const letters = "YZhifg";

    // 注意：usize 是一个无符号整数类型，用于...大小 (sizes)。
    // usize 的确切大小取决于目标 CPU 架构。
    // 我们这里本可以使用 u8，但 usize 是用于数组索引的惯用类型。
    //
    // 这行确实有一个问题，但不是 'usize'。
    var x: usize = 1;

    // 注意：当你想要声明内存（在本例中是一个数组）而不放入任何内容时，
    // 你可以将其设置为 'undefined'。这行没有问题。
    var lang: [3]u8 = undefined;

    // 以下几行尝试通过使用变量 'x' 索引数组 'letters'，
    // 将 'Z'、'i' 和 'g' 放入我们刚刚创建的 'lang' 数组中。
    // 如你所见，x 最初等于 1。
    lang[0] = letters[x];

    x = 3;
    lang[1] = letters[x];

    x = letters.len - 1;
    lang[2] = letters[x];

    // 我们当然想“用 Zig 编程！” (Program in Zig!)：
    std.debug.print("Program in {s}!\n", .{lang});
}
