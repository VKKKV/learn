//
// 有时你需要创建一个标识符，由于某种原因，它不符合命名规则：
//
//     const 55_cows: i32 = 55; // 非法：以数字开头
//     const isn't true: bool = false; // 非法：这又是什么鬼？！
//
// 如果你在正常情况下尝试创建其中任何一个，一个特别的程序标识符语法安全团队（PISST）会来到你家把你带走。
//
// 幸好，Zig 有一种方法可以让这些古怪的标识符躲过监管：@"" 标识符引用语法。
//
//     @"foo"
//
// 请帮我们安全地将这些“逃亡中”的标识符走私到我们的程序中：
//
const print = @import("std").debug.print;

pub fn main() void {
    const @"55_cows": i32 = 55;
    const @"isn't true": bool = false;

    print("Sweet freedom: {}, {}.\n", .{
        @"55_cows",
        @"isn't true",
    });
}
