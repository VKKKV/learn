//
// 能够将值组合在一起让我们能把这个：
//
//     point1_x = 3;
//     point1_y = 16;
//     point1_z = 27;
//     point2_x = 7;
//     point2_y = 13;
//     point2_z = 34;
//
// 变成这个：
//
//     point1 = Point{ .x=3, .y=16, .z=27 };
//     point2 = Point{ .x=7, .y=13, .z=34 };
//
// 上面的 Point 是一个 "struct"（“structure” 的缩写）的例子。
// 下面是该结构体类型可能的定义方式：
//
//     const Point = struct{ x: u32, y: u32, z: u32 };
//
// 让我们用结构体存储一些有趣的东西：一个角色扮演游戏（RPG）角色！
//
const std = @import("std");

// 我们将使用枚举（enum）来指定角色职业。
const Role = enum {
    wizard,
    thief,
    bard,
    warrior,
};

// 请向此结构体添加一个名为 "health" 的新属性，并将其设为 u8 整数类型。
const Character = struct {
    role: Role,
    gold: u32,
    health: u8,
    experience: u32,
};

pub fn main() void {
    // 请为 Glorp 初始化 100 点生命值。
    var glorp_the_wise = Character{
        .role = Role.wizard,
        .health = 100,
        .gold = 20,
        .experience = 10,
    };

    // Glorp 获得了一些金币。
    glorp_the_wise.gold += 5;

    // 哎哟！Glorp 挨了一拳！
    glorp_the_wise.health -= 10;

    std.debug.print("Your wizard has {} health and {} gold.\n", .{
        glorp_the_wise.health,
        glorp_the_wise.gold,
    });
}
