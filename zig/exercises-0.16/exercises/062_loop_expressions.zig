//
// 还记得像这样把 if/else 语句当作表达式使用吗？
//
//     var foo: u8 = if (true) 5 else 0;
//
// Zig 也允许你将 for 和 while 循环当作表达式使用。
//
// 就像函数的 'return' 一样，你可以使用 break 从循环块中返回一个值：
//
//     break true; // 从块中返回布尔值
//
// 但是，如果没有执行到 break 语句，循环会返回什么值呢？我们需要一个默认表达式。
// 庆幸的是，Zig 的循环也有 'else' 子句！正如你可能已经猜到的，'else' 子句在以下情况下求值：
// 1) 'while' 条件变为 false，或者 2) 'for' 循环遍历完了所有项目。
//
//     const two: u8 = while (true) break 2 else 0;         // 2
//     const three: u8 = for ([1]u8{1}) |f| break 3 else 0; // 3
//
// 如果你不提供 else 子句，系统会为你提供一个空的 else 子句，其求值结果为 void 类型，
// 这可能不是你想要的。因此，在将循环用作表达式时，请务必考虑使用 else 子句。
//
//     const four: u8 = while (true) {
//         break 4;
//     };               // <-- 错误！这里隐式包含了 'else void'！
//
// 考虑到这一点，看看你是否能修复这个程序中的问题。
//
const print = @import("std").debug.print;

pub fn main() void {
    const langs: [6][]const u8 = .{
        "Erlang",
        "Algol",
        "C",
        "OCaml",
        "Zig",
        "Prolog",
    };

    // 让我们找到第一个名字为三个字母的语言，并从 for 循环中返回它。
    const current_lang: ?[]const u8 = for (langs) |lang| {
        if (lang.len == 3) break lang;
    }else null;

    if (current_lang) |cl| {
        print("Current language: {s}\n", .{cl});
    } else {
        print("Did not find a three-letter language name. :-(\n", .{});
    }
}
