//
// 哨兵值（sentinel value）指示数据的结束。让我们想象一个由小写字母组成的序列，
// 其中大写字母 'S' 是哨兵，指示序列的结束：
//
//     abcdefS
//
// 如果我们的序列也允许大写字母，那么 'S' 将是一个糟糕的哨兵，因为它不能再作为序列中的常规值了：
//
//     abcdQRST
//          ^-- 哎呀！序列中的最后一个字母是 R！
//
// 指示字符串结束的一个流行选择是值 0。ASCII 和 Unicode 将其称为“空字符”（Null Character）。
//
// Zig 支持哨兵终止的数组、切片和指针：
//
//     const a: [4:0]u32       =  [4:0]u32{1, 2, 3, 4};
//     const b: [:0]const u32  = &[4:0]u32{1, 2, 3, 4};
//     const c: [*:0]const u32 = &[4:0]u32{1, 2, 3, 4};
//
// 数组 'a' 存储了 5 个 u32 值，其中最后一个是 0。
// 然而，编译器会为你处理这个管理细节。你可以将 'a' 视为只有 4 个项目的普通数组。
//
// 切片 'b' 仅允许指向以零终止的数组，但在其他方面的运作方式与普通切片完全相同。
//
// 指针 'c' 与我们在练习 054 中学到的多项指针完全一样，但它保证以 0 结尾。
// 由于这一保证，我们可以在不知道其长度的情况下安全地找到该多项指针的末尾。
// （对于常规的多项指针，我们“无法”做到这一点！）。
//
// 重要提示：哨兵值必须与被终止的数据具有相同的类型！
//
const print = @import("std").debug.print;
const sentinel = @import("std").meta.sentinel;

pub fn main() void {
    // 这是一个以零终止的 u32 值数组：
    var nums = [_:0]u32{ 1, 2, 3, 4, 5, 6 };

    // 这是一个以零终止的多项指针：
    const ptr: [*:0]u32 = &nums;

    // 为了好玩，让我们用哨兵值 0 替换位置 3 的值。这看起来有点调皮。
    nums[3] = 0;

    // 所以现在我们有一个以零终止的数组和一个多项指针，它们引用相同的数据：
    // 一个既以哨兵值结尾又“包含”哨兵值的数字序列。
    //
    // 尝试遍历并打印这两个值，应该能展示它们的相似点和不同点。
    //
    // （结果是，数组会完整打印，包括中间的哨兵 0。而多项指针会在遇到第一个哨兵值时停止。）
    printSequence(nums);
    printSequence(ptr);

    print("\n", .{});
}

// 这是我们的泛型序列打印函数。它已接近完成，但还有几处缺失。请修复它们！
fn printSequence(my_seq: anytype) void {
    const my_typeinfo = @typeInfo(@TypeOf(my_seq));

    // my_typeinfo 中包含的 TypeInfo 是一个联合体（union）。
    // 我们根据传入 my_seq 的类型，使用 switch 来处理打印 Array 或 Pointer 字段：
    switch (my_typeinfo) {
        .array => {
            print("Array:", .{});

            // 遍历 my_seq 中的项目。
            for (my_seq) |s| {
                print("{}", .{s});
            }
        },
        .pointer => {
            // 看看这个——它非常酷：
            const my_sentinel = sentinel(@TypeOf(my_seq));
            print("Many-item pointer:", .{});

            // 遍历 my_seq 中的项目，直到遇到哨兵值。
            var i: usize = 0;
            while (my_seq[i] != my_sentinel) {
                print("{}", .{my_seq[i]});
                i += 1;
            }
        },
        else => unreachable,
    }
    print(". ", .{});
}
