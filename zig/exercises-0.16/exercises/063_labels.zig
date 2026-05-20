//
// 循环体是块，块也是表达式。我们已经见过它们如何被用于求值和返回值。
// 为了进一步扩展这个概念，事实证明我们还可以通过应用“标签”（label）来为块命名：
//
//     my_label: { ... }
//
// 一旦你给一个块起了标签，你就可以使用 'break' 来退出该块。
//
//     outer_block: {           // 外层块
//         while (true) {       // 内层块
//             break :outer_block;
//         }
//         unreachable;
//     }
//
// 正如我们刚刚学到的，你可以使用 break 语句返回一个值。
// 这是否意味着你可以从任何带标签的块中返回值？是的，没错！
//
//     const foo = make_five: {
//         const five = 1 + 1 + 1 + 1 + 1;
//         break :make_five five;
//     };
//
// 标签也可以用于循环。能够从特定层级的嵌套循环中跳出，是那种你不会每天都用到、
// 但一旦需要就极其方便的功能。能够从内层循环返回值是如此方便，
// 以至于感觉像是在作弊（并且可以帮你避免创建大量的临时变量）。
//
//     const bar: u8 = two_loop: while (true) {
//         while (true) {
//             break :two_loop 2;
//         }
//     } else 0;
//
// 在上面的例子中，break 退出了标签为 "two_loop" 的外层循环，并返回了值 2。
// else 子句附加在外层 two_loop 上，如果循环在没有调用 break 的情况下结束，它将被求值。
//
// 最后，你还可以将块标签与 'continue' 语句一起使用：
//
//     my_while: while (true) {
//         continue :my_while;
//     }
//
const print = @import("std").debug.print;

// 如前所述，我们很快就会明白为什么这两个数字不需要显式类型。坚持住！
const ingredients = 4;
const foods = 4;

const Food = struct {
    name: []const u8,
    requires: [ingredients]bool,
};

//                 辣椒   通心粉   番茄酱   奶酪
// ------------------------------------------------------
//  Mac & Cheese              x                     x
//  Chili Mac        x        x
//  Pasta                     x          x
//  Cheesy Chili     x                              x
// ------------------------------------------------------

const menu: [foods]Food = [_]Food{
    Food{
        .name = "Mac & Cheese",
        .requires = [ingredients]bool{ false, true, false, true },
    },
    Food{
        .name = "Chili Mac",
        .requires = [ingredients]bool{ true, true, false, false },
    },
    Food{
        .name = "Pasta",
        .requires = [ingredients]bool{ false, true, true, false },
    },
    Food{
        .name = "Cheesy Chili",
        .requires = [ingredients]bool{ true, false, false, true },
    },
};

pub fn main() void {
    // 欢迎来到美国食堂！选择你最喜欢的配料，我们将为你制作一顿美味佳肴。
    //
    // 食堂顾客须知：并非所有的配料组合都能做成一顿饭。默认餐点是通心粉加奶酪（macaroni and cheese）。
    //
    // 软件开发人员笔记：在我们的这个小例子中，对配料编号进行硬编码（基于数组位置）是可以的，
    // 但在实际应用中，这简直是犯罪！
    const wanted_ingredients = [_]u8{ 0, 3 }; // 辣椒, 奶酪

    // 查看菜单上的每种食物...
    const meal = food_loop: for (menu) |food| {

        // 现在查看该食物所需的每种配料...
        for (food.requires, 0..) |required, required_ingredient| {

            // 这种配料不是必需的，所以跳过它。
            if (!required) continue;

            // 看看顾客是否想要这种配料。
            // （记住 want_it 将是基于其在每种食物所需配料列表中位置的配料索引编号。）
            const found = for (wanted_ingredients) |want_it| {
                if (required_ingredient == want_it) break true;
            } else false;

            // 我们没有找到这种必需的配料，所以我们无法制作这种食物。继续外层循环。
            if (!found) continue :food_loop;
        }

        // 如果我们走到了这一步，说明这种食物所需的所有配料都是顾客想要的。
        //
        // 请从循环中返回这种食物。
        break :food_loop food;
    } else menu[0];
    // ^ 哎呀！我们忘了在找不到请求的配料时，返回“通心粉加奶酪”（Mac & Cheese）作为默认食物。

    print("Enjoy your {s}!\n", .{meal.name});
}

// 挑战：你也可以在内层循环中取消 'found' 变量。看看你能不能想出办法！
