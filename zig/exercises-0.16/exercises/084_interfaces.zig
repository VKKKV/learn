//
// 还记得我们在练习 55 和 56 中用联合体（unions）构建的蚂蚁和蜜蜂模拟器吗？
// 在那里，我们证明了联合体允许我们以统一的方式处理不同的数据类型。
//
// 一个很酷的特性是使用有标签联合（tagged unions）通过 switch 创建一个单一函数来打印蚂蚁“或”蜜蜂的状态：
//
//   switch (insect) {
//      .still_alive => ...      // (打印蚂蚁信息)
//      .flowers_visited => ...  // (打印蜜蜂信息)
//   }
//
// 好吧，那个模拟器一直运行得很好，直到虚拟花园里出现了一种新昆虫——蚱蜢！
//
// Zoraptera 博士开始在程序中添加蚱蜢的代码，但随后她发出一声愤怒的嘶嘶声，离开了键盘。
// 她意识到，当模拟规模扩大到数百种不同的昆虫时，将每种昆虫的代码放在一个地方，
// 而打印每种昆虫的代码放在另一个地方，维护起来会变得令人很不愉快。
//
// 幸好，Zig 有另一个我们可以使用的编译时特性来摆脱这种困境，叫做 'inline else'。
//
// 我们可以替换这些冗余代码：
//
//   switch (thing) {
//       .a => |a| special(a),
//       .b => |b| normal(b),
//       .c => |c| normal(c),
//       .d => |d| normal(d),
//       .e => |e| normal(e),
//       ...
//   }
//
// 替换为：
//
//   switch (thing) {
//       .a => |a| special(a),
//       inline else => |t| normal(t),
//   }
//
// 我们可以对某些情况进行特殊处理，然后 Zig 会为我们处理剩余的匹配项。
//
// 有了这个特性，你决定创建一个带有统一 'print()' 函数的 Insect 联合体。
// 所有的昆虫都可以负责打印它们自己。这样 Zoraptera 博士就可以冷静下来，不再啃家具了。
//
const std = @import("std");

const Ant = struct {
    still_alive: bool,

    pub fn print(self: Ant) void {
        std.debug.print("Ant is {s}.\n", .{if (self.still_alive) "alive" else "dead"});
    }
};

const Bee = struct {
    flowers_visited: u16,

    pub fn print(self: Bee) void {
        std.debug.print("Bee visited {} flowers.\n", .{self.flowers_visited});
    }
};

// 这是新的蚱蜢。注意我们也为每种昆虫添加了 print 方法。
const Grasshopper = struct {
    distance_hopped: u16,

    pub fn print(self: Grasshopper) void {
        std.debug.print("Grasshopper hopped {} meters.\n", .{self.distance_hopped});
    }
};

const Insect = union(enum) {
    ant: Ant,
    bee: Bee,
    grasshopper: Grasshopper,

    // 得益于 'inline else'，我们可以将这个 print() 视为接口方法。
    // 该联合体中任何具有 print() 方法的成员都可以被外部代码统一处理，
    // 而无需了解任何其他细节。真酷！
    pub fn print(self: Insect) void {
        switch (self) {
            inline else => |case| return case.print(),
        }
    }
};

pub fn main() !void {
    const my_insects = [_]Insect{
        Insect{ .ant = Ant{ .still_alive = true } },
        Insect{ .bee = Bee{ .flowers_visited = 17 } },
        Insect{ .grasshopper = Grasshopper{ .distance_hopped = 32 } },
    };

    std.debug.print("=== Doctor Zoraptera's Insect Report ===\n", .{});
    for (my_insects) |insect| {
        // 快完成了！我们想在这里通过一次方法调用来 print() 每种昆虫。
        insect.print();
    }
}

// 我们在上面的 Insect 联合体中的 print() 方法展示了与面向对象中抽象数据类型概念非常相似的东西。
// 也就是说，Insect 类型不包含底层数据，且 print() 函数实际上并不执行打印操作。
//
// 接口的意义在于支持泛型编程（generic programming）：将不同的事物视作相同事物的能力，
// 以减少凌乱感和概念复杂性。
//
// 《昆虫日报》不需要担心报告中包含“哪些”昆虫——它们通过接口都以相同的方式打印！
//
// Zoraptera 博士非常喜欢它。
