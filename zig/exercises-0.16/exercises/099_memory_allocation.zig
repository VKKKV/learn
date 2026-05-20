//
// 在到目前为止的大多数示例中，输入在编译时是已知的，
// 因此程序使用的内存量是固定的。
// 然而，如果要响应其大小在编译时未知的输入，例如：
//  - 通过命令行参数的用户输入
//  - 来自另一个程序的输入
//
// 你需要请求操作系统在运行时为你的程序分配内存。
//
// Zig 提供了几种不同的分配器 (allocators)。在 Zig
// 文档中，对于分配一次然后退出的简单程序，它推荐使用 Arena 分配器：
//
//     const std = @import("std");
//
//     // 内存分配可能会失败，因此返回类型是 !void
//     pub fn main() !void {
//
//         var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
//         defer arena.deinit();
//
//         const allocator = arena.allocator();
//
//         const ptr = try allocator.create(i32);
//         std.debug.print("ptr={*}\n", .{ptr});
//
//         const slice_ptr = try allocator.alloc(f64, 5);
//         std.debug.print("slice_ptr={*}\n", .{slice_ptr});
//     }

// 与简单的整数或具有常量大小的切片不同，
// 此程序需要分配一个与输入数组大小相同的切片。

// 给定一系列数字，计算移动平均值。换句话说，
// 每一项 N 应该包含前 N 个元素的平均值。

const std = @import("std");

fn runningAverage(arr: []const f64, avg: []f64) void {
    var sum: f64 = 0;

    for (0.., arr) |index, val| {
        sum += val;
        const f_index: f64 = @floatFromInt(index + 1);
        avg[index] = sum / f_index;
    }
}

pub fn main() !void {
    // 假设这是通过读取用户输入定义的
    const arr: []const f64 = &[_]f64{ 0.3, 0.2, 0.1, 0.1, 0.4 };

    // 初始化分配器
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);

    // 退出时释放内存
    defer arena.deinit();

    // 初始化分配器
    const allocator = arena.allocator();

    // 为此数组分配内存
    const avg: []f64 = try allocator.alloc(f64, arr.len);

    runningAverage(arr, avg);
    std.debug.print("Running Average: ", .{});
    for (avg) |val| {
        std.debug.print("{d:.2} ", .{val});
    }
    std.debug.print("\n", .{});
}

// 有关内存分配和不同类型分配器的更多详细信息，请参阅 https://www.youtube.com/watch?v=vHWiDx_l4V0
