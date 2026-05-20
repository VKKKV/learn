//
// 与整数一样，当你希望修改结构体时，可以传递指向该结构体的指针。
// 当你需要存储对结构体的引用（指向它的“链接”）时，指针也很有用。
//
//     const Vertex = struct{ x: u32, y: u32, z: u32 };
//
//     var v1 = Vertex{ .x=3, .y=2, .z=5 };
//
//     var pv: *Vertex = &v1;   // <-- 一个指向结构体的指针
//
// 注意，你不需要解引用 "pv" 指针来访问结构体的字段：
//
//     正确: pv.x
//     错误: pv.*.x
//
// 我们可以编写以结构体指针作为参数的函数。这个 foo() 函数修改结构体 v：
//
//     fn foo(v: *Vertex) void {
//         v.x += 2;
//         v.y += 3;
//         v.z += 7;
//     }
//
// 并像这样调用它们：
//
//     foo(&v1);
//
// 让我们回顾一下 RPG 的例子，编写一个 printCharacter() 函数，
// 该函数通过引用接收 Character 并打印它……并且
// 如果有的话，打印与之关联的 “导师”（mentor）Character。
//
const std = @import("std");

const Class = enum {
    wizard,
    thief,
    bard,
    warrior,
};

const Character = struct {
    class: Class,
    gold: u32,
    health: u8 = 100, // 你可以提供默认值
    experience: u32,

    // 我需要在这里使用 '?' 来允许空值（null）。但我直到后面才会解释它。
    // 请不要告诉任何人。
    mentor: ?*Character = null,
};

pub fn main() void {
    var mighty_krodor = Character{
        .class = Class.wizard,
        .gold = 10000,
        .experience = 2340,
    };

    var glorp = Character{ // Glorp!
        .class = Class.wizard,
        .gold = 10,
        .experience = 20,
        .mentor = &mighty_krodor, // Glorp 的导师是强大的 Krodor
    };

    // 修复我！
    // 请将 Glorp 传递给 printCharacter()：
    printCharacter(&glorp);
}

// 注意此函数的 "c" 参数是如何指向 Character 结构体的指针的。
fn printCharacter(c: *Character) void {
    // 这是一些你以前没见过的东西：当对枚举进行 switch 操作时，你不需要写完整的枚举名称。
    // 当我们在 Class 枚举值上进行 switch 时，Zig 理解 ".wizard" 的意思是 "Class.wizard"：
    const class_name = switch (c.class) {
        .wizard => "Wizard",
        .thief => "Thief",
        .bard => "Bard",
        .warrior => "Warrior",
    };

    std.debug.print("{s} (G:{} H:{} XP:{})\n", .{
        class_name,
        c.gold,
        c.health,
        c.experience,
    });

    // 检查 “可选”（optional）值并捕获它将在稍后解释（这与上面提到的 '?' 配对）。
    if (c.mentor) |mentor| {
        std.debug.print("  Mentor: ", .{});
        printCharacter(mentor);
    }
}
