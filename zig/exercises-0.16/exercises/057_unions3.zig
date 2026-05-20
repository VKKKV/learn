//
// 有了标记联合体，事情变得 *更棒了*！如果你不需要一个独立的枚举，
// 你可以在定义联合体的同时定义一个推断枚举（inferred enum）。
// 只需使用 'enum' 关键字代替标记类型即可：
//
//     const Foo = union(enum) {
//         small: u8,
//         medium: u32,
//         large: u64,
//     };
//
// 让我们转换 Insect。Zoraptera 博士已经为你删除了显式的 InsectStat 枚举！
//
const std = @import("std");

const Insect = union(enum) {
    flowers_visited: u16,
    still_alive: bool,
};

pub fn main() void {
    const ant = Insect{ .still_alive = true };
    const bee = Insect{ .flowers_visited = 17 };

    std.debug.print("Insect report! ", .{});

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

// 推断枚举很巧妙，代表了枚举和联合体之间关系的冰山一角。
// 你实际上可以将联合体强制转换为枚举（这会以枚举的形式给出联合体中的活动字段）。
// 更疯狂的是，你可以将枚举强制转换为联合体！
// 但别太兴奋，这只有在联合体类型是像 void 这种奇怪的零比特类型时才有效！
//
// 与计算机科学中的大多数想法一样，标记联合体有着可以追溯到 20 世纪 60 年代的悠久历史。
// 然而，它们直到最近才成为主流，特别是在系统级编程语言中。
// 你也可能见过它们被称为 “variants”、“sum types” 甚至 “enums”！
