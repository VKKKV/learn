//
// 'for' 循环不仅限于迭代一两个项目。让我们尝试一个包含一大堆项目的例子！
//
// 但首先，还有最后一件我们一直避免提及的事情：
// 省略最后一个值的特殊范围：
//
//     for ( things, 0.. ) |t, i| { ... }
//
// 这样我们就可以告诉 Zig，我们想为 "things" 中的每个项目获取一个数值，
// 从 0 开始。
//
// 这些索引范围的一个不错功能是，你可以让它们从你选择的任何数字开始。
// 在这个例子中，"i" 的第一个值将是 500，然后是 501，502，等等：
//
//     for ( things, 500.. ) |t, i| { ... }
//
// 还记得我们的 RPG 角色吗？他们有以下属性，我们将其存储在一个结构体类型中：
//
//     class
//     gold
//     experience
//
// 我们现在要做的是存储相同的 RPG 角色数据，但为每个属性使用一个独立的数组。
//
// 这可能看起来有点别扭，但让我们忍受一下。
//
// 我们开始编写一个程序来打印角色的编号列表及其每个属性，但它需要一点帮助：
//
const std = @import("std");
const print = std.debug.print;

// 这是我们之前见过的相同角色职业枚举。
const Role = enum {
    wizard,
    thief,
    bard,
    warrior,
};

pub fn main() void {
    // 这里是三个“属性”数组：
    const roles = [4]Role{ .wizard, .bard, .bard, .warrior };
    const gold = [4]u16{ 25, 11, 5, 7392 };
    const experience = [4]u8{ 40, 17, 55, 21 };

    // 我们想让我们的列表从 1 而不是 0 开始编号。
    // 我们该怎么做？
    for (roles, gold, experience, 1..) |c, g, e, i| {
        const role_name = switch (c) {
            .wizard => "Wizard",
            .thief => "Thief",
            .bard => "Bard",
            .warrior => "Warrior",
        };

        std.debug.print("{d}. {s} (Gold: {d}, XP: {d})\n", .{
            i,
            role_name,
            g,
            e,
        });
    }
}
//
// 顺便说一句，像这样将角色数据存储在数组中并“不仅仅”是
// 演示多对象 'for' 循环的一种愚蠢方式。
//
// 这“也是”引入所谓“面向数据设计” (data-oriented design) 概念的一种愚蠢方式。
//
// 让我们用一个比喻来建立对这一切是什么的直观理解：
//
// 假设你被要求从一个魔法袋中抓取三个玻璃球、三个勺子和三根羽毛。
// 但你不能用手去抓它们。相反，你必须使用玻璃球铲、勺子磁铁
// 和羽毛钳来抓取每种类型的对象。
//
// 现在，你更愿意使用哪种魔法袋：
//
// A. 将物品集群分组，这样你必须拿起一个玻璃球，然后是一个勺子，
//    然后是一根羽毛？
//
//    OR
//
// B. 按类型对物品进行分组，这样你可以一次拿起所有的玻璃球，
//    然后是所有的勺子，最后是所有的羽毛？
//
// 如果这个比喻起作用了，希望你能明白 'B' 选项会高效得多。
//
// 那么，对于现代 CPU 来说，以顺序且统一的方式存储和使用数据
// 也会更有效率，这可能不足为奇。
//
// 数十年的 OOP 实践引导人们将不同的数据类型组合在一起，形成
// 混合类型的“对象”，意在使这些对人类思维更容易理解。
// 面向数据设计按类型对数据进行分组，这种方式对计算机更容易。
//
// 通过巧妙的语言设计，也许我们可以两者兼得。
//
// 在 Zig 社区中，你可能会看到以术语 "Array of Structs" (AoS)
// 与 "Struct of Arrays" (SoA) 表示的分组差异。
//
// To envision these two designs in action, imagine an array of
// RPG character structs, each containing three different data
// types (AoS) versus a single RPG character struct containing
// three arrays of one data type each, like those in the exercise
// above (SoA).
//
// 有关“面向数据设计”的更实际应用，请观看 Zig 创建者 Andrew Kelley 的以下演讲：
// https://vimeo.com/649009599
//
