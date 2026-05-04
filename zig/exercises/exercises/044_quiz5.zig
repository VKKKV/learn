//
//    "大象漫步，
//     沿着小径，
//
//     手拉着手，
//     尾巴相连。"
//
//     摘自 Lenore M. Link 的《手拉手》
//
const std = @import("std");

const Elephant = struct {
    letter: u8,
    tail: *Elephant = undefined,
    visited: bool = false,
};

pub fn main() void {
    var elephantA = Elephant{ .letter = 'A' };
    // （请在此处添加大象 B！）
    var elephantB = Elephant{ .letter = 'B' };
    var elephantC = Elephant{ .letter = 'C' };

    // 链接大象，使每条尾巴都“指向”下一头大象。
    // 它们组成一个圆圈：A->B->C->A...
    elephantA.tail = &elephantB;
    // （请在此处将大象 B 的尾巴链接到大象 C！）
    elephantB.tail = &elephantC;
    elephantC.tail = &elephantA;

    visitElephants(&elephantA);

    std.debug.print("\n", .{});
}

// 此函数访问所有大象一次，从第一头大象开始，沿着尾巴找到下一头大象。
// 如果我们没有将大象“标记”为已访问（通过设置 visited=true），
// 那么这将无限循环！
fn visitElephants(first_elephant: *Elephant) void {
    var e = first_elephant;

    while (!e.visited) {
        std.debug.print("Elephant {u}. ", .{e.letter});
        e.visited = true;
        e = e.tail;
    }
}
