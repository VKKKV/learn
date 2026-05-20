//
// 有时你知道一个变量可能持有一个值，也可能不持有。Zig 有一种巧妙的方式
// 来表达这个想法，称为可选类型（Optionals）。可选类型只需要带一个 '?'，就像这样：
//
//     var foo: ?u32 = 10;
//
// 现在 foo 可以存储 u32 整数或者 null（一个存储着“值不存在”这种宇宙恐怖的值！）
//
//     foo = null;
//
//     if (foo == null) beginScreaming();
//
// 在我们能够将可选值作为非空类型（在本例中为 u32 整数）使用之前，
// 我们需要保证它不是 null。一种方法是用 "orelse" 语句来“威胁”它。
//
//     var bar = foo orelse 2;
//
// 在这里，bar 将等于存储在 foo 中的 u32 整数值，或者如果 foo 为 null，它将等于 2。
//
const std = @import("std");

pub fn main() void {
    const result = deepThought();

    // 请“威胁”结果，使 answer 既可以是来自 deepThought() 的整数值，
    // 也可以是数字 42：
    const answer: u8 = result orelse 42;

    std.debug.print("The Ultimate Answer: {}.\n", .{answer});
}

fn deepThought() ?u8 {
    // 看来《深思》（Deep Thought）的输出质量有所下降。
    // 但我们就保持原样吧。抱歉了，《深思》。
    return null;
}
// 回顾过去：
//
// 可选类型非常类似于错误联合类型（error union types），后者既可以持有值也可以持有错误。
// 同样地，orelse 语句就像用于“拆箱”值或提供默认值的 catch 语句：
//
//    var maybe_bad: Error!u32 = Error.Evil;
//    var number: u32 = maybe_bad catch 0;
//
