//
// 我们已经在练习 030、031 和 108 中学习了 switch 语句。
// 它们也适用于打包容器：

const S = packed struct(u2) {
    a: bool,
    b: i1,
};

// 尝试在不添加 `else` 分支的情况下使其通过编译！

comptime {
    const s: S = .{ .a = true, .b = -1 };
    switch (s) {
        .{ .a = true, .b = -1 } => {}, // 好！
        .{ .a = true, .b = ??? },
        .{ .a = ???, .b = 0 },
        .{ .a = ???, .b = ??? },
        => @compileError("我们不想落到这里！"),
    }
}

// 正如我们所看到的，对打包结构体进行 switch 相当简单。
// 然而，在对打包联合体进行 switch 时，我们会意识到打包联合体永远不会跟踪其活动标签，
// 甚至在调试模式下也是如此！这意味着打包联合体仅通过它们的位模式进行比较
//（同样，就像整数一样）。

const U = packed union(u2) {
    a: u2,
    b: i2,
};

// 找到并移除重复的分支！

comptime {
    const u: U = .{ .a = 3 };
    switch (u) {
        .{ .a = 3 } => {}, // 好！
        .{ .a = 2 },
        .{ .a = 1 },
        .{ .b = -1 },
        .{ .a = 0 },
        => @compileError("我们不想落到这里！"),
    }
}

// 由于打包联合体没有活动标签的概念，访问它们的任何字段始终是合法的。
// 这对于从不同的视角无缝地查看相同的数据非常有用。
//
// 尝试使下面的浮点数变为负数：

/// IEEE 754 半精度浮点数
const Float = packed union(u16) {
    value: f16,
    bits: packed struct(u16) {
        mantissa: u10,
        exponent: u5,
        sign: u1,
    },
};

pub fn main() void {
    // 提醒：如果浮点数的符号位被设置，该数字就是负数！

    var number: Float = .{ .value = 2.34 };
    number.bits.??? = ???;
    if (number.value != -2.34) {
        std.debug.print("使其变为负数！\n", .{});
    }
}

// 这结束了我们对打包容器的介绍。下次当你需要控制单个位时，请记住它们是一个强大的替代方案！
//

const std = @import("std");
