//
// 我们已经看到 Zig 隐式地在编译时执行了一些求值。但有时你会想要显式地请求编译时求值。为此，我们有一个新的关键字：
//
//  .     .   .      o       .          .       *  . .     .
//    .  *  |     .    .            .   .     .   .     * .    .
//        --o--            comptime        *    |      ..    .
//     *    |       *  .        .    .   .    --*--  .     *  .
//  .     .    .    .   . . .      .        .   |   .    .  .
// （ASCII 艺术，描绘了繁星点点的夜空，"comptime" 如同一颗冉冉升起的明星）
//
// 当放在变量声明之前时，'comptime' 保证该变量的每一次使用都将在编译时执行。
//
// 作为一个简单的例子，比较这两条语句：
//
//    var bar1 = 5;            // 错误！
//    comptime var bar2 = 5;   // 可以！
//
// 第一条语句会报错，因为 Zig 假设可变标识符（使用 'var' 声明）将在运行时使用，
// 而我们还没有分配运行时类型（如 u8 或 f32）。在运行时尝试使用大小未定的 comptime_int
// 是一种“内存犯罪”，你“已被逮捕”。
//
// 第二条语句是可以的，因为我们告诉了 Zig 'bar2' 是一个编译时变量。Zig 会帮助我们确保这是真的，
// 并在我们出错时告知我们。
//
const print = @import("std").debug.print;

pub fn main() void {
    //
    // 在这个人为设计的例子中，我们决定使用一个变量计数来分配一些数组！但缺少了一些东西...
    //
    comptime var count = 0;

    count += 1;
    const a1: [count]u8 = .{'A'} ** count;

    count += 1;
    const a2: [count]u8 = .{'B'} ** count;

    count += 1;
    const a3: [count]u8 = .{'C'} ** count;

    count += 1;
    const a4: [count]u8 = .{'D'} ** count;

    print("{s} {s} {s} {s}\n", .{ a1, a2, a3, a4 });

    // 内置函数福利！
    //
    // @compileLog() 内置函数就像一个仅在编译时操作的打印语句。Zig 编译器将 @compileLog() 调用视为错误，
    // 因此你会想要临时使用它们来调试编译时逻辑。
    //
    // 尝试取消这一行的注释并把玩一下（复制它，移动它），看看它会做什么：
    //@compileLog("Count at compile time: ", count);
}
