//
//    "我们生活在幽暗的无限海洋中一个名为无知的平静岛屿上，
//     而我们原本就不该远航。"
//
//     摘自 H. P. 洛夫克拉夫特的《克苏鲁的呼唤》
//
// Zig 至少有四种表达“无值”的方式：
//
// * undefined
//
//       var foo: u8 = undefined;
//
//       "undefined" 不应被视为一个值，而是一种告诉编译器你 *尚未* 分配值的方式。
//       任何变量都可以设置为 undefined，但在分配值之前尝试读取它的值 *总是* 一个错误。
//
// * null
//
//       var foo: ?u8 = null;
//
//       "null" 原始值 *就是* 一个意味着“无值”的值。这通常与可选类型一起使用，
//       如上面所示的 ?u8。当 foo 等于 null 时，那不是一个 u8 类型的值。
//       它意味着你已将 foo 分配为 *无值*！
//
// * error
//
//       var foo: MyError!u8 = BadError;
//
//       错误与 null *非常* 相似。它们 *是* 一个值，但它们通常表示你正在寻找的“真实值”不存在。
//       你得到的是一个错误，而不是“无值”。上面的 MyError!u8 示例错误联合类型意味着
//       foo 要么持有 u8 值，要么持有 MyError 错误。
//
// * void
//
//       var foo: void = {};
//
//       "void" 是一个 *类型*，而不是一个值。它是最受欢迎的零比特类型（Zero Bit Types，
//       即那些绝对不占空间且仅具有语义价值的类型）。当编译成可执行代码时，
//       零比特类型根本不生成任何代码。上面的示例显示了一个 void 类型的变量 foo，
//       它被分配了一个空表达式的值。更常见的情况是将 void 作为不返回任何内容的函数的返回类型。
//
// Zig 拥有所有这些表达不同类型“无值”的方式，因为它们各有用处。简而言之：
//
//   * undefined - 还没有值，现在还不能读取
//   * null      - 有一个显式的“无值”值
//   * errors    - 因为出错了所以没有值
//   * void      - 这里永远不会有值
//
// 请为每个 ??? 使用正确的“无值”，使这个程序打印出一段来自《死灵之书》（Necronomicon）的诅咒引语。
// ……如果你敢的话。
//
const std = @import("std");

const Err = error{Cthulhu};

pub fn main() void {
    var first_line1: *const [16]u8 = undefined;
    first_line1 = "That is not dead";

    var first_line2: Err!*const [21]u8 = Err.Cthulhu;
    first_line2 = "which can eternal lie";

    // 注意我们需要使用 "{!s}" 格式来打印错误联合字符串。
    std.debug.print("{s} {!s} / ", .{ first_line1, first_line2 });

    printSecondLine();
}

fn printSecondLine() void {
    var second_line2: ?*const [18]u8 = null;
    second_line2 = "even death may die";

    std.debug.print("And with strange aeons {s}.\n", .{second_line2.?});
}
