//
// 我们已经看到 'for' 循环可以让我们对数组或切片中的
// 每个项目执行某些操作。
//
// 最近，我们发现它支持范围 (ranges) 来迭代数值序列。
//
// 这是 `for` 循环更通用功能的一部分：迭代一个或多个
// “对象”，其中对象可以是数组、切片或范围。
//
// 事实上，早在练习 016 中，我们就使用了多个对象，当时我们
// 迭代了一个数组以及一个数值索引。它并不总是以这种方式工作，
// 所以练习必须进行一些追溯性修改。
//
//     for (bits, 0..) |bit, i| { ... }
//
// 带有两个列表的 'for' 循环的一般形式为：
//
//     for (list_a, list_b) |a, b| {
//         // 这里我们有来自 list_a 和 list_b 的第一个项目，然后是每个列表的第二个项目，
//         // 然后是第三个项目，依此类推……
//     }
//
// 真正美妙之处在于，我们不需要为“其中任何一个”列表跟踪索引
// 或推进内存指针。这些容易出错的工作都由编译器为我们处理了。
//
// 下面，我们有一个旨在比较两个数组的程序。请让它运行起来！
//
const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const hex_nums = [_]u8{ 0xb, 0x2a, 0x77 };
    const dec_nums = [_]u8{ 11, 42, 119 };

    for (hex_nums, dec_nums) |hn, dn| {
        if (hn != dn) {
            print("Uh oh! Found a mismatch: {d} vs {d}\n", .{ hn, dn });
            return;
        }
    }

    print("Arrays match!\n", .{});
}
//
// 你可能想知道如果两个列表中的一个比另一个长会发生什么？试试看！
//
// 103_for4.zig:35:5: error: non-matching for loop lengths
//     for (hex_nums, dec_nums) |hn, dn| {
//     ^~~
// 103_for4.zig:35:10: note: length 3 here
//     for (hex_nums, dec_nums) |hn, dn| {
//          ^~~~~~~~
// 103_for4.zig:35:20: note: length 4 here
//     for (hex_nums, dec_nums) |hn, dn| {
//                    ^~~~~~~~
// referenced by:
//     callMain [inlined]: /usr/lib/zig/std/start.zig:698:59
//     callMainWithArgs [inlined]: /usr/lib/zig/std/start.zig:638:20
//     posixCallMainAndExit: /usr/lib/zig/std/start.zig:590:38
//     2 reference(s) hidden; use '-freference-trace=5' to see all references
