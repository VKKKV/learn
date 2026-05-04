//
//    "鼻子和尾巴，
//     都是有用的东西。"

//     摘自 Lenore M. Link 的《手拉手》
//
// 现在我们已经搞定了尾巴，你能实现象鼻（trunks）吗？
//
const std = @import("std");

const Elephant = struct {
    letter: u8,
    tail: ?*Elephant = null,
    trunk: ?*Elephant = null,
    visited: bool = false,

    // 大象尾巴方法！
    pub fn getTail(self: *Elephant) *Elephant {
        return self.tail.?; // 记住，这意味着 "orelse unreachable"
    }

    pub fn hasTail(self: *Elephant) bool {
        return (self.tail != null);
    }

    // 你的大象鼻子方法写在这里！
    // ---------------------------------------------------

    pub fn getTrunk(self: *Elephant) *Elephant {
        return self.trunk.?;
    }

    pub fn hasTrunk(self: *Elephant) bool {
        return (self.trunk != null);
    }

    // ---------------------------------------------------

    pub fn visit(self: *Elephant) void {
        self.visited = true;
    }

    pub fn print(self: *Elephant) void {
        // 打印大象字母和 [v]isited（已访问状态）
        const v: u8 = if (self.visited) 'v' else ' ';
        std.debug.print("{u}{u} ", .{ self.letter, v });
    }
};

pub fn main() void {
    var elephantA = Elephant{ .letter = 'A' };
    var elephantB = Elephant{ .letter = 'B' };
    var elephantC = Elephant{ .letter = 'C' };

    // 我们链接大象，使每条尾巴都“指向”下一头。
    elephantA.tail = &elephantB;
    elephantB.tail = &elephantC;

    // 并链接大象，使每个鼻子都“指向”前一头。
    elephantB.trunk = &elephantA;
    elephantC.trunk = &elephantB;

    visitElephants(&elephantA);

    std.debug.print("\n", .{});
}

// 此函数访问所有大象两次，从尾巴到鼻子。
fn visitElephants(first_elephant: *Elephant) void {
    var e = first_elephant;

    // 我们跟着尾巴走！
    while (true) {
        e.print();
        e.visit();

        // 获取下一头大象或停止。
        if (e.hasTail()) {
            e = e.getTail();
        } else {
            break;
        }
    }

    // 我们跟着鼻子走！
    while (true) {
        e.print();

        // 获取前一头大象或停止。
        if (e.hasTrunk()) {
            e = e.getTrunk();
        } else {
            break;
        }
    }
}
