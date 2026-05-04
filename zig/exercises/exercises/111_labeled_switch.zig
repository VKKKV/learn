//
// 你已经在练习 011, 012, 013 和 014 中听说过 while 循环。
// 你也在练习 030 和 31 中听说过 switch 表达式。
// 你还在练习 063 中见过了如何使用标签 (labels)。
//
// 通过将 while 循环和 switch 语句与 continue 及 break 语句结合使用，
// 可以创建非常简洁状态机 (State Machines)。
//
// 其中一个例子如下：
//
//      pub fn main() void {
//          var op: u8 = 1;
//          while (true) {
//              switch (op) {
//                  1 => { op = 2; continue; },
//                  2 => { op = 3; continue; },
//                  3 => return,
//                  else => {},
//              }
//              break;
//          }
//          std.debug.print("This statement cannot be reached\n", .{});
//      }
//
// 通过结合我们目前所学的所有知识，我们现在可以开始学习带标签的 switch。
//
// 带标签的 switch 是一些额外的语法糖，它带有各种
// 好处 (性能提升)。不相信我？请直接查看源码：https://github.com/ziglang/zig/pull/21367
//
// 这里是以前面的摘录为例，改用带标签的 switch 实现：
//
//      pub fn main() void {
//          foo: switch (@as(u8, 1)) {
//              1 => continue :foo 2,
//              2 => continue :foo 3,
//              3 => return,
//              else => {},
//          }
//          std.debug.print("This statement cannot be reached\n", .{});
//      }
//
// 第二种情况的执行流程是：
//  1. switch 以值 '1' 开始；
//  2. switch 评估为分支 '1'，该分支反过来使用 continue 语句
//     重新评估带标签的 switch，现在提供值 '2'；
//  3. 在分支 '2' 中，我们重复与分支 '1' 相同的模式，
//     但现在要评估的值是 '3'；
//  4. 最后我们到达分支 '3'，在这里我们从整个函数返回，
//     因此 debug 语句永远不会执行。
//  5. 在这个例子中，由于输入没有清晰、详尽的模式，本质上可以是任何 'u8' 整数，
//     我们需要使用 'else => {}' 分支作为默认情况来处理所有未显式覆盖的情况。
//
//
const std = @import("std");

const PullRequestState = enum(u8) {
    Draft,
    InReview,
    Approved,
    Rejected,
    Merged,
};

pub fn main() void {
    // 哦不，你的拉取请求 (pull request) 一直被拒绝，
    // 你会如何修复它？
    pr: switch (PullRequestState.Draft) {
        PullRequestState.Draft => continue :pr PullRequestState.InReview,
        PullRequestState.InReview => continue :pr PullRequestState.Rejected,
        PullRequestState.Approved => continue :pr PullRequestState.Merged,
        PullRequestState.Rejected => {
            std.debug.print("The pull request has been rejected.\n", .{});
            return;
        },
        PullRequestState.Merged => break, // 你知道该中断 (break) 到哪里吗？
    }
    std.debug.print("The pull request has been merged.\n", .{});
}
