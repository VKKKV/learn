//
// 手动跟踪联合体中的活动字段真的很不方便，不是吗？
//
// 幸好，Zig 还有“标记联合体”（tagged unions），它允许我们在联合体内部存储一个枚举值，
// 用于表示哪个字段是活动的。
//
//     const FooTag = enum{ small, medium, large };
//
//     const Foo = union(FooTag) {
//         small: u8,
//         medium: u32,
//         large: u64,
//     };
//
// 现在我们可以直接对联合体使用 switch 来操作活动字段：
//
//     var f = Foo{ .small = 10 };
//
//     switch (f) {
//         .small => |my_small| do_something(my_small),
//         .medium => |my_medium| do_something(my_medium),
//         .large => |my_large| do_something(my_large),
//     }
//
// 让我们让昆虫使用标记联合体（Zoraptera 博士批准了）。
//
const std = @import("std");

const InsectStat = enum { flowers_visited, still_alive };

const Insect = union(InsectStat) {
    flowers_visited: u16,
    still_alive: bool,
};

pub fn main() void {
    const ant = Insect{ .still_alive = true };
    const bee = Insect{ .flowers_visited = 16 };

    std.debug.print("Insect report! ", .{});

    // 真的就像传递联合体这么简单吗？
    printInsect(ant);
    printInsect(bee);

    std.debug.print("\n", .{});
}

fn printInsect(insect: Insect) void {
    switch (insect) {
        .still_alive => |a| std.debug.print("Ant alive is: {}. ", .{a}),
        .flowers_visited => |f| std.debug.print("Bee visited {} flowers. ", .{f}),
    }
}

// 顺便问一下，联合体有没有让你想起可选值和错误？
// 可选值基本上是 “null 联合体”，而错误使用的是 “错误联合类型”。
// 现在我们可以添加我们自己的联合体来处理可能遇到的任何情况：
//          union(Tag) { value: u32, toxic_ooze: void }
