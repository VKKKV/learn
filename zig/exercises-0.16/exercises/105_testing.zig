//
// Zig 的一个大优点是集成了自己的测试系统。这使得测试驱动开发 (TDD)
// 的理念能够得到完美实现。Zig 甚至比其他语言更进一步，
// 测试可以直接包含在源文件中。
//
// 这有几个优点。一方面，将一切都放在一个文件中更加清晰，
// 无论是源代码还是相关的测试代码。另一方面，第三方理解一个函数
// 究竟应该做什么也要容易得多，因为他们只需查看源码内部的测试并进行对比。
//
// 特别是如果你想了解 Zig 的标准库是如何工作的，这种方法非常有用。
// 此外，如果你想向 Zig 社区报告错误，通过包含测试的小例子来阐明错误
// 是非常实用的。
//
// 因此，在本练习中，我们将处理 Zig 中测试的基础知识。基本上，
// 测试的工作方式如下：你向函数传递某些参数，并获得一个返回结果。
// 然后将其与“预期的” (EXPECTED) 值进行比较。如果两个值匹配，则测试通过，
// 否则会显示错误消息。
//
//          testing.expect(foo(param1, param2) == expected);
//
// 也可以进行其他比较，可以引发偏差或错误，这些必须导致函数的
// 适当行为，以便测试通过。
//
// 测试可以通过 Zig 构建系统运行，也可以使用 "zig test xyz.zig" 直接应用于单个模块。
//
// 两者都可以通过脚本驱动自动执行测试，例如在检入 Git 仓库之后。
// 我们在 Ziglings 也在广泛使用这一点。
//
const std = @import("std");
const testing = std.testing;

// 这是一个简单的函数，它根据传递的参数计算总和并返回。
fn add(a: f16, b: f16) f16 {
    return a + b;
}

// 相关的测试。它总是以关键字 "test" 开头，后跟对测试任务的描述。
// 随后是大括号中的测试用例。
test "add" {

    // 第一个测试检查 '41' 和 '1' 的和是否为 '42'，这是正确的。
    try testing.expect(add(41, 1) == 42);

    // 执行此测试的另一种方式如下：
    try testing.expectEqual(42, add(41, 1));

    // 这一次是加一个负数的测试：
    try testing.expect(add(5, -4) == 1);

    // 还有一个浮点运算：
    try testing.expect(add(1.5, 1.5) == 3);
}

// 另一个简单的函数，返回两个参数相减的结果。
fn sub(a: f16, b: f16) f16 {
    return a - b;
}

// 相应的测试与前一个没有太大区别。除了它包含一个你需要纠正的错误。
test "sub" {
    try testing.expect(sub(10, 5) == 6);

    try testing.expect(sub(3, 1.5) == 1.5);
}

// 此函数用分子除以分母。这里重要的是分母不能为零。
// 会对此进行检查，如果发生这种情况，将返回一个错误。
fn divide(a: f16, b: f16) !f16 {
    if (b == 0) return error.DivisionByZero;
    return a / b;
}

test "divide" {
    try testing.expect(divide(2, 2) catch unreachable == 1);
    try testing.expect(divide(-1, -1) catch unreachable == 1);
    try testing.expect(divide(10, 2) catch unreachable == 5);
    try testing.expect(divide(1, 3) catch unreachable == 0.3333333333333333);

    // 现在我们测试如果我们将零作为分母传递，函数是否返回错误。
    // 但是需要测试哪个错误？
    try testing.expectError(error.DivisionByZero, divide(15, 0));
}
