//
// 位操作的另一个有用应用是将位设置为标志 (flags)。
// 这在处理某些列表并存储条目状态时特别有用，
// 例如，在数字列表中为每个质数设置一个标志。
//
// 作为一个例子，让我们看看来自 Exercism 的 Pangram 练习：
// https://exercism.org/tracks/zig/exercises/pangram
//
// 全字母句 (pangram) 是指包含字母表中每个字母至少一次的句子。
// 它不区分大小写，因此字母是大写还是小写并不重要。
// 最著名的英语全字母句是：
//
//           "The quick brown fox jumps over the lazy dog."
//
// 有几种方法可以选择全字母句中出现的字母
//（出现一次还是多次并不重要）。
//
// 例如，你可以使用一个 bool 数组，并根据在句子中找到的
// 字母表顺序 (a=0; b=1; 等) 为每个字母设置为 'true'。
// 然而，这既不节省内存也不特别快。
// 相反，我们选择一种原理上非常相似但更简单的方法：
// 我们定义一个至少 26 位的变量 (例如 u32)，并为在相应位置找到的
// 每个字母设置对应的位。
//
// Zig 在标准库中提供了这些功能，但我们更愿意在没有这些额外功能的情况下
// 解决它，毕竟我们想学点东西。
//
const std = @import("std");
const ascii = std.ascii;
const print = std.debug.print;

pub fn main() !void {
    // 让我们检查一下全字母句
    print("Is this a pangram? {}!\n", .{isPangram("The quick brown fox jumps over the lazy dog.")});
}

fn isPangram(str: []const u8) bool {
    // 首先，我们检查字符串是否至少有 26 个字符
    if (str.len < 26) return false;

    // 我们使用一个 32 位变量，其中我们需要 26 位
    var bits: u32 = 0;

    // 遍历字符串中的所有字符
    for (str) |c| {
        // 如果字符是字母表字符
        if (ascii.isAscii(c) and ascii.isAlphabetic(c)) {
            // 那么我们就在该位置设置位
            //
            // 为此，我们使用一个小技巧：
            // 由于 ASCII 表中的字母从 65 开始且按顺序编号，
            // 我们只需从找到的字符中减去第一个字母（在本例中为 'a'），
            // 从而获得所需位的位置
            bits |= @as(u32, 1) << @truncate(ascii.toLower(c) - 'a');
        }
    }
    // 最后，我们返回是否所有 26 位都已设置的比较结果，
    // 如果是这样，我们就知道给定的字符串是一个全字母句
    //
    // 但是我们需要比较什么？
    return bits == 0x3FFFFFF; // (1 << 26) - 1
}
