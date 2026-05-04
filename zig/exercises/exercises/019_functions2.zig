//
// 现在让我们创建一个带有参数的函数。这里有一个带有两个参数的例子。
// 如你所见，参数的声明方式与其他类型一样 ("名称": "类型")：
//
//     fn myFunction(number: u8, is_lucky: bool) void {
//         ...
//     }
//
const std = @import("std");

pub fn main() void {
    std.debug.print("Powers of two: {} {} {} {}\n", .{
        twoToThe(1),
        twoToThe(2),
        twoToThe(3),
        twoToThe(4),
    });
}

// 请为该函数提供正确的输入参数。
// 你需要弄清楚我们期望的参数名称和类型。输出类型已经为你指定好了。
//
fn twoToThe(my_number: u8) u32 {
    return std.math.pow(u32, 2, my_number);
    // std.math.pow(type, a, b) 接受一个数字类型和两个该类型（或可转换为该类型）的数字，
    // 并以相同的数字类型返回 "a 的 b 次方"。
}
