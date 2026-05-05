//
// 我们能够通过使用切片来断言特定长度，从而从多项指针中获取可打印的字符串。
//
// 但是，在强制转换中“丢失”哨兵后，我们还能“回到”哨兵终止的指针吗？
//
// 是的，我们可以。Zig 的内置函数 @ptrCast() 可以做到这一点。看看它的签名：
//
//     @ptrCast(value: anytype) anytype
//
// 看看你是否能用它来解决同样的多项指针问题，但不需要长度！
//
const print = @import("std").debug.print;

pub fn main() void {
    // 同样，我们将哨兵终止的字符串强制转换为了多项指针，它既没有长度也没有哨兵。
    const data: [*]const u8 = "Weird Data!";

    // 请将 'data' 转换为 'printable'：
    const printable: [*:0]const u8 = @ptrCast(data);

    print("{s}\n", .{printable});
}
