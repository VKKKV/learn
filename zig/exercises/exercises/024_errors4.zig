//
// 使用 `catch` 将错误替换为默认值有点简单粗暴，因为无论错误是什么，结果都一样。
//
// Catch 允许我们以这种形式捕获错误值并执行额外的操作：
//
//     canFail() catch |err| {
//         if (err == FishError.TunaMalfunction) {
//             ...
//         }
//     };
//
const std = @import("std");

const MyNumberError = error{
    TooSmall,
    TooBig,
};

pub fn main() void {
    // 下面的 "catch 0" 是处理 makeJustRight() 返回的错误联合的一个临时技巧（目前而言）。
    const a: u32 = makeJustRight(44) catch 0;
    const b: u32 = makeJustRight(14) catch 0;
    const c: u32 = makeJustRight(4) catch 0;

    std.debug.print("a={}, b={}, c={}\n", .{ a, b, c });
}

// 在这个愚蠢的例子中，我们将使数字变得“恰到好处”的责任分摊到了四 (!) 个函数中：
//
//     makeJustRight()   调用 fixTooBig()，无法修复任何错误。
//     fixTooBig()       调用 fixTooSmall()，修复 TooBig 错误。
//     fixTooSmall()     调用 detectProblems()，修复 TooSmall 错误。
//     detectProblems()  返回数字或错误。
//
fn makeJustRight(n: u32) MyNumberError!u32 {
    return fixTooBig(n) catch |err| {
        return err;
    };
}

fn fixTooBig(n: u32) MyNumberError!u32 {
    return fixTooSmall(n) catch |err| {
        if (err == MyNumberError.TooBig) {
            return 20;
        }

        return err;
    };
}

fn fixTooSmall(n: u32) MyNumberError!u32 {
    // 噢天哪，这里缺失了很多！但别担心，它几乎与上面的 fixTooBig() 相同。
    //
    // 如果我们得到 TooSmall 错误，我们应该返回 10。
    // 如果我们得到任何其他错误，我们应该返回该错误。
    // 否则，我们返回 u32 数字。
    return detectProblems(n) catch |err| {
       if (err == MyNumberError.TooSmall) {
           return 10;
       }
       return err;
    };
}

fn detectProblems(n: u32) MyNumberError!u32 {
    if (n < 10) return MyNumberError.TooSmall;
    if (n > 20) return MyNumberError.TooBig;
    return n;
}
