// ----------------------------------------------------------------------------
// 测验时间：翻转、设置和清除位
// ----------------------------------------------------------------------------
//
// Zig 另一个令人兴奋的地方是它对嵌入式编程的适用性。
// 你的 Zig 代码不必留在笔记本电脑上；你还可以将代码部署到微控制器上！
// 这意味着你可以编写 Zig 来驱动你的下一个机器人或温室气候控制系统！
// 准备好进入令人兴奋的嵌入式编程世界了吗？让我们开始吧！
//
// ----------------------------------------------------------------------------
// 背景知识
// ----------------------------------------------------------------------------
//
// 微控制器编程中的一项常见活动是设置和清除输入输出引脚上的位。
// 这让你可以控制 LED、传感器、电机等！在之前的练习
// (097_bit_manipulation.zig) 中，你学习了如何使用 ^ (XOR) 运算符交换
// 两个字节。本测验将测试你在 Zig 中的位操作知识，同时让你体验一下
// 在真实微控制器中控制寄存器是什么感觉。最后包含了一些辅助函数，
// 演示了我们如何使代码更具可读性。
//
// 下面是著名的 ATmega328 AVR 微控制器的引脚图，它被用作
// Arduino UNO 等流行微控制器平台上的主芯片。
//
//  ============ ATMEGA328 微控制器引脚图 ============
//                                _____ _____
//                               |     U     |
//                 (RESET) PC6 --|  1     28 |-- PC5
//                         PD0 --|  2     27 |-- PC4
//                         PD1 --|  3     26 |-- PC3
//                         PD2 --|  4     25 |-- PC2
//                         PD3 --|  5     24 |-- PC1
//                         PD4 --|  6     23 |-- PC0
//                         VCC --|  7     22 |-- GND
//                         GND --|  8     21 |-- AREF
//                     |-- PB6 --|  9     20 |-- AVCC
//                     |-- PB7 --| 10     19 |-- PB5 --|
//                     |   PD5 --| 11     18 |-- PB4 --|
//                     |   PD6 --| 12     17 |-- PB3 --|
//                     |   PD7 --| 13     16 |-- PB2 --|
//                     |-- PB0 --| 14     15 |-- PB1 --|
//                     |         |___________|         |
//                     \_______________________________/
//                                    |
//                                  PORTB
//
// 从该图中汲取灵感，我们将使用 PORTB 的引脚作为本位操作测验的心智模型。
// 应该注意的是，在以下问题中，我们使用的是普通变量（其中一个我们命名为 PORTB），
// 来模拟修改真实硬件寄存器的位。但在实际的微控制器代码中，
// PORTB 的定义可能如下所示：
//          pub const PORTB = @as(*volatile u8, @ptrFromInt(0x25));
//
// 这让编译器知道不要对 PORTB 进行任何优化，以便 IO 引脚正确映射到我们的代码。
//
// 注意：为了简单起见，以下问题使用 u4 类型，因此将输出应用于 PORTB
// 只会影响下方的四个引脚 PB0..PB3。当然，没有什么能阻止你将 u4 换成 u8，
// 这样你就可以控制 PORTB 的所有 8 个 IO 引脚。

const std = @import("std");
const print = std.debug.print;
const testing = std.testing;

pub fn main() !void {
    var PORTB: u4 = 0b0000; // 为了简单起见，只有 4 位宽

    // ------------------------------------------------------------------------
    // 测验
    // ------------------------------------------------------------------------

    // 看看你是否能解决以下问题。最后两个问题有点棘手。尝试自己解决它们。
    // 如果你需要帮助，请滚动到 main 的底部查看关于在 Zig 中翻转、设置和清除位
    // 的深入解释。

    print("Toggle pins with XOR on PORTB\n", .{});
    print("-----------------------------\n", .{});
    PORTB = 0b1100;
    print("  {b:0>4} // (PORTB 的初始状态)\n", .{PORTB});
    print("^ {b:0>4} // (位掩码)\n", .{0b0101});
    PORTB ^= (1 << 1) | (1 << 0); // 这里出了什么问题？
    checkAnswer(0b1001, PORTB);

    newline();

    PORTB = 0b1100;
    print("  {b:0>4} // (PORTB 的初始状态)\n", .{PORTB});
    print("^ {b:0>4} // (位掩码)\n", .{0b0011});
    PORTB ^= (1 << 1) & (1 << 0); // 这里出了什么问题？
    checkAnswer(0b1111, PORTB);

    newline();

    print("Set pins with OR on PORTB\n", .{});
    print("-------------------------\n", .{});

    PORTB = 0b1001; // 重置 PORTB
    print("  {b:0>4} // (PORTB 的初始状态)\n", .{PORTB});
    print("| {b:0>4} // (位掩码)\n", .{0b0100});
    PORTB = PORTB ??? (1 << 2); // 这里缺少了什么？
    checkAnswer(0b1101, PORTB);

    newline();

    PORTB = 0b1001; // 重置 PORTB
    print("  {b:0>4} // (重置状态)\n", .{PORTB});
    print("| {b:0>4} // (位掩码)\n", .{0b0100});
    PORTB ??? (1 << 2); // 这里缺少了什么？
    checkAnswer(0b1101, PORTB);

    newline();

    print("Clear pins with AND and NOT on PORTB\n", .{});
    print("------------------------------------\n", .{});

    PORTB = 0b1110; // 重置 PORTB
    print("  {b:0>4} // (PORTB 的初始状态)\n", .{PORTB});
    print("& {b:0>4} // (位掩码)\n", .{0b1011});
    PORTB = PORTB & ???@as(u4, 1 << 2); // 这里缺少哪个字符？
    checkAnswer(0b1010, PORTB);

    newline();

    PORTB = 0b0111; // 重置 PORTB
    print("  {b:0>4} // (重置状态)\n", .{PORTB});
    print("& {b:0>4} // (位掩码)\n", .{0b1110});
    PORTB &= ~(1 << 0); // 这里缺少了什么？
    checkAnswer(0b0110, PORTB);

    newline();
    newline();
}

// ************************************************************************
//                    深入解释见下文
// ************************************************************************
//
//
//
//
//
//
//
//
//
//
//
// ------------------------------------------------------------------------
// 使用 XOR 翻转位：
// ------------------------------------------------------------------------
// XOR 代表“异或”。我们可以像这样使用 ^ (XOR) 位运算符来翻转位：
//
//
// 为了输出 1，XOR 操作的逻辑要求两个输入位的值不同。因此，0 ^ 1 和 1 ^ 0
// 都会产生 1，但 0 ^ 0 和 1 ^ 1 会输出 0。XOR 在两个输入均为 1 时输出 0
// 的独特行为使其有别于 OR 运算符；它还赋予了我们通过在位掩码中放入 1 来
// 翻转位的能力。
//
// - 我们位掩码操作数中的 1 可以被视为导致另一个操作数中的相应位翻转为相反的值。
// - 0 不引起任何变化。
//
//                            位掩码中的 0 保留了输出中的这些值。
// -XOR op- ---expanded---    
//            _______________/
//           /       /
//   1100   1   1   0   0
// ^ 0101   0   1   0   1 (位掩码)
// ------   -   -   -   -
// = 1001   1   0   0   1 <- 此位已被清除。
//              \_______\
//                       \
//                         我们可以认为这些位由于位掩码中那些列中存在 1 而发生了翻转。
//
// 现在让我们来看看使用 | 运算符设置位。
//
//
//
//
//
// ------------------------------------------------------------------------
// 使用 OR 设置位：
// ------------------------------------------------------------------------
// 我们可以像这样使用 | (OR) 运算符在 PORTB 上设置位：
//
// var PORTB: u4 = 0b1001;
// PORTB = PORTB | 0b0010;
// print("PORTB: {b:0>4}\n", .{PORTB}); // 输出：1011
//
// -OR op-  ---expanded---
//                    _ 仅设置此位。
//                   /
//   1001   1   0   0   1
// | 0010   0   0   1   0 (位掩码)
// ------   -   -   -   -
// = 1011   1   0   1   1
//           \___\_______\
//                        \
//                          这些位保持不变，因为与 0 进行 OR 运算不会引起任何变化。
//
// ------------------------------------------------------------------------
// 要创建如上所述的 0b0010 位掩码：
//
// 1. 首先，使用如下所示的按位 << (左移) 运算符将值 1 向左移动一位：
//           1 << 0 -> 0001
//           1 << 1 -> 0010  <-- 将 1 向左移动一位
//           1 << 2 -> 0100
//           1 << 3 -> 1000
//
// 这允许我们将上述代码重写为：
//
// var PORTB: u4 = 0b1001;
// PORTB = PORTB | (1 << 1);
// print("PORTB: {b:0>4}\n", .{PORTB}); // 输出：1011
//
// 最后，与 C 语言一样，Zig 允许我们使用 |= 运算符，因此我们可以用
// 更加紧凑和惯用的形式再次重写我们的代码：PORTB |= (1 << 1)

// 现在我们已经介绍了如何翻转和设置位。那清除位呢？嗯，这就是 Zig 给我们
// 出了个难题的地方。别担心，我们会一步步来。
//
//
//
//
//
// ------------------------------------------------------------------------
// 使用 AND 和 NOT 清除位：
// ------------------------------------------------------------------------
// 我们可以像这样使用 & (AND) 位运算符来清除位：

// PORTB = 0b1110; // 重置 PORTB
// PORTB = PORTB & 0b1011;
// print("PORTB: {b:0>4}\n", .{PORTB}); // 输出 -> 1010
//
// - 当与位 AND 结合使用时，0 会清除位。
// - 1 什么都不做，从而保留原始位。
//
// -AND op- ---expanded---
//                __________ 仅清除此位。
//               /
//   1110   1   1   1   0
// & 1011   1   0   1   1 (位掩码)
// ------   -   -   -   -
// = 1010   1   0   1   0 <- 此位已被清除。
//           \_______\
//                    \
//                      这些位保持不变，因为与 1 进行 AND 运算会保留原始位值（无论是 0 还是 1）。
//
// ------------------------------------------------------------------------
// 我们可以使用 ~ (NOT) 运算符轻松创建一个像 1011 这样的位掩码：
//
//  1. 首先，使用如下所示的按位 << (左移) 运算符将值 1 向左移动两位：
//          1 << 0 -> 0001
//          1 << 1 -> 0010
//          1 << 2 -> 0100 <- 1 已经向左移动了两位
//          1 << 3 -> 1000
//
//  2. 创建位掩码的第二步是反转位
//          ~0100 -> 1011
//     在 C 语言中，我们会将其写为：
//          ~(1 << 2) -> 1011
//
//     但如果我们尝试在 Zig 中编译 ~(1 << 2)，我们会得到一个错误：
//          unable to perform binary not operation on type 'comptime_int'
//
//     在 Zig 反转我们的位之前，它需要知道要求它反转的位数。
//
//     我们使用 @as (强制转换) 内建函数来做到这一点，如下所示：
//          @as(u4, 1 << 2) -> 0100
//
//     最后，我们通过在表达式之前放置 NOT ~ 运算符来反转我们的新掩码：
//          ~@as(u4, 1 << 2) -> 1011
//
//     如果你对不能像在 C 等语言中那样在不强制转换为特定大小整数的情况下简单地
//     反转位感到反感，那你并不孤单。然而，这实际上是 Zig 真正有用的另一个例子，
//     因为它可以保护你免受难以调试的整数溢出 bug 的影响，这些 bug 可能会让你抓狂。
//     为了保持理智，Zig 要求你只需告诉它你正在反转的数字的大小。
//     用 Andrew Kelley 的话来说，“如果你想反转一个整数的位，Zig 必须知道它有多少位。”
//
//     有关 Zig 团队为何在 ~ 运算符上采取这种做法的更多见解，请查看 Andrew
//     在以下 GitHub issue 上的评论：
//     https://github.com/ziglang/zig/issues/1382#issuecomment-414459529
//
// 呼，经过这一切，我们最终得到的是：
//          PORTB = PORTB & ~@as(u4, 1 << 2);
//
// 我们可以使用 &= 组合的 AND 和赋值运算符来缩短它，它在 PORTB 上应用 AND
// 运算符然后重新赋值给 PORTB。形式如下：
//          PORTB &= ~@as(u4, 1 << 2);
//

// ------------------------------------------------------------------------
// 结论
// ------------------------------------------------------------------------
//
// 虽然本测验中的例子仅使用了 4 位宽的变量，但处理 8 位也没有什么不同。
// 这里有一个例子，我们从第二位开始每隔一位设置一位：

// var PORTD: u8 = 0b0000_0000;
// print("PORTD: {b:0>8}\n", .{PORTD});
// PORTD |= (1 << 1);
// PORTD = setBit(u8, PORTD, 3);
// PORTD |= (1 << 5) | (1 << 7);
// print("PORTD: {b:0>8} // 设置每隔一位\n", .{PORTD});
// PORTD = ~PORTD;
// print("PORTD: {b:0>8} // 使用 NOT (~) 翻转位\n", .{PORTD});
// newline();
//
// // 这里我们从第二位开始每隔一位清除一位。
//
// PORTD = 0b1111_1111;
// print("PORTD: {b:0>8}\n", .{PORTD});
// PORTD &= ~@as(u8, 1 << 1);
// PORTD = clearBit(u8, PORTD, 3);
// PORTD &= ~@as(u8, (1 << 5) | (1 << 7));
// print("PORTD: {b:0>8} // 清除每隔一位\n", .{PORTD});
// PORTD = ~PORTD;
// print("PORTD: {b:0>8} // 使用 NOT (~) 翻转位\n", .{PORTD});
// newline();

// ----------------------------------------------------------------------------
// 这里有一些用于操作位的辅助函数
// ----------------------------------------------------------------------------

// 用于设置、清除和翻转单个位的函数
fn setBit(comptime T: type, byte: T, comptime bit_pos: T) !T {
    return byte | (1 << bit_pos);
}

test "setBit" {
    try testing.expectEqual(setBit(u8, 0b0000_0000, 3), 0b0000_1000);
}

fn clearBit(comptime T: type, byte: T, comptime bit_pos: T) T {
    return byte & ~@as(T, (1 << bit_pos));
}

test "clearBit" {
    try testing.expectEqual(clearBit(u8, 0b1111_1111, 0), 0b1111_1110);
}

fn toggleBit(comptime T: type, byte: T, comptime bit_pos: T) T {
    return byte ^ (1 << bit_pos);
}

test "toggleBit" {
    var byte = toggleBit(u8, 0b0000_0000, 0);
    try testing.expectEqual(byte, 0b0000_0001);
    byte = toggleBit(u8, byte, 0);
    try testing.expectEqual(byte, 0b0000_0000);
}

// ----------------------------------------------------------------------------
// 一些用于使用元组一次性设置、清除和翻转多个位的附加函数，嘿，为什么不呢？
// ----------------------------------------------------------------------------
//

fn createBitmask(comptime T: type, comptime bits: anytype) !T {
    comptime var bitmask: T = 0;
    inline for (bits) |bit| {
        if (bit >= @bitSizeOf(T)) return error.BitPosTooLarge;
        if (bit < 0) return error.BitPosTooSmall;

        bitmask |= (1 << bit);
    }
    return bitmask;
}

test "从元组创建位掩码" {
    try testing.expectEqual(createBitmask(u8, .{0}), 0b0000_0001);
    try testing.expectEqual(createBitmask(u8, .{1}), 0b0000_0010);
    try testing.expectEqual(createBitmask(u8, .{2}), 0b0000_0100);
    try testing.expectEqual(createBitmask(u8, .{3}), 0b0000_1000);
    //
    try testing.expectEqual(createBitmask(u8, .{ 0, 4 }), 0b0001_0001);
    try testing.expectEqual(createBitmask(u8, .{ 1, 5 }), 0b0010_0010);
    try testing.expectEqual(createBitmask(u8, .{ 2, 6 }), 0b0100_0100);
    try testing.expectEqual(createBitmask(u8, .{ 3, 7 }), 0b1000_1000);

    try testing.expectError(error.BitPosTooLarge, createBitmask(u4, .{4}));
}

fn setBits(byte: u8, bits: anytype) !u8 {
    const bitmask = try createBitmask(u8, bits);
    return byte | bitmask;
}

test "setBits" {
    try testing.expectEqual(setBits(0b0000_0000, .{0}), 0b0000_0001);
    try testing.expectEqual(setBits(0b0000_0000, .{7}), 0b1000_0000);

    try testing.expectEqual(setBits(0b0000_0000, .{ 0, 1, 2, 3, 4, 5, 6, 7 }), 0b1111_1111);
    try testing.expectEqual(setBits(0b1111_1111, .{ 0, 1, 2, 3, 4, 5, 6, 7 }), 0b1111_1111);

    try testing.expectEqual(setBits(0b0000_0000, .{ 2, 3, 4, 5 }), 0b0011_1100);

    try testing.expectError(error.BitPosTooLarge, setBits(0b1111_1111, .{8}));
    try testing.expectError(error.BitPosTooSmall, setBits(0b1111_1111, .{-1}));
}

fn clearBits(comptime byte: u8, comptime bits: anytype) !u8 {
    const bitmask: u8 = try createBitmask(u8, bits);
    return byte & ~@as(u8, bitmask);
}

test "clearBits" {
    try testing.expectEqual(clearBits(0b1111_1111, .{0}), 0b1111_1110);
    try testing.expectEqual(clearBits(0b1111_1111, .{7}), 0b0111_1111);

    try testing.expectEqual(clearBits(0b1111_1111, .{ 0, 1, 2, 3, 4, 5, 6, 7 }), 0b000_0000);
    try testing.expectEqual(clearBits(0b0000_0000, .{ 0, 1, 2, 3, 4, 5, 6, 7 }), 0b000_0000);

    try testing.expectEqual(clearBits(0b1111_1111, .{ 0, 1, 6, 7 }), 0b0011_1100);

    try testing.expectError(error.BitPosTooLarge, clearBits(0b1111_1111, .{8}));
    try testing.expectError(error.BitPosTooSmall, clearBits(0b1111_1111, .{-1}));
}

fn toggleBits(comptime byte: u8, comptime bits: anytype) !u8 {
    const bitmask = try createBitmask(u8, bits);
    return byte ^ bitmask;
}

test "toggleBits" {
    try testing.expectEqual(toggleBits(0b0000_0000, .{0}), 0b0000_0001);
    try testing.expectEqual(toggleBits(0b0000_0000, .{7}), 0b1000_0000);

    try testing.expectEqual(toggleBits(0b1111_1111, .{ 0, 1, 2, 3, 4, 5, 6, 7 }), 0b000_0000);
    try testing.expectEqual(toggleBits(0b0000_0000, .{ 0, 1, 2, 3, 4, 5, 6, 7 }), 0b1111_1111);

    try testing.expectEqual(toggleBits(0b0000_1111, .{ 0, 1, 2, 3, 4, 5, 6, 7 }), 0b1111_0000);
    try testing.expectEqual(toggleBits(0b0000_1111, .{ 0, 1, 2, 3 }), 0b0000_0000);

    try testing.expectEqual(toggleBits(0b0000_0000, .{ 0, 2, 4, 6 }), 0b0101_0101);

    try testing.expectError(error.BitPosTooLarge, toggleBits(0b1111_1111, .{8}));
    try testing.expectError(error.BitPosTooSmall, toggleBits(0b1111_1111, .{-1}));
}

// ----------------------------------------------------------------------------
// 实用函数
// ----------------------------------------------------------------------------

fn newline() void {
    print("\n", .{});
}

fn checkAnswer(expected: u4, answer: u4) void {
    if (expected != answer) {
        print("*************************************************************\n", .{});
        print("= {b:0>4} <- 错误！预期的输出是 {b:0>4}\n", .{ answer, expected });
        print("*************************************************************\n", .{});
    } else {
        print("= {b:0>4}", .{answer});
    }
    newline();
}
