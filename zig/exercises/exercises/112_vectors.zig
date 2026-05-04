// 到目前为止，在 Ziglings 中，我们已经看到了如何通过几种方式使用 for 循环
// 在数组上重复计算。
//
// 对于此类任务，for 循环通常很棒，但
// 有时它们无法充分利用 CPU 的功能。
//
// 大多数现代 CPU 都可以执行在寄存器中“同时”进行“多次”计算的指令。
// 这些被称为“单指令多数据” (SIMD) 指令。
// SIMD 指令可以显著提高代码性能。
//
// 为了探究原因，假设我们有一个程序，其中我们对四个 (变化的) f32 浮点数开平方根。
//
// 一个简单的编译器会获取该程序并生成顺序计算每个平方根的机器代码。
// 现代 CPU 上的大多数寄存器都有 64 位，因此我们可以想象每个浮点数都移动
// 到一个 64 位寄存器中，以下操作会发生四次：
//
//            32 bits   32 bits
//          +-------------------+
// register |    0    |    x    |
//          +-------------------+
//
//                    |
//           [SQRT instruction]
//                    V
//
//          +-------------------+
//          |    0    | sqrt(x) |
//          +-------------------+
//
// 注意，寄存器的一半包含空白数据，什么也没发生。真是浪费！
// 如果我们能够利用那个空间呢？这就是 SIMD 的核心思想。
//
// 大多数现代 CPU 包含至少 128 位的专门寄存器用于执行 SIMD 指令。
// 在一台具有 128 位 SIMD 寄存器的机器上，聪明的编译器可能“不会”发出
// 如上所述的四个 sqrt 指令，而是将这些浮点数打包进一个 128 位寄存器，
// 然后执行单个“打包”的 sqrt 指令来“一次性”完成所有平方根计算。
//
// 例如：
//
//
//             32 bits   32 bits   32 bits   32 bits
//           +---------------------------------------+
// register  |   4.0   |   9.0   |  25.0   |  49.0   |
//           +---------------------------------------+
//
//                              |
//                  [SIMD SQRT instruction]
//                              V
//
//           +---------------------------------------+
// register  |   2.0   |   3.0   |   5.0   |   7.0   |
//           +---------------------------------------+
//
// 非常酷，对吧？
//
// 带有 SIMD 指令的代码通常比不带 SIMD 指令的代码性能更高。
// Zig 非常注重性能，因此它内置了对 SIMD 的支持！
// 它有一种直接支持 SIMD 指令的数据结构：
//
//                        +-----------+
//                        |  向量 (Vectors)  |
//                        +-----------+
//
// 在 Zig 中，只要可能，对向量执行的操作都将使用 SIMD 指令并行完成。
//
// 在 Zig 中定义向量非常简单。不需要导入库。
const v1 = @Vector(3, i32){ 1, 10, 100 };
const v2 = @Vector(3, f32){ 2.0, 3.0, 5.0 };

// 向量支持与其底层基本类型相同的内置运算符。
const v3 = v1 + v1; // {   2,  20,  200};
const v4 = v2 * v2; // { 4.0, 9.0, 25.0};

// 适用于基本类型的内建函数 (Intrinsics) 通常也适用于向量。
const v5: @Vector(3, f32) = @floatFromInt(v3); // { 2.0,  20.0,  200.0}
const v6 = v4 - v5; // { 2.0, -11.0, -175.0}
const v7 = @abs(v6); // { 2.0,  11.0,  175.0}

// 我们可以创建常量向量，也可以归约 (reduce) 向量。
const v8: @Vector(4, u8) = @splat(2); // { 2, 2, 2, 2}
const v8_sum = @reduce(.Add, v8); // 8
const v8_min = @reduce(.Min, v8); // 2

// 固定长度的数组可以自动分配给向量 (反之亦然)。
const single_digit_primes = [4]i8{ 2, 3, 5, 7 };
const prime_vector: @Vector(4, i8) = single_digit_primes;

// 现在让我们使用向量来简化和优化一些代码！
//
// Ewa 正在编写一个程序，其中他们经常想要比较两个包含四个 f32 的列表。
// Ewa 期望列表是相似的，并希望确定列表之间最大的成对差异。
//
// Ewa 编写了以下函数来弄清楚这一点。

fn calcMaxPairwiseDiffOld(list1: [4]f32, list2: [4]f32) f32 {
    var max_diff: f32 = 0;
    for (list1, list2) |n1, n2| {
        const abs_diff = @abs(n1 - n2);
        if (abs_diff > max_diff) {
            max_diff = abs_diff;
        }
    }
    return max_diff;
}

// Ewa 听说了 Zig 中的向量，并开始编写该函数的新向量版本，但卡住了！
//
// 帮助 Ewa 完成向量版本！上面的例子应该会有所帮助。

const Vec4 = @Vector(4, f32);
fn calcMaxPairwiseDiffNew(a: Vec4, b: Vec4) f32 {
    const abs_diff_vec = ???;
    const max_diff = @reduce(???, abs_diff_vec);
    return max_diff;
}

// 相当大的简化！我们甚至可以将该函数写成一行，而且它仍然具有可读性。
//
// 由于整个函数现在都用向量操作表示，Zig 编译器将很容易将其编译为
// 利用强大的 SIMD 指令并并行进行大量计算的机器代码。

const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const l1 = [4]f32{ 3.141, 2.718, 0.577, 1.000 };
    const l2 = [4]f32{ 3.154, 2.707, 0.591, 0.993 };
    const mpd_old = calcMaxPairwiseDiffOld(l1, l2);
    const mpd_new = calcMaxPairwiseDiffNew(l1, l2);
    print("Max difference (old fn): {d: >5.3}\n", .{mpd_old});
    print("Max difference (new fn): {d: >5.3}\n", .{mpd_new});
}
