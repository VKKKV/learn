//
// 结构体类型在被命名之前始终是“匿名”的：
//
//     struct {};
//
// 到目前为止，我们一直在像这样给结构体类型起名：
//
//     const Foo = struct {};
//
// * @typeName(Foo) 的值是 "<文件名>.Foo"。
//
// 当你从函数返回一个结构体时，它也会被赋予一个名称：
//
//     fn Bar() type {
//         return struct {};
//     }
//
//     const MyBar = Bar();  // 存储结构体类型
//     const bar = Bar() {}; // 创建结构体实例
//
// * @typeName(Bar()) 的值是 "<文件名>.Bar()"。
// * @typeName(MyBar) 的值是 "<文件名>.Bar()"。
// * @typeName(@TypeOf(bar)) 的值是 "<文件名>.Bar()"。
//
// 你也可以拥有完全匿名的结构体。@typeName(struct {}) 的值是 "<文件名>.<函数>__struct_<数字>"。
//
const print = @import("std").debug.print;

// 该函数通过返回一个匿名结构体类型来创建泛型数据结构（该类型在从函数返回“之后”将不再是匿名的）。
fn Circle(comptime T: type) type {
    return struct {
        center_x: T,
        center_y: T,
        radius: T,
    };
}

pub fn main() void {
    //
    // 看看你是否能完成这两个变量初始化表达式，以创建可以保存这些值的圆形结构体实例：
    //
    // * circle1 应该保存 i32 整数
    // * circle2 应该保存 f32 浮点数
    //
    const circle1 = Circle(i32) {
        .center_x = 25,
        .center_y = 70,
        .radius = 15,
    };

    const circle2 = Circle(f32) {
        .center_x = 25.234,
        .center_y = 70.999,
        .radius = 15.714,
    };

    print("[{s}: {},{},{}] ", .{
        stripFname(@typeName(@TypeOf(circle1))),
        circle1.center_x,
        circle1.center_y,
        circle1.radius,
    });

    print("[{s}: {d:.1},{d:.1},{d:.1}]\n", .{
        stripFname(@typeName(@TypeOf(circle2))),
        circle2.center_x,
        circle2.center_y,
        circle2.radius,
    });
}

// 或许你还记得练习 065 中针对类型名称的“自恋修复”？我们在这里也要做同样的事情：
// 使用硬编码的切片来返回类型名称。这只是为了让我们的输出看起来更漂亮。
// 沉溺于你的虚荣心吧。程序员是美丽的。
fn stripFname(mytype: []const u8) []const u8 {
    return mytype[22..];
}
// 以上代码在“真实”程序中会立即引起警觉。
