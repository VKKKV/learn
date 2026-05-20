//
// 通常，当尚未存在等效的 Zig 函数时，会使用 C 函数。
// 好吧，这种情况正变得越来越少。 ;-)
//
// 正如在上一练习中所见，由于集成 C 函数非常简单，
// 我们可以很自然地在自己的程序中使用极其多样的 C 函数。
// 例如：
//
// 假设我们有一个给定的角度 765.2 度。如果我们想要
// 对其进行归一化，这意味着我们必须减去 X * 360 度
// 以获得正确的角度。
// 我们该怎么做？一个好方法是使用取模 (modulo) 函数。
// 但如果我们写成 "765.2 % 360"，它仅适用于编译时已知的
// 浮点值。
// 在 Zig 中，我们会改用 @mod(a, b)。
//
// 让我们假设我们不能在 Zig 中做到这一点，而只能使用
// 来自标准库的 C 函数。在 "math" 库中，
// 有一个名为 "fmod" 的函数；"f" 代表浮点 (floating)，
// 这意味着我们可以对实数进行取模运算。通过这个
// 函数，应该可以归一化我们的角度。
// 让我们开始吧。

const std = @import("std");

const c = @cImport({
    // 这里需要什么？
    @cInclude("math.h");
});

pub fn main() !void {
    const angle = 765.2;
    const circle = 360;

    // 这里我们调用 C 函数 'fmod' 来获取归一化后的角度。
    const result = c.fmod(angle, circle);

    // 我们使用格式化程序来达到所需的精度并截断小数位
    std.debug.print("The normalized angle of {d: >3.1} degrees is {d: >3.1} degrees.\n", .{ angle, result });
}
