//
// “comptime” 函数参数更常见的用途之一是向函数传递类型：
//
//     fn foo(comptime MyType: type) void { ... }
//
// 事实上，类型仅在编译时可用，因此这里必须使用 'comptime' 关键字。
//
// 请花一点时间戴上为你准备的巫师帽。我们即将使用这项能力来实现一个泛型函数（generic function）。
//
const print = @import("std").debug.print;

pub fn main() void {
    // 在这里，我们通过函数调用在编译时声明了三种不同类型和大小的数组。真酷！
    const s1 = makeSequence(u8, 3); // 创建一个 [3]u8
    const s2 = makeSequence(u32, 5); // 创建一个 [5]u32
    const s3 = makeSequence(i64, 7); // 创建一个 [7]i64

    print("s1={any}, s2={any}, s3={any}\n", .{ s1, s2, s3 });
}

// 这个函数非常疯狂，因为它在运行时执行，并且是最终编译程序的一部分。
// 该函数在编译时具有固定的数据大小和类型。
//
// 然而，它还允许不同的尺寸和类型。这似乎很矛盾。两者怎么可能同时成立呢？
//
// 为了实现这一点，Zig 编译器实际上会为每种大小/类型的组合生成该函数的单独副本！
// 所以在这种情况下，系统会为你生成三个不同的函数，每个函数都包含处理该特定数据大小和类型的机器码。
//
// 请修复此函数，使 'size' 参数：
//
//     1) 保证在编译时已知。
//     2) 设置类型为 T 的数组的大小（即我们正在创建并返回的序列）。
//
fn makeSequence(comptime T: type, comptime size: usize) [size]T {
    var sequence: [size]T = undefined;
    var i: usize = 0;

    while (i < size) : (i += 1) {
        sequence[i] = @as(T, @intCast(i)) + 1;
    }

    return sequence;
}
