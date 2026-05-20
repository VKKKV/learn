//
// For 循环还允许你使用迭代的“索引” (index)，这是一个随着每次迭代递增的数字。
// 要访问迭代索引，请指定第二个条件以及第二个捕获值。
//
//     for (items, 0..) |item, index| {
//
//         // 对 item 和 index 进行处理
//
//     }
//
// 你可以将 "item" and "index" 命名为任何你喜欢的名字。"i" 是 "index" 常用的缩写。
// item 的名称通常是你要循环的项目 (items) 的单数形式。
//
const std = @import("std");

pub fn main() void {
    // 让我们以“小端” (little-endian) 顺序（最低有效字节或位在前）存储二进制数 1101 的位：
    const bits = [_]u8{ 1, 0, 1, 1 };
    var value: u32 = 0;

    // 现在，我们将二进制位转换为数值，方法是将每一位的权值（2 的幂）相加。
    //
    // 看看你是否能找出缺失的部分：
    for (bits, 0..) |bit, i| {
        // 注意，我们使用 @intCast() 将 usize 类型的 i 转换为 u32 类型，
        // @intCast() 是一个像 @import() 一样的内置函数。
        // 我们将在后面的练习中正式学习它们。
        const i_u32: u32 = @intCast(i);
        const place_value = std.math.pow(u32, 2, i_u32);
        value += place_value * bit;
    }

    std.debug.print("The value of bits '1101': {}.\n", .{value});
}
//
// 正如在上一个练习中提到的，自这些早期练习编写以来，'for' 循环获得了额外的灵活性。
// 正如我们将在后面的练习中看到的，上面捕获索引的语法是更通用能力的一部分。坚持住！
