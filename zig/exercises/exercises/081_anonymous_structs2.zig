//
// 匿名结构体值字面量（anonymous struct value LITERAL，不要与结构体类型（struct TYPE）混淆）
// 使用 '.{}' 语法：
//
//     .{
//          .center_x = 15,
//          .center_y = 12,
//          .radius = 6,
//     }
//
// 这些字面量始终完全在编译时求值。上面的例子可以被强制转换为上一个练习中“圆形结构体”的 i32 变体。
//
// 或者你可以让它们保持完全匿名，如本例所示：
//
//     fn bar(foo: anytype) void {
//         print("a:{} b:{}\n", .{foo.a, foo.b});
//     }
//
//     bar(.{
//         .a = true,
//         .b = false,
//     });
//
// 上面的例子打印 "a:true b:false"。
//
const print = @import("std").debug.print;

pub fn main() void {
    printCircle(.{
        .center_x = @as(u32, 205),
        .center_y = @as(u32, 187),
        .radius = @as(u32, 12),
    });
}

// 请完成这个打印代表圆形的匿名结构体的函数。
fn printCircle(circle: anytype) void {
    print("x:{} y:{} radius:{}\n", .{
        circle.center_x,
        circle.center_y,
        circle.radius,
    });
}
