//
// 函数！我们已经创建过很多名为 'main()' 的函数了。现在让我们来点不一样的：
//
//     fn foo(n: u8) u8 {
//         return n + 1;
//     }
//
// 上面的 foo() 函数接受一个数字 'n'，并返回一个比它大 1 的数字。
//
// 注意输入参数 'n' 和返回类型都是 u8。
//
const std = @import("std");

pub fn main() void {
    // 新函数 deepThought() 应该返回数字 42。见下文。
    const answer: u8 = deepThought();

    std.debug.print("Answer to the Ultimate Question: {}\n", .{answer});
}

// 请在下面定义 deepThought() 函数。
//
// 我们只缺少几样东西。其中一样我们 *不* 缺的是关键字 "pub"，这里不需要它。
// 你能猜到为什么吗？
//
fn deepThought() u8 {
    return 42; // 数字由道格拉斯·亚当斯 (Douglas Adams) 提供
}
