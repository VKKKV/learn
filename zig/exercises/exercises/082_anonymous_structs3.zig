//
// 你甚至可以创建没有字段名称的匿名结构体字面量：
//
//     .{
//         false,
//         @as(u32, 15),
//         @as(f64, 67.12)
//     }
//
// 我们将这些称为“元组”（tuples），这是许多编程语言中使用的术语，
// 指字段通过索引顺序而非名称引用的数据类型。为了实现这一点，
// Zig 编译器会自动为该结构体分配数字字段名称 0, 1, 2 等。
//
// 由于纯数字不是合法的标识符（foo.0 是语法错误），我们必须使用 @"" 语法来引用它们。
// 例子：
//
//     const foo = .{ true, false };
//
//     print("{} {}\n", .{foo.@"0", foo.@"1"});
//
// 上面的例子打印 "true false"。
//
// 嘿，等等……
//
// 如果 print 函数需要的是 .{} 的东西，我们需要把我们的“元组”拆开再放进另一个里面吗？
// 不需要！那是多余的！这样也会打印相同的内容：
//
//     print("{} {}\n", foo);
//
// 啊哈！所以现在我们知道 print() 接受的是一个“元组”。一切都开始明朗起来了。
//
const print = @import("std").debug.print;

pub fn main() void {
    // 一个“元组”：
    const foo = .{
        true,
        false,
        @as(i32, 42),
        @as(f32, 3.141592),
    };

    // 我们将实现这个：
    printTuple(foo);

    // 这只是为了好玩，因为我们可以这样做：
    const nothing = .{};
    print("\n", nothing);
}

// 让我们制作我们自己的泛型“元组”打印器。它应该接受一个“元组”并按以下格式打印出每个字段：
//
//     "name"(type):value
//
// 例子：
//
//     "0"(bool):true
//
// 你将把这些整合在一起。但别担心，你所需要的一切都在注释中说明了。
fn printTuple(tuple: anytype) void {
    // 1. 获取输入参数 'tuple' 中的字段列表。你将需要：
    //
    //     @TypeOf() - 接受一个值，返回其类型。
    //
    //     @typeInfo() - 接受一个类型，返回一个包含该类型特定字段的 TypeInfo 联合体（union）。
    //
    //     结构体类型的字段列表可以在 TypeInfo 的 @"struct".fields 中找到。
    //
    //     例子：
    //
    //         @typeInfo(Circle).@"struct".fields
    //
    // 这将是一个 StructField 数组。
    const fields = @typeInfo(@TypeOf(tuple)).@"struct".fields;

    // 2. 遍历每个字段。这必须在编译时完成。
    //
    //     提示：还记得“内联”（inline）循环吗？
    //
    inline for (fields) |field| {
        // 3. 打印字段的名称、类型和值。
        //
        //     本循环中的每个 'field' 是以下之一：
        //
        //         pub const StructField = struct {
        //             name: [:0]const u8,
        //             type: type,
        //             default_value_ptr: ?*const anyopaque,
        //             is_comptime: bool,
        //             alignment: comptime_int,
        //         };
        //
        //     注意，我们稍后将学习 'anyopaque' 类型
        //
        //     你将需要这个内置函数：
        //
        //         @field(lhs: anytype, comptime field_name: []const u8)
        //
        //     第一个参数是要访问的值，第二个参数是你希望访问的字段名称字符串。
        //     返回该字段的值。
        //
        //     例子：
        //
        //         @field(foo, "x"); // 返回该字段的值。
        //
        // 第一个字段应该打印为："0"(bool):true
        //
        // 提示：小心！如果你的 'lhs' 是一个类型，@field() 会寻找声明（declarations）。
        // 如果它是一个值，它会寻找数据。
        //
        print("\"{s}\"({any}):{any} ", .{
            field.name,
            field.type,
            @field(tuple, field.name),
        });
    }
}
