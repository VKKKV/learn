//
// 现在我们已经了解了方法是如何工作的，让我们看看是否可以通过一些大象方法
// 来给我们的象群提供更多帮助。
//
const std = @import("std");

const Elephant = struct {
    letter: u8,
    tail: ?*Elephant = null,
    visited: bool = false,

    // 新的大象方法！
    pub fn getTail(self: *Elephant) *Elephant {
        return self.tail.?; // 记住，这意味着 "orelse unreachable"
    }

    pub fn hasTail(self: *Elephant) bool {
        return (self.tail != null);
    }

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

    // 这将链接大象，使每条尾巴都“指向”下一头。
    elephantA.tail = &elephantB;
    elephantB.tail = &elephantC;

    visitElephants(&elephantA);

    std.debug.print("\n", .{});
}

// 此函数访问所有大象一次，从第一头大象开始，沿着尾巴找到下一头大象。
fn visitElephants(first_elephant: *Elephant) void {
    var e = first_elephant;

    while (true) {
        e.print();
        e.visit();

        // 获取下一头大象或停止：
        // 这里我们需要哪个方法？
        e = if (e.hasTail()) e.getTail() else break;
    }
}

// Zig 的枚举也可以有方法！这条注释最初询问是否有人能在野外（开源代码中）找到枚举方法的实例。
// 前五个拉取请求已被接受，它们在这里：
//
// 1) drforester - 我在 Zig 源码中找到了一个：
// https://github.com/ziglang/zig/blob/041212a41cfaf029dc3eb9740467b721c76f406c/src/Compilation.zig#L2495
//
// 2) bbuccianti - 我找到了一个！
// https://github.com/ziglang/zig/blob/6787f163eb6db2b8b89c2ea6cb51d63606487e12/lib/std/debug.zig#L477
//
// 3) GoldsteinE - 发现了很多，这是其中一个
// https://github.com/ziglang/zig/blob/ce14bc7176f9e441064ffdde2d85e35fd78977f2/lib/std/target.zig#L65
//
// 4) SpencerCDixon - 到目前为止非常喜欢这门语言 :-)
// https://github.com/ziglang/zig/blob/a502c160cd51ce3de80b3be945245b7a91967a85/src/zir.zig#L530
//
// 5) tomkun - 这是另一个枚举方法
// https://github.com/ziglang/zig/blob/4ca1f4ec2e3ae1a08295bc6ed03c235cb7700ab9/src/codegen/aarch64.zig#L24
