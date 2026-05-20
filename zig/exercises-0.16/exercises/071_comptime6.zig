//
// 曾有好几次，如果在程序中使用循环会很不错，但我们做不到，因为我们想做的事情只能在编译时完成。
// 我们最终不得不像普通人一样手动完成那些工作。呸！我们是程序员！电脑应该做这些工作。
//
// “内联 for”（inline for）在编译时执行，允许你在上述提到的、不允许使用常规运行时 'for' 循环的情况下，
// 以编程方式循环遍历一系列项目：
//
//     inline for (.{ u8, u16, u32, u64 }) |T| {
//         print("{} ", .{@typeInfo(T).int.bits});
//     }
//
// 在上面的例子中，我们正在循环遍历一个仅在编译时可用的类型列表。
//
const print = @import("std").debug.print;

// 还记得练习 065 中那个我们使用内置函数进行反射的纳西瑟斯（Narcissus）吗？他回来了，并且非常喜欢这样。
const Narcissus = struct {
    me: *Narcissus = undefined,
    myself: *Narcissus = undefined,
    echo: void = undefined,
};

pub fn main() void {
    print("Narcissus has room in his heart for:", .{});

    // 上次我们检查 Narcissus 结构体时，不得不手动访问三个字段中的每一个。我们的 'if' 语句几乎原封不动地重复了三次。讨厌！
    //
    // 请使用 'inline for' 为切片 'fields' 中的每个字段实现下面的块！

    const fields = @typeInfo(Narcissus).@"struct".fields;

    inline for (fields) |field| {
        if (field.type != void) {
            print(" {s}", .{field.name});
        }
    }

    // 完成之后，回头看看练习 065，把你写的代码和那里那个令人生厌的东西对比一下！

    print(".\n", .{});
}
