//
// 在结构体中组合值不仅是为了方便。它还允许我们在存储、传递给函数等操作时将这些值视为一个整体。
//
// 本练习演示了我们如何将结构体存储在数组中，以及如何通过循环来打印它们。
//
const std = @import("std");

const Role = enum {
    wizard,
    thief,
    bard,
    warrior,
};

const Character = struct {
    role: Role,
    gold: u32,
    health: u8,
    experience: u32,
};

pub fn main() void {
    var chars: [2]Character = undefined;

    // Glorp the Wise
    chars[0] = Character{
        .role = Role.wizard,
        .gold = 20,
        .health = 100,
        .experience = 10,
    };

    // 请添加 "Zump the Loud"，具有以下属性：
    //
    //     role       bard
    //     gold       10
    //     health     100
    //     experience 20
    //
    // 你可以试着在不添加 Zump 的情况下运行这个程序。它会做什么，为什么？
    //
    chars[1] = Character{
        .role = Role.bard,
        .gold = 10,
        .health = 100,
        .experience = 20,
    };

    // 在循环中打印所有 RPG 角色：
    for (chars, 0..) |c, num| {
        std.debug.print("Character {} - G:{} H:{} XP:{}\n", .{
            num + 1, c.gold, c.health, c.experience,
        });
    }
}

// 如果你尝试像上面提到的那样在不添加 Zump 的情况下运行程序，你会得到看起来像是 “垃圾” 的值。
// 在调试模式（默认模式）下，Zig 会在所有未定义的位置写入二进制重复模式 "10101010"（或十六进制的 0xAA），
// 以便在调试时更容易发现它们。
//
// 太棒了！
