// TODO
// 你也可以在函数参数前加上 'comptime'，以强制传递给函数的参数必须在编译时已知。
// 实际上我们一直在使用这样的函数，即 std.debug.print()：
//
//     fn print(comptime fmt: []const u8, args: anytype) void
//
// 注意格式化字符串参数 'fmt' 被标记为 'comptime'。这样做的一个显著好处是，
// 可以在编译时检查格式化字符串的错误，而不是在运行时崩溃。
//
// （实际的格式化是由 std.Io.Writer.print() 完成的，它包含一个完全在编译时运行的完整格式化字符串解析器！）
//
const print = @import("std").debug.print;

// 这个结构体是一个模型船的模型。我们可以将其转换为我们想要的任何比例：
// 1:2 是半尺寸，1:32 比实物小 32 倍，依此类推。
const Schooner = struct {
    name: []const u8,
    scale: u32 = 1,
    hull_length: u32 = 143,
    bowsprit_length: u32 = 34,
    mainmast_height: u32 = 95,

    fn scaleMe(self: *Schooner, comptime scale: u32) void {
        comptime var my_scale = scale;

        // 我们在这里做了一些很酷的事情：我们预见到了意外尝试创建 1:0 比例的可能性。
        // 我们并没有让这在运行时导致除以零错误，而是将其转换为了编译错误。
        //
        // 在大多数情况下，这可能是正确的解决方案。但我们的模型船模型程序非常随意，
        // 我们只想让它“明白我的意思”并继续工作。
        //
        // 请更改此设置，使 0 比例改为 1。
        if (my_scale == 1) @compileError("Scale 1:0 is not valid!");

        self.scale = my_scale;
        self.hull_length /= my_scale;
        self.bowsprit_length /= my_scale;
        self.mainmast_height /= my_scale;
    }

    fn printMe(self: Schooner) void {
        print("{s} (1:{}, {} x {})\n", .{
            self.name,
            self.scale,
            self.hull_length,
            self.mainmast_height,
        });
    }
};

pub fn main() void {
    var whale = Schooner{ .name = "Whale" };
    var shark = Schooner{ .name = "Shark" };
    var minnow = Schooner{ .name = "Minnow" };

    // 嘿，我们不能直接将这个运行时变量作为参数传递给 scaleMe() 方法。什么样的方法能让我们这样做呢？
    var scale: u32 = undefined;

    scale = 32; // 1:32 比例

    minnow.scaleMe(scale);
    minnow.printMe();

    scale -= 16; // 1:16 比例

    shark.scaleMe(scale);
    shark.printMe();

    scale -= 16; // 1:0 比例（哎呀，但不要修复这个！）

    whale.scaleMe(scale);
    whale.printMe();
}
//
// 深入了解：
//
// 如果你真的尝试建造一个 1:0 比例的模型会发生什么？
//
//    A) 你已经完成了！
//    B) 你会遭受精神上的除以零错误。
//    C) 你会制造出一个奇点并毁灭地球。
//
// 那么 0:1 比例的模型呢？
//
//    A) 你已经完成了！
//    B) 你会小心翼翼地把“无”排列成原本“无”的形状，只是无限大。
//    C) 你会制造出一个奇点并毁灭地球。
//
// 答案可以在 Ziglings 包装盒的背面找到。
