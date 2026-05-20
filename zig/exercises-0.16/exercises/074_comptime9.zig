const std = @import("std");
const print = std.debug.print;

// 我们要（滥）用 Zig 的力量来制造动物杂交生物！你觉得鳄鱼鼠（GatorMouse）会长什么样？呃。
//
// 让我们试一试鼠驼羊（MouseLlama）吧。
//
// 我们将编写一个在编译时运行的函数，它接受一个描述所需生物的短代码。
// 鼠（Mouse）用 "m" 表示，驼羊（Llama）用 "lm" 表示。那么，鼠驼羊杂交生物将由 "mlm" 表示。

const Animal = enum {
    Mouse,
    Llama,
    Gator,
};

// makeCreature 接受组成杂交生物的动物数量（这样我们就知道需要多大的围栏）和一个格式化字符串，
// 比如 MouseLlama 的 "mlm"。
fn makeCreature(comptime count: usize, comptime fmt: []const u8) [count]Animal {

    // 由于并非每种动物都由单个字符表示，我们需要在进行过程中跟踪状态。
    // 例如，如果我们看到一个 "m"，那是一只新老鼠还是驼羊的结尾？
    const State = enum {
        start, // 准备开始一种新动物。
        l, // 这意味着我们见过 "l" 了，所以如果我们看到 "m"，我们就知道这是一只驼羊。
    };
    comptime var state = State.start;

    // 我们返回一个代表该生物的动物数组。（这就是为什么我们真的需要 'count' 参数。数组需要一个大小。）
    comptime var animals: [count]Animal = .{undefined} ** count;
    comptime var next_animal: usize = 0;

    inline for (fmt) |char| {

        // 如果你需要调试任何变量，这是一个添加 @compileLog() 调用的好地方...（看完 main() 后再回到这里。）

        switch (state) {
            .start => switch (char) {
                // 我们见到了驼羊的开头。
                'l' => state = .l,

                // 老鼠比较小。一个 "m" 就是一只完整的老鼠。
                'm' => {
                    animals[next_animal] = .Mouse;
                    next_animal += 1;
                },

                // @compileError 允许我们在出错时立即停止构建。它类似于 @compileLog，但它打印一条消息而不是检查值。
                //
                // 你认为鳄鱼（Gators）会怎样？它们是与其他动物结合，还是这是一个错误？
                'g' => @compileError("Gators don't exist!"),

                else => @compileError(std.fmt.comptimePrint("No animal starts with '{c}'!", .{char})),
            },

            .l => switch (char) {
                // 我们见到了驼羊的结尾。
                'm' => {
                    animals[next_animal] = .Llama;
                    next_animal += 1;
                    // 这里缺少了一些东西。当我们完成一只驼羊后，我们需要准备好“重新开始”一种新动物...
                    state = .start;
                },

                else => @compileError("Only llamas start with 'l'!"),
            },
        }
    }

    if (state != .start) {
        @compileError("Oh no, an incomplete llama!");
    }
    if (next_animal != count) {
        @compileError("Creature is missing an animal (format string too short).");
    }

    return animals;
}

pub fn main() void {
    // 一旦你修复了上面的 ??? 标记，这个 makeCreature 调用仍然只有在你将其移出 main 时才会成功，这样它就会在编译时运行。
    //
    // 如果调用在这里，Zig 将尝试在运行时制造该生物，你会得到一个有趣的错误。
    //
    // 你可能认为状态搞混了，但如果你使用 @compileLog 检查 makeCreature 中的一些变量，你会看到
    // Zig 正试图将编译时（comptime）值与 "[runtime value]" 进行比较，这永远不会匹配。
    //
    // 你可以通过在 makeCreature 中的两个变量前添加 "comptime" 来解决这个问题...
    const creature = makeCreature(2, "mlm");

    for (creature) |animal| {
        // @tagName 给了我们一个字符串，表示我们拥有枚举的哪个变体。这让我们可以打印动物的名字而不需要在这里重复它们。
        print("{s}", .{@tagName(animal)});
    }
    print(" joins the crew!", .{});
}
