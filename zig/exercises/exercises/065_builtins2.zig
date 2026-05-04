//
// Zig 拥有用于数学运算的内置函数，例如...
//
//      @sqrt        @sin           @cos
//      @exp         @log           @floor
//
// ...以及大量的类型转换操作，例如...
//
//      @as          @errorFromInt  @floatFromInt
//      @ptrFromInt  @intFromPtr    @intFromEnum
//
// 在下雨天花点时间浏览一下 Zig 官方文档中完整的内置函数列表，将是一个不错的选择。
// 其中包含一些非常酷的功能。去看看 @call、@compileLog、@embedFile 和 @src 吧！
//
//                            ...
//
// 现在，我们将通过探索 Zig 众多自省能力中的“三个”，来完成对内置函数的考察：
//
// 1. @This() type
//
// 返回函数调用所在的、最内层的结构体（struct）、枚举（enum）或联合体（union）。
//
// 2. @typeInfo(comptime T: type) @import("std").builtin.Type
//
// 返回关于数据结构中任何类型的信息，所包含的信息将取决于你正在检查的类型。
//
// 3. @TypeOf(...) type
//
// 返回所有输入参数的共同类型（每个参数可以是任何表达式）。
// 该类型使用与编译器在推断类型时相同的“同级类型解析”（peer type resolution）过程来确定。
//
// （注意到这两个返回类型的函数是以大写字母开头的吗？这是 Zig 中的标准命名惯例。）
//
const print = @import("std").debug.print;

const Narcissus = struct {
    me: *Narcissus = undefined,
    myself: *Narcissus = undefined,
    echo: void = undefined, // 哎，可怜的 Echo！

    fn fetchTheMostBeautifulType() type {
        return @This();
    }
};

pub fn main() void {
    var narcissus: Narcissus = Narcissus{};

    // 哎呀！我们不能让 'me' 和 'myself' 字段保持未定义状态。请在这里设置它们：
    narcissus.me = &narcissus;
    narcissus.??? = ???;

    // 这从三个独立的引用中确定了一个“同级类型”（peer type）（它们碰巧都是同一个对象）。
    const Type1 = @TypeOf(narcissus, narcissus.me.*, narcissus.myself.*);

    // 天哪，我们在调用这个函数时似乎做错了什么。我们把它当作方法来调用，如果它有一个 self 参数的话是可以工作的。
    // 但它没有。（见上文。）
    //
    // 这个修复非常微妙，但却大不相同！
    const Type2 = narcissus.fetchTheMostBeautifulType();

    // 现在我们打印一段关于纳西瑟斯（Narcissus）的简洁陈述。
    print("A {s} loves all {s}es. ", .{
        maximumNarcissism(Type1),
        maximumNarcissism(Type2),
    });

    //   当他凝视着他习以为常注视的水面时，他最后的遗言是：
    //       “哎，我亲爱的男孩，徒劳无功！”
    //   那个地方回响着他的每一句话。
    //   他喊道：
    //            “永别了。”
    //   Echo 也呼喊道：
    //                   “永别了！”
    //
    //     --奥维德，《变形记》
    //       伊恩·约翰斯顿 译

    print("He has room in his heart for:", .{});

    // 一个 StructFields 数组
    const fields = @typeInfo(Narcissus).@"struct".fields;

    // 'fields' 是 StructField 的一个切片。这是声明：
    //
    //     pub const StructField = struct {
    //         name: [:0]const u8,
    //         type: type,
    //         default_value_ptr: ?*const anyopaque,
    //         is_comptime: bool,
    //         alignment: comptime_int,
    //
    //         defaultValue() ?sf.type  // 从 `default_value_ptr` 加载字段默认值的函数
    //     };
    //
    // 请完成这些 'if' 语句，以便当字段类型为 'void'（这是一种不占任何空间的零比特类型！）时，不打印字段名称：
    if (fields[0].??? != void) {
        print(" {s}", .{fields[0].name});
    }

    if (fields[1].??? != void) {
        print(" {s}", .{fields[1].name});
    }

    if (fields[2].??? != void) {
        print(" {s}", .{fields[2].name});
    }

    // 讨厌，看看上面所有那些重复的代码！我不知道你是怎么想的，但它让我感到心痒难耐。
    //
    // 哎，我们不能在这里使用常规的 'for' 循环，因为 'fields' 只能在编译时求值。
    // 看起来我们早就该学习这个 "comptime" 的东西了，不是吗？别担心，我们会讲到的。

    print(".\n", .{});
}

// 注意：本练习最初不包含下面的函数。在 Zig 0.10.0 之后，`@typeName` 开始在返回的类型名称前加上源文件名。
// 例如，"Narcissus" 变成了 "065_builtins2.Narcissus"。
//
// 为了解决这个问题，我们添加了这个函数来从类型名称的前面剥离文件名。
// （它返回从 "." 之后开始的类型名称切片。）
//
// 我们将在练习 070 中再次见到 @typeName。现在，你可以看到它接受一个类型（Type）并返回一个 u8 “字符串”。
fn maximumNarcissism(myType: type) []const u8 {
    const find = @import("std").mem.find;

    // 将 "065_builtins2.Narcissus" 转换为 "Narcissus"
    const name = @typeName(myType);
    return name[find(u8, name, ".").? + 1 ..];
}
