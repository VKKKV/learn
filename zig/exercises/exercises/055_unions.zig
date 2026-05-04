//
// 联合体（union）允许你在同一个内存地址存储不同类型和大小的数据。
// 这怎么可能呢？编译器会为可能存储的最大项预留足够的内存。
//
// 在这个例子中，即使你当前存储的是一个 u8，Foo 的实例在内存中总是占用 u64 的空间。
//
//     const Foo = union {
//         small: u8,
//         medium: u32,
//         large: u64,
//     };
//
// 语法看起来就像结构体，但 Foo 只能持有 small 或 medium 或 large 中的一个值。
// 一旦某个字段变为活动状态，其他非活动字段就无法访问。
// 要更改活动字段，请分配一个全新的实例：
//
//     var f = Foo{ .small = 5 };
//     f.small += 5;                  // 正确
//     f.medium = 5432;               // 错误！
//     f = Foo{ .medium = 5432 };     // 正确
//
// 联合体可以节省内存空间，因为它们允许你“重复使用”内存空间。
// 它们还提供了一种原始的多态。在这里，无论 Foo 持有什么大小的无符号整数，
// fooBar() 都可以接收它：
//
//     fn fooBar(f: Foo) void { ... }
//
// 噢，但是 fooBar() 如何知道哪个字段是活动的呢？
// Zig 有一种巧妙的跟踪方式，但目前我们只能手动处理。
//
// 让我们看看能不能让这个程序运行起来！
//
const std = @import("std");

// 我们刚刚开始编写一个简单的生态系统模拟。昆虫将由蜜蜂或蚂蚁代表。
// 蜜蜂存储它们那天访问的花朵数量，而蚂蚁只存储它们是否还活着。
const Insect = union {
    flowers_visited: u16,
    still_alive: bool,
};

// 由于我们需要指定昆虫的类型，我们将使用枚举（还记得吗？）。
const AntOrBee = enum { a, b };

pub fn main() void {
    // 我们将制作一只蜜蜂和一只蚂蚁来测试它们：
    const ant = Insect{ .still_alive = true };
    const bee = Insect{ .flowers_visited = 15 };

    std.debug.print("Insect report! ", .{});

    // 哎呀！我们在这里犯了个错误。
    printInsect(ant, AntOrBee.a);
    printInsect(bee, AntOrBee.b);

    std.debug.print("\n", .{});
}

// 古怪的 Zoraptera 博士说我们只能使用一个函数来打印我们的昆虫。
// Z 博士身材矮小且有时高深莫测，但我们不质疑她。
fn printInsect(insect: Insect, what_it_is: AntOrBee) void {
    switch (what_it_is) {
        .a => std.debug.print("Ant alive is: {}. ", .{insect.still_alive}),
        .b => std.debug.print("Bee visited {} flowers. ", .{insect.flowers_visited}),
    }
}
