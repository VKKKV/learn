//
// 学习 Zig 的类型强制转换（type coercion）规则只需片刻，因为它们非常符合逻辑。
//
// 1. 类型总是可以变得更“严格”。
//
//    var foo: u8 = 5;
//    var p1: *u8 = &foo;
//    var p2: *const u8 = p1; // 可变转不可变
//
// 2. 数值类型可以强制转换为更“大”的类型。
//
//    var n1: u8 = 5;
//    var n2: u16 = n1; // 整数“拓宽”（widening）
//
//    var n3: f16 = 42.0;
//    var n4: f32 = n3; // 浮点数“拓宽”（widening）
//
// 3. 指向数组的单项指针（single-item pointers）可以强制转换为切片（slices）和多项指针（many-item pointers）。
//
//    const arr: [3]u8 = [3]u8{5, 6, 7};
//    const s: []const u8 = &arr;  // 转为切片
//    const p: [*]const u8 = &arr; // 转为多项指针
//
// 4. 单项可变指针可以强制转换为指向长度为 1 的数组的单项指针。（很有趣！）
//
//    var five: u8 = 5;
//    var a_five: *[1]u8 = &five;
//
// 5. 负载类型（payload types）和 null 可以强制转换为可选类型（optionals）。
//
//    var num: u8 = 5;
//    var maybe_num: ?u8 = num; // 负载类型
//    maybe_num = null;         // null
//
// 6. 负载类型（payload types）和错误（errors）可以强制转换为错误联合类型（error unions）。
//
//    const MyError = error{Argh};
//    var char: u8 = 'x';
//    var char_or_die: MyError!u8 = char; // 负载类型
//    char_or_die = MyError.Argh;         // 错误
//
// 7. 'undefined' 可以强制转换为任何类型（否则它就无法工作了！）
//
// 8. 编译时数值（compile-time numbers）可以强制转换为兼容的类型。
//
//    几乎每一个练习程序都有这方面的例子，但在即将到来的、令人大开眼界的 comptime 主题中，
//    你将会得到一个完整且妥善的解释。
//
// 9. 有标签联合（tagged unions）可以强制转换为当前标签的枚举（tagged enum）。
//
// 10. 当有标签字段是一个长度为零且只有一个值（如 void）的类型时，枚举（enums）可以强制转换为有标签联合。
//
// 11. 零比特类型（如 void）可以被强制转换为单项指针。
//
// 最后三条相当深奥，但非常欢迎你去阅读 Zig 官方语言文档了解更多，并编写你自己的实验代码。

const print = @import("std").debug.print;

pub fn main() void {
    var letter: u8 = 'A';

    const my_letter: ?*[1]u8  = &letter;
    //               ^^^^^^^
    //           在此处填写类型。
    // 必须从 &letter（类型为 *u8）强制转换而来。
    // 提示：使用强制转换规则 4 和 5。

    // 当代码正确时，这将正常工作：
    print("Letter: {u}\n", .{my_letter.?.*[0]});
}
