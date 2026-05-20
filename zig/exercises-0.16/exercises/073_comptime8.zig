//
// 事实上，你可以在任何表达式前面加上 'comptime' 来强制它在编译时运行。
//
// 执行一个函数：
//
//     comptime llama();
//
// 获取一个值：
//
//     bar = comptime baz();
//
// 执行整个块：
//
//     comptime {
//         bar = baz + biff();
//         llama(bar);
//     }
//
// 从块中获取一个值：
//
//     var llama = comptime bar: {
//         const baz = biff() + bonk();
//         break :bar baz;
//     }
//
const print = @import("std").debug.print;

const llama_count = 5;
const llamas = [llama_count]u32{ 5, 10, 15, 20, 25 };

pub fn main() void {
    // 我们本来想获取最后一只驼羊（llama）。请修复这个简单的错误，使断言（assertion）不再失败。
    const my_llama = getLlama(4);

    print("My llama value is {}.\n", .{my_llama});
}

fn getLlama(comptime i: usize) u32 {
    // 我们在这个函数的顶部放置了一个守卫断言 assert() 以防止出错。这里的 'comptime' 关键字意味着错误将在我们编译时被捕获！
    //
    // 如果没有 'comptime'，这仍然可以工作，但断言会在运行时因“恐慌”（PANIC）而失败，那就不太妙了。
    //
    // 不幸的是，我们现在会得到一个错误，因为 'i' 参数需要保证在编译时已知。
    // 你对上面的 'i' 参数做些什么来做到这一点呢？
    comptime assert(i < llama_count);

    return llamas[i];
}

// 有趣的事实：这个 assert() 函数与 Zig 标准库中的 std.debug.assert() 完全相同。
fn assert(ok: bool) void {
    if (!ok) unreachable;
}
//
// 额外有趣的事实：我不小心在这个练习中把所有出现的 'foo' 都替换成了 'llama'（驼羊），而且我一点也不后悔！
