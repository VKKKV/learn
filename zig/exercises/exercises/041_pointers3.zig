//
// 棘手的地方在于，指针的可变性（var 与 const）指的是更改指针“所指对象”的能力，
// 而不是更改该位置“值”的能力！
//
//     const locked: u8 = 5;
//     var unlocked: u8 = 10;
//
//     const p1: *const u8 = &locked;
//     var   p2: *const u8 = &locked;
//
// p1 和 p2 都指向不可更改的常量值。但是，p2 可以被更改为指向其他对象，而 p1 不行！
//
//     const p3: *u8 = &unlocked;
//     var   p4: *u8 = &unlocked;
//     const p5: *const u8 = &unlocked;
//     var   p6: *const u8 = &unlocked;
//
// 这里的 p3 和 p4 都可以用来更改它们所指向的值，但 p3 不能指向其他任何东西。
// 有趣的是，p5 和 p6 的行为类似于 p1 和 p2，但指向的是 "unlocked" 处的值。
// 这就是我们所说的可以对任何值创建常量引用（constant reference）的意思！
//
const std = @import("std");

pub fn main() void {
    var foo: u8 = 5;
    var bar: u8 = 10;

    // 请定义指针 "p"，使其既可以指向 foo 也可以指向 bar，
    // 并且可以更改它所指向的值！
    var p: *u8 = undefined;

    p = &foo;
    p.* += 1;
    p = &bar;
    p.* += 1;
    std.debug.print("foo={}, bar={}\n", .{ foo, bar });
}
