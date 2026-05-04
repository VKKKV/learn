//
// 你可以使用 "defer" 语句将一些代码设置为在代码块退出 *之后* 运行：
//
//     {
//         defer runLater();
//         runNow();
//     }
//
// 在上面的示例中，runLater() 将在代码块 ({...}) 完成时运行。
// 因此，上述代码将按以下顺序运行：
//
//     runNow();
//     runLater();
//
// 这个特性起初看起来很奇怪，但我们将在下一个练习中看到它是如何发挥作用的。
const std = @import("std");

pub fn main() void {
    // 在不更改其他任何内容的情况下，请为此代码添加一个 'defer' 语句，
    // 以便我们的程序打印 "One Two\n"：
    defer std.debug.print("Two\n", .{});
    std.debug.print("One ", .{});
}
