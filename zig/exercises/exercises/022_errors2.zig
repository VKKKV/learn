//
// 错误的一个常见情况是：我们期望得到一个值，或者发生了某些错误。以此为例：
//
//     var text: Text = getText("foo.txt");
//
// 如果 getText() 找不到 "foo.txt" 会发生什么？我们在 Zig 中如何表达这一点？
//
// Zig 允许我们创建所谓的“错误联合” (error union)，它是一个既可以是普通值，
// 也可以是错误集中某个错误的值：
//
//     var text: MyErrorSet!Text = getText("foo.txt");
//
// 现在，让我们尝试创建一个错误联合！
//
const std = @import("std");

const MyNumberError = error{TooSmall};

pub fn main() void {
    var my_number: MyNumberError!u8 = 5;

    // 看起来 my_number 需要存储一个数字或者一个错误。你能在上面正确设置它的类型吗？
    my_number = MyNumberError.TooSmall;

    std.debug.print("I compiled!\n", .{});
}
