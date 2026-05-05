//
// ------------------------------------------------------------
//  绝密  绝密  绝密  绝密  绝密
// ------------------------------------------------------------
//
// 你准备好了解 Zig 字符串字面量的“真相”了吗？
//
// 就在这里：
//
//     @TypeOf("foo") == *const [3:0]u8
//
// 这意味着字符串字面量是一个“指向以零终止（空终止）的固定大小 u8 数组的常量指针”。
//
// 现在你知道了。这是你应得的。欢迎加入秘密俱乐部！
//
// ------------------------------------------------------------
//
// 既然我们已经有了已知的长度，为什么在 Zig 中还要费心使用零/空哨兵来终止字符串呢？
//
// 多功能性！Zig 字符串与 C 字符串（空终止）兼容，并且可以强制转换为各种其他 Zig 类型：
//
//     const a: [5]u8 = "array".*;
//     const b: *const [16]u8 = "pointer to array";
//     const c: []const u8 = "slice";
//     const d: [:0]const u8 = "slice with sentinel";
//     const e: [*:0]const u8 = "many-item pointer with sentinel";
//     const f: [*]const u8 = "many-item pointer";
//
// 除了 'f' 之外的所有类型都可以被打印。（不带哨兵的多项指针打印起来是不安全的，因为我们不知道它在哪里结束！）
//
const print = @import("std").debug.print;

const WeirdContainer = struct {
    data: [*]const u8,
    length: usize,
};

pub fn main() void {
    // WeirdContainer 是一种存放字符串的笨拙方式。
    //
    // 作为一个多项指针（没有哨兵终止），'data' 字段“丢失”了长度信息
    // 以及字符串字面量 "Weird Data!" 的哨兵终止。
    //
    // 幸运的是，'length' 字段使得仍然可以处理这个值。
    const foo = WeirdContainer{
        .data = "Weird Data!",
        .length = 11,
    };

    // 我们如何从 'foo' 中获取可打印的值？一种方法是将其转换为具有已知长度的东西。
    // 我们确实有一个长度……你之前实际上已经解决过这个问题了！
    //
    // 这是一个巨大的提示：你还记得如何进行切片操作吗？
    const printable = foo.data[0..foo.length];

    print("{s}\n", .{printable});
}
