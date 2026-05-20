//
// 能够在编译时向函数传递类型，使我们能够生成适用于多种类型的代码。
// 但这并不能帮助我们向函数传递不同类型的“值”（VALUES）。
//
// 为此，我们有了 'anytype' 占位符，它告诉 Zig 在编译时推断参数的实际类型。
//
//     fn foo(thing: anytype) void { ... }
//
// 然后我们可以使用诸如 @TypeOf()、@typeInfo()、@typeName()、@hasDecl() 和 @hasField() 之类的内置函数
// 来确定有关传入类型的更多信息。所有这些逻辑都将完全在编译时执行。
//
const print = @import("std").debug.print;

// 让我们定义三个结构体：Duck（鸭子）、RubberDuck（橡皮鸭）和 Duct（管道）。
// 注意 Duck 和 RubberDuck 都在其命名空间（也称为 "decls"）中声明了 waddle() 和 quack() 方法。

const Duck = struct {
    eggs: u8,
    loudness: u8,
    location_x: i32 = 0,
    location_y: i32 = 0,

    fn waddle(self: *Duck, x: i16, y: i16) void {
        self.location_x += x;
        self.location_y += y;
    }

    fn quack(self: Duck) void {
        if (self.loudness < 4) {
            print("\"Quack.\" ", .{});
        } else {
            print("\"QUACK!\" ", .{});
        }
    }
};

const RubberDuck = struct {
    in_bath: bool = false,
    location_x: i32 = 0,
    location_y: i32 = 0,

    fn waddle(self: *RubberDuck, x: i16, y: i16) void {
        self.location_x += x;
        self.location_y += y;
    }

    fn quack(self: RubberDuck) void {
        // 将表达式赋值给 '_' 允许我们安全地“使用”该值，同时也忽略它。
        _ = self;
        print("\"Squeek!\" ", .{});
    }

    fn listen(self: RubberDuck, dev_talk: []const u8) void {
        // 听开发者谈论编程问题。默默思考问题。发出有益的声音。
        _ = dev_talk;
        self.quack();
    }
};

const Duct = struct {
    diameter: u32,
    length: u32,
    galvanized: bool,
    connection: ?*Duct = null,

    fn connect(self: *Duct, other: *Duct) !void {
        if (self.diameter == other.diameter) {
            self.connection = other;
        } else {
            return DuctError.UnmatchedDiameters;
        }
    }
};

const DuctError = error{UnmatchedDiameters};

pub fn main() void {
    // 这是一只真正的鸭子！
    const ducky1 = Duck{
        .eggs = 0,
        .loudness = 3,
    };

    // 这不是一只真正的鸭子，但它具有 quack() 和 waddle() 的能力，所以它仍然是一只“鸭子”。
    const ducky2 = RubberDuck{
        .in_bath = false,
    };

    // 这甚至跟鸭子一点边都不沾。
    const ducky3 = Duct{
        .diameter = 17,
        .length = 165,
        .galvanized = true,
    };

    print("ducky1: {}, ", .{isADuck(ducky1)});
    print("ducky2: {}, ", .{isADuck(ducky2)});
    print("ducky3: {}\n", .{isADuck(ducky3)});
}

// 这个函数有一个在编译时推断的单一参数。它使用内置函数 @TypeOf() 和 @hasDecl() 来执行
// 鸭子类型（duck typing，“如果它走起来像鸭子，叫起来也像鸭子，那么它一定就是鸭子”）检查，
// 以确定该类型是否为“鸭子”。
fn isADuck(possible_duck: anytype) bool {
    // 我们将使用 @hasDecl() 来确定该类型是否具备成为“鸭子”所需的一切。
    //
    // 在这个例子中，如果类型 Foo 有一个 increment() 方法，'has_increment' 将为 true：
    //
    //     const has_increment = @hasDecl(Foo, "increment");
    //
    // 请确保 MyType 同时具有 waddle() and quack() 方法：
    const MyType = @TypeOf(possible_duck);
    const walks_like_duck = @hasDecl(MyType, "waddle");
    const quacks_like_duck = @hasDecl(MyType, "quack");

    const is_duck = walks_like_duck and quacks_like_duck;

    if (is_duck) {
        // 我们在这里也调用了 quack() 方法，以证明 Zig 允许我们对任何足够像鸭子的东西执行鸭子动作。
        //
        // 由于所有的检查和推断都是在编译时执行的，我们仍然拥有完全的类型安全：
        // 尝试在没有 quack() 方法的结构体（如 Duct）上调用它，会导致编译错误，而不是运行时恐慌或崩溃！
        possible_duck.quack();
    }

    return is_duck;
}
