//
// 让我们看看是否能利用目前所学的一些知识。
// 我们将创建两个函数：一个包含 "for" 循环，另一个包含 "while" 循环。
//
// 下面这两个都被简单地标记为 "loop"。
//
const std = @import("std");

pub fn main() void {
    const my_numbers = [4]u16{ 5, 6, 7, 8 };

    printPowersOfTwo(my_numbers);
    std.debug.print("\n", .{});
}

// 你不会每天都见到这种用法：一个接受恰好包含四个 u16 数字的数组的函数。
// 这通常不是向函数传递数组的方式。我们稍后会学习切片 (slices) 和指针 (pointers)。
// 目前，我们先使用已知的知识。
//
// 这个函数只打印，不返回任何内容。
//
fn printPowersOfTwo(numbers: [4]u16) void {
    for (numbers) |n| {
        std.debug.print("{} ", .{twoToThe(n)});
    }
}

// 这个函数与上一个练习中的 twoToThe() 非常相似。但不要被骗了！
// 这个是在没有标准库帮助的情况下进行计算的！
//
fn twoToThe(number: u16) u16 {
    var n: u16 = 0;
    var total: u16 = 1;

    while (n < number) : (n += 1) {
        total *= 2;
    }

    return total;
}
