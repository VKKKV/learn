//
// 救命！邪恶的外星生物在地球各处藏了卵，它们开始孵化了！
//
// 在投入战斗之前，你需要了解三件事：
//
// 1. 你可以将函数附加到结构体（以及其他“类型定义”）上：
//
//     const Foo = struct{
//         pub fn hello() void {
//             std.debug.print("Foo says hello!\n", .{});
//         }
//     };
//
// 2. 作为结构体成员的函数在该结构体中是“命名空间化”的，
//    通过指定“命名空间”然后使用“点语法”来调用：
//
//     Foo.hello();
//
// 3. 这些函数的一个很棒的特性是，如果它们的第一个参数是该结构体的实例（或指向实例的指针），
//    那么我们可以使用实例作为命名空间而不是类型：
//
//     const Bar = struct{
//         pub fn a(self: Bar) void {}
//         pub fn b(this: *Bar, other: u8) void {}
//         pub fn c(bar: *const Bar) void {}
//     };
//
//    var bar = Bar{};
//    bar.a() // 等同于 Bar.a(bar)
//    bar.b(3) // 等同于 Bar.b(&bar, 3)
//    bar.c() // 等同于 Bar.c(&bar)
//
//    注意参数的名称并不重要。有些人使用 self，有些人使用类型名称的小写版本，
//    请随意使用任何最合适的名称。
//
// 好了，你已经武装起来了。
//
// 现在，请攻击（zap）外星结构体，直到它们全部消失，否则地球就完蛋了！
//
const std = @import("std");

// 看看这个丑陋的外星人（Alien）结构体。了解你的敌人！
const Alien = struct {
    health: u8,

    // 我们讨厌这个方法：
    pub fn hatch(strength: u8) Alien {
        return Alien{
            .health = strength * 5,
        };
    }
};

// 你可靠的武器。攻击那些外星人！
const HeatRay = struct {
    damage: u8,

    // 我们喜欢这个方法：
    pub fn zap(self: HeatRay, alien: *Alien) void {
        alien.health -= if (self.damage >= alien.health) alien.health else self.damage;
    }
};

pub fn main() void {
    // 看看这些各种强度的外星人！
    var aliens = [_]Alien{
        Alien.hatch(2),
        Alien.hatch(1),
        Alien.hatch(3),
        Alien.hatch(3),
        Alien.hatch(5),
        Alien.hatch(3),
    };

    var aliens_alive = aliens.len;
    const heat_ray = HeatRay{ .damage = 7 }; // 我们得到了一件热射线武器。

    // 我们将继续检查是否已经杀死了所有的外星人。
    while (aliens_alive > 0) {
        aliens_alive = 0;

        // 通过引用遍历每个外星人（* 创建指针捕获值）
        for (&aliens) |*alien| {

            // *** 在这里用热射线攻击外星人！ ***
            heat_ray.zap(alien);

            // 如果外星人的生命值仍高于 0，它就还活着。
            if (alien.health > 0) aliens_alive += 1;
        }

        std.debug.print("{} aliens. ", .{aliens_alive});
    }

    std.debug.print("Earth is saved!\n", .{});
}
