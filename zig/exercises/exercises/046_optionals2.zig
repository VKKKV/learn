//
// 现在我们有了可选类型，我们可以将它们应用于结构体。
// 上次我们看大象时，我们必须将它们三个全部链接成一个“圆圈”，
// 使最后一条尾巴链接到第一头大象。这是因为我们还没有“尾巴不指向另一头大象”的概念！
//
// 我们还介绍了方便的 `.?` 快捷方式：
//
//     const foo = bar.?;
//
// 等同于
//
//     const foo = bar orelse unreachable;
//
// 看看下面我们在哪里使用这个快捷方式，根据可选值是否存在来改变控制流。
//
// 现在让我们把大象的尾巴变成可选的！
//
const std = @import("std");

const Elephant = struct {
    letter: u8,
    tail: ?*Elephant = null, // 唔……尾巴需要一些东西……
    visited: bool = false,
};

pub fn main() void {
    var elephantA = Elephant{ .letter = 'A' };
    var elephantB = Elephant{ .letter = 'B' };
    var elephantC = Elephant{ .letter = 'C' };

    // 链接大象，使每条尾巴都“指向”下一头。
    linkElephants(&elephantA, &elephantB);
    linkElephants(&elephantB, &elephantC);

    // `linkElephants` 如果你尝试链接一个不存在的大象，程序将会停止！
    // 取消注释看看会发生什么。
    // const missingElephant: ?*Elephant = null;
    // linkElephants(&elephantC, missingElephant);

    visitElephants(&elephantA);

    std.debug.print("\n", .{});
}

// 如果 e1 和 e2 是有效的大象指针，
// 此函数将链接大象，使 e1 的尾巴“指向” e2。
fn linkElephants(e1: ?*Elephant, e2: ?*Elephant) void {
    e1.?.tail = e2.?;
}

// 此函数访问所有大象一次，从第一头大象开始，沿着尾巴找到下一头大象。
fn visitElephants(first_elephant: *Elephant) void {
    var e = first_elephant;

    while (!e.visited) {
        std.debug.print("Elephant {u}. ", .{e.letter});
        e.visited = true;

        // 一旦我们遇到一条不指向另一个元素的尾巴，我们就应该停止。
        // 我们可以放什么在这里来实现这一点？

        // 提示：我们想要类似于 `.?` 的功能，但不是结束程序，而是退出循环……
        e = e.tail orelse break;
    }
}
