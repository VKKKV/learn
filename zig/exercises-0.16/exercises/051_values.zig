//
// 如果你觉得上一个练习已经很深入了，那请坐稳扶好，因为我们即将下降到计算机的“熔岩核心”。
//
// （大声喊道）在这里，比特和字节像炽热稠密的流体一样从内存（RAM）流向 CPU。
// 这种力量是不可思议的。但这一切与我们 Zig 程序中的数据有什么关系呢？让我们回到文本编辑器去一探究竟。
//
// 啊，好多了。现在我们可以看看一些熟悉的 Zig 代码了。
//
// @import() 将导入的代码添加到你自己的代码中。在这种情况下，标准库的代码被添加到你的程序中并与之一起编译。
// 程序运行时，所有这些都将被加载到内存（RAM）中。哦，还有我们命名的 "const std"？那其实是一个结构体！
//
const std = @import("std");

// 还记得我们之前的 RPG Character 结构体吗？结构体实际上只是一种处理内存的非常方便的方式。
// 这些字段（gold、health、experience）都是具有特定大小的值。将它们相加，你就得到了整个结构体的大小。

const Character = struct {
    gold: u32 = 0,
    health: u8 = 100,
    experience: u32 = 0,
};

// 这里我们创建了一个名为 "the_narrator" 的角色，它是 Character 结构体的一个常量（不可变）实例。
// 它作为数据存储在你的程序中，就像指令代码一样，在程序运行时被加载到内存中。
// 该数据在内存中的相对位置是硬编码的，地址和值都不会改变。

const the_narrator = Character{
    .gold = 12,
    .health = 99,
    .experience = 9000,
};

// 这个 "global_wizard" 角色非常相似。该数据的地址不会改变，但数据本身可以改变，
// 因为这是一个 var 而不是 const。

var global_wizard = Character{};

// 函数是位于特定地址的指令代码。Zig 中的函数参数始终是不可变的。
// 它们存储在“栈”（the stack）中。栈是一种数据结构，而“该栈”是为你的程序保留的一块特定内存（RAM）。
// CPU 对从“栈”中添加和删除内容有特殊支持，因此它是一个极其高效的内存存储场所。
//
// 此外，当函数执行时，输入参数通常会被加载到 CPU 核心的寄存器（registers）中。
//
// 这里的 main() 函数没有输入参数，但它会有一个栈条目（称为“栈帧”，frame）。

pub fn main() void {

    // 在这里，"glorp" 角色将被分配在栈上，因为 glorp 的每个实例都是可变的，
    // 因此对于该函数的每次调用都是唯一的。

    var glorp = Character{
        .gold = 30,
    };

    // "reward_xp" 的值很有趣。它是一个不可变的值，所以即使它是局部的，也可以放在全局数据中并在所有调用之间共享。
    // 但由于它是一个很小的值，它也可能只是作为字面值内联到使用它的指令代码中。这取决于编译器。

    const reward_xp: u32 = 200;

    // 现在让我们回到顶部导入的 "std" 结构体。一旦导入，它就是一个普通的 Zig 值，
    // 我们也可以为它的字段和声明分配新名称。"debug" 指向另一个结构体，
    // 而 "print" 是该结构体命名空间内的一个公共函数。
    //
    // 让我们将 std.debug.print 函数分配给一个名为 "print" 的常量，以便我们稍后可以使用这个新名称！

    const print = std.debug.print;

    // 现在让我们来看看在 Zig 中如何分配和指向值。
    //
    // 我们将尝试三种不同的方式来创建一个新名称，以访问我们的 glorp 角色并更改其值之一。
    //
    // "glorp_access1" 的命名（及类型）不符合我们的初衷！我们让 Zig 为另一个 Character 结构体预留了内存。
    // 所以当我们在这里将 glorp 赋值给 glorp_access1 时，我们实际上是在对所有字段进行赋值，
    // 从而创建了一个副本！现在我们有了两个独立的个体。
    //
    // 你不需要修复这个，但请注意程序输出中这个结果与下面另外两个赋值结果的对比！

    var glorp_access1: Character = glorp;
    glorp_access1.gold = 111;
    print("1:{}!. ", .{glorp.gold == glorp_access1.gold});

    // 注意：
    //
    //     如果我们尝试使用 const Character 而不是 var 来执行此操作，
    //     更改 gold 字段将导致编译器错误，因为常量值是不可变的！
    //
    // "glorp_access2" 正是我们想要的。它指向原始 glorp 的地址。
    // 还要记住，对于结构体字段，我们会获得一次隐式解引用，
    // 因此通过 glorp_access2 访问 "gold" 字段看起来就像直接从 glorp 访问它一样。

    var glorp_access2: *Character = &glorp;
    glorp_access2.gold = 222;
    print("2:{}!. ", .{glorp.gold == glorp_access2.gold});

    // "glorp_access3" 很有趣。它也是一个指针，但是它是 const 的。那不是意味着不能更改 gold 的值吗？
    // 不！你可能还记得我们之前的指针实验，常量指针不能更改它“所指的对象”，
    // 但它所指地址的值仍然是可变的！所以我们可以更改它。

    const glorp_access3: *Character = &glorp;
    glorp_access3.gold = 333;
    print("3:{}!. ", .{glorp.gold == glorp_access3.gold});

    // 注意：
    //
    //     如果我们尝试使用 *const Character 指针来执行此操作，那将 *行不通*，
    //     并且我们会得到编译器错误，因为 *值* 变成了不可变的！
    //
    // 继续……
    //
    // 当参数传递给函数时，无论它们在调用函数中是如何声明的，
    // 它们在函数内部始终作为常量传递。
    //
    // 示例：
    // fn foo(arg: u8) void {
    //    arg = 42; // 错误，'arg' 是常量！
    // }
    //
    // fn bar() void {
    //    var arg: u8 = 12;
    //    foo(arg);
    //    ...
    // }
    //
    // 了解了这一点，看看你是否能让 levelUp() 按预期工作——
    // 它应该将指定的数量增加到提供的角色的经验值中。
    //
    print("XP before:{}, ", .{glorp.experience});

    // 修复 1（共 2 个）在这里：
    levelUp(&glorp, reward_xp);

    print("after:{}.\n", .{glorp.experience});
}

// 修复 2（共 2 个）在这里：
fn levelUp(character_access: *Character, xp: u32) void {
    character_access.experience += xp;
}

// 还有更多！
//
// 数据段（编译时分配）和“栈”（运行时分配）并不是程序数据在内存中存储的仅有场所。
// 它们只是最高效的。有时我们直到程序运行时才知道需要多少内存。
// 此外，分配给程序的栈内存大小是有限制的（通常由操作系统设定）。
// 对于这些情况，我们有“堆”（the heap）。
//
// 你根据需要使用尽可能多的堆内存（当然要在物理限制内），但管理它的效率要低得多，
// 因为没有像栈那样的内置 CPU 支持来添加和删除项。
// 此外，根据分配类型的不同，你的程序可能需要执行昂贵的工作来管理堆内存的使用。
// 我们稍后将学习堆分配器（heap allocators）。
//
// 呼！信息量真大。你会很高兴知道，下一个练习将带我们回到学习可以立即使用的 Zig 语言特性，
// 去做更多的事情！
