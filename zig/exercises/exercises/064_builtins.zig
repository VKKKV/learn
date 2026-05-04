//
// Zig 编译器提供了“内置”（builtin）函数。你已经习惯在每个 Ziglings 练习的顶部看到 @import() 了。
//
// 我们还在 "016_for2.zig"、"058_quiz7.zig" 中见过 @intCast()；在 "036_enums2.zig" 中见过 @intFromEnum()。
//
// 内置函数非常特殊，因为它们是 Zig 语言本身固有的（而不是由标准库提供的）。
// 它们之所以特殊，还因为它们可以提供只有在编译器帮助下才可能实现的功能，例如类型自省
// （type introspection，在程序内部检查类型属性的能力）。
//
// Zig 包含 100 多个内置函数。我们肯定不会涵盖所有这些函数，但我们可以看看其中一些有趣的函数。
//
// 在开始之前，请知晓许多内置函数的参数都被标记为 "comptime"。当我们说这些参数需要“在编译时已知”时，
// 其含义可能相当明确。但请放心，我们很快就会对 "comptime" 主题进行深入探讨。
//
const print = @import("std").debug.print;

pub fn main() void {
    // 按字母顺序排列，第二个内置函数是：
    //   @addWithOverflow(a: anytype, b: anytype) struct { @TypeOf(a, b), u1 }
    //     * 'a' 和 'b' 是 anytype 类型的数字。
    //     * 返回值是一个包含结果和可能溢出位的元组。
    //
    // 让我们用极小的 4 位整数大小来尝试，以便更清楚地说明：
    const a: u4 = 0b1101;
    const b: u4 = 0b0101;
    const my_result = @addWithOverflow(a, b);

    // 看看我们精美的格式化！b:0>4 的意思是：“以二进制数形式打印，右对齐并用零填充到四位。”
    // 下面的 print() 将产生："1101 + 0101 = 0010 (true)"。
    print("{b:0>4} + {b:0>4} = {b:0>4} ({s})", .{ a, b, my_result[0], if (my_result[1] == 1) "true" else "false" });

    // 让我们理解一下这个答案。'b' 的十进制值是 5。
    // 让我们把 5 加到 'a' 上，但一步一步来，看看它在哪里溢出：
    //
    //   a  |  b   | 结果 | 是否溢出？
    // ----------------------------------
    // 1101 + 0001 =  1110  | false
    // 1110 + 0001 =  1111  | false
    // 1111 + 0001 =  0000  | true  （真正的答案是 10000）
    // 0000 + 0001 =  0001  | false
    // 0001 + 0001 =  0010  | false
    //
    // 在最后两行中，'a' 的值由于第 3 行发生了溢出而被破坏，但第 4 行和第 5 行的操作本身并没有溢出。
    // 以下两者之间存在区别：
    //  - 某个值在某一点溢出，现在已被破坏
    //  - 单个操作发生溢出，并可能导致后续错误
    // 在实践中，我们通常先注意到溢出的值，然后必须反向追踪到导致溢出的操作。
    //
    // 如果在将 5 加到 a 的过程中完全没有溢出，'my_result' 会持有什值？将答案写入 'expected_result'。
    const expected_result: u8 = ???;
    print(". Without overflow: {b:0>8}. ", .{expected_result});

    print("Furthermore, ", .{});

    // 这里有一个有趣的：
    //
    //   @bitReverse(integer: anytype) T
    //     * 'integer' 是要反转的值。
    //     * 返回值将是相同的类型，但其值的位将被反转！
    //
    // 现在轮到你了。看看你是否能修复这个尝试使用此内置函数来反转 u8 整数位的代码。
    const input: u8 = 0b11110000;
    const tupni: u8 = @bitReverse(input, tupni);
    print("{b:0>8} backwards is {b:0>8}.\n", .{ input, tupni });
}
