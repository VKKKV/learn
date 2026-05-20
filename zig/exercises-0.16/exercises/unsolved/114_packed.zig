//
// 我们已经在练习 097、098 和测验 110 中学习了大量关于使用位运算进行位操作的知识。
// 我们已经掌握的技术运行良好，但创建掩码和移动单个位很快就会变得相当繁琐和笨重。
// 如果有一种更好、更方便的方法来控制单个位呢？
//
// 幸运的是，Zig 有一个专门用于此目的的关键字：
//
//     packed
//
// 它本身不执行任何操作，为了释放其潜力（并让我们的程序通过编译），
// 我们必须将其附加到结构体 (struct) 或联合体 (union) 声明中：
//
//     const Foo = packed struct { ... };
//     const Bar = packed union { ... };
//
// 那么，这个关键字到底能做什么呢？
// 要回答这个问题，我们首先必须讨论 *容器布局* (container layouts)。
//
// 普通结构体和联合体使用 `auto` 布局；它不保证它们的大小或它们包含的字段的顺序，
// 两者完全取决于编译器（尽管大小和字段顺序都保证在任何单个编译单元中相同）。
//
// 将 `packed` 关键字附加到容器使其使用 `packed` 布局：
// 突然之间，它所有的字段都紧密地 *打包* (packed) 在一起，中间没有任何填充 (padding)，
// 并且它们的顺序保证与我们源代码中指定的顺序相同。对于结构体，容器的大小保证是其所有字段（位）大小之和。
// 对于联合体，所有字段必须具有完全相同的（位）大小（不允许填充！）；联合体本身
// 也保证正好是这个大小。
//
// 如果你熟悉 C 语言，你可能已经听说过在不同语境下的结构体打包：排列字段以最小化
// 它们之间的对齐填充（或让编译器为你完成）。这 *不是* Zig 的 `packed` 关键字的用途！
//
// 尝试让下面的编译时 (comptime) 断言通过：

const PackedStruct = packed struct {
    a: u2,
    b: u?,
};

comptime {
    assert(@bitSizeOf(PackedStruct) == 6);
}

const PackedUnion = packed union {
    a: bool,
    b: u?,
};

comptime {
    assert(@bitSizeOf(PackedUnion) == 1);
}

// 现在，我们如何利用这些新知识来操作一些位呢？
//
// 正如你可能已经猜到的，`packed` 容器对于表示位标志 (bitflags) 或其他在文件头
// 和网络协议中经常发现的紧密打包的位级值集合非常有用。
//
// 让我们看一个现实生活中的例子：
// The LZ4 compression format (†) specifies a frame format to describe compressed
// data. Each LZ4 frame has a descriptor, and each descriptor contains a 'FLG'
// byte that specifies the contents of its frame:

/// |  BitNb  |  7-6  |   5   |    4     |  3   |    2     |   1    |   0  |
/// | ------- |-------|-------|----------|------|----------|--------|------|
/// |FieldName|Version|B.Indep|B.Checksum|C.Size|C.Checksum|Reserved|DictID|
///
const FLG = packed struct(u8) {
    dict_id: bool,
    reserved: u1 = 0,
    content_checksum: bool,
    content_size: bool,
    block_checksum: bool,
    block_indepencence: bool,
    version: u2,
};

// 等等，`struct` 关键字后面的 `(u8)` 是怎么回事？整数和这一切有什么关系？
// 嗯，这是一个澄清某些事情的好机会：
// 打包结构体 (packed structs) 和打包联合体 (packed unions) 实际上根本不是结构体或联合体……
// 它们只是伪装的整数！出于所有意图和目的，它们的字段只是其底层位范围的便捷名称。为了使
// 它更容易强制执行打包容器的大小要求，Zig 允许我们为它们指定一个 *底层的整数* (backing integer)，
// 就像枚举一样。
//
// 在 `FLG` 的情况下，我们希望我们的结构体正好占用一个字节，因此我们指定 `u8` 为底层整数。
// 使用内建函数 `@bitCast` 在打包容器及其底层整数之间进行转换是安全的。
// LZ4 规范还规定保留位必须始终为零，因此将 `0` 设置为 `reserved` 的默认值是很好的做法。
//
// 打包结构体的字段从其底层整数的最低有效位 (LSB) 开始，到其最高有效位 (MSB) 结束。
// 无论我们的目标是大端序还是小端序，情况都是如此。
//
// 尝试消除下面的投诉：

const Bits = packed struct(u4) {
    a: u1 = 0,
    b: u1 = 0,
    c: u1 = 0,
    d: u1 = 0,
};

pub fn main() void {
    {
        const expected: Bits = @bitCast(@as(u4, 0b1000));
        const my_bits: Bits = .{};
        if (my_bits != expected) complain(my_bits, expected, @src());
    }

    {
        const expected: Bits = @bitCast(@as(u4, 0b0001));
        const my_bits: Bits = .{};
        if (my_bits != expected) complain(my_bits, expected, @src());
    }

    {
        const expected: Bits = @bitCast(@as(u4, 0b0010));
        const my_bits: Bits = .{};
        if (my_bits != expected) complain(my_bits, expected, @src());
    }

    {
        const expected: Bits = @bitCast(@as(u4, 0b0011));
        const my_bits: Bits = .{};
        if (my_bits != expected) complain(my_bits, expected, @src());
    }

    {
        const expected: Bits = @bitCast(@as(u4, 0b1101));
        const my_bits: Bits = .{};
        if (my_bits != expected) complain(my_bits, expected, @src());
    }
}

// 正如我们所看到的，相等性比较 (`==` 和 `!=`) 适用于打包结构体。
// 它们也适用于打包联合体。然而，由于打包容器不是自然排序的，我们不能在它们上面使用
// 任何其他比较运算符。
//
// 在 `switch` 语句中也可以使用打包容器，我们将在下一个练习中介绍！
//
// 由于打包容器对其内存布局做出了非常强的保证，只有少数几种类型有资格成为其中的一部分。
// 以下类型允许作为字段类型：
//
// - 整数 (integers)
// - 浮点数 (floats)
// - bool
// - void
// - 具有显式底层整数的枚举
// - 打包联合体 (packed unions)
// - 打包结构体 (packed structs)
//

const std = @import("std");
const assert = std.debug.assert;

fn complain(my_bits: Bits, expected: Bits, src_loc: std.builtin.SourceLocation) void {
    std.debug.print(
        "That's not quite right! You've got 0b{b:0>4}, but we want 0b{b:0>4} in line {d}.\n",
        .{ @as(u4, @bitCast(my_bits)), @as(u4, @bitCast(expected)), src_loc.line },
    );
}

// (†) https://github.com/lz4/lz4/blob/5c4c1fb2354133e1f3b087a341576985f8114bd5/doc/lz4_Frame_format.md#frame-descriptor
