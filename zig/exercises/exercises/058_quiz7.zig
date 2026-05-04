//
// 我们已经吸收了大量关于 Zig 中可用类型变体的信息。粗略地按顺序排列如下：
//
//                          u8  单个项
//                         *u8  单项指针
//                        []u8  切片（运行时已知大小）
//                       [5]u8  包含 5 个 u8 的数组
//                       [*]u8  多项指针（零个或多个）
//                 enum {a, b}  唯一值 a 和 b 的集合
//                error {e, f}  唯一错误值 e and f 的集合
//      struct {y: u8, z: i32}  值 y 和 z 的组合
// union(enum) {a: u8, b: i32}  单个值，要么是 u8 要么是 i32
//
// 上述任何类型的值都可以分配为 "var" 或 "const"，以允许或禁止通过分配的名称进行更改（可变性）：
//
//     const a: u8 = 5; // 不可变
//       var b: u8 = 5; //   可变
//
// 我们还可以根据上述任何类型创建错误联合或可选类型：
//
//     var a: E!u8 = 5; // 可以是 u8 或来自集合 E 的错误
//     var b: ?u8 = 5;  // 可以是 u8 或 null
//
// 了解了这一切，也许我们可以帮助一位当地的隐士。
// 他编写了一个小的 Zig 程序来帮助他规划穿越森林的旅行，但其中有一些错误。
//
// *************************************************************
// *                      关于本练习的说明                     *
// *                                                           *
// * 你不必阅读并理解该程序的每一部分。这是一个非常庞大的示例。        *
// * 请随意浏览，然后只需关注实际损坏的少数部分即可！                *
// *                                                           *
// *************************************************************
//
const print = @import("std").debug.print;

// “grue” 是向《魔域》（Zork）致敬。
const TripError = error{ Unreachable, EatenByAGrue };

// 让我们从地图上的地点（Places）开始。每个地点都有一个名称以及旅行的距离或难度（由隐士判定）。
//
// 注意我们将地点声明为可变的（var），因为我们稍后需要分配路径。这是为什么呢？
// 因为路径包含指向地点的指针，现在分配它们会创建一个依赖循环！
const Place = struct {
    name: []const u8,
    paths: []const Path = undefined,
};

var a = Place{ .name = "Archer's Point" };
var b = Place{ .name = "Bridge" };
var c = Place{ .name = "Cottage" };
var d = Place{ .name = "Dogwood Grove" };
var e = Place{ .name = "East Pond" };
var f = Place{ .name = "Fox Pond" };

//                 隐士手绘的 ASCII 地图
//  +---------------------------------------------------+
//  |         * Archer's Point                ~~~~      |
//  | ~~~                              ~~~~~~~~         |
//  |   ~~~| |~~~~~~~~~~~~      ~~~~~~~                 |
//  |         Bridge     ~~~~~~~~                       |
//  |  ^             ^                           ^      |
//  |     ^ ^                      / \                  |
//  |    ^     ^  ^       ^        |_| Cottage          |
//  |   Dogwood Grove                                   |
//  |                  ^     <boat>                     |
//  |  ^  ^  ^  ^          ~~~~~~~~~~~~~    ^   ^       |
//  |      ^             ~~ East Pond ~~~               |
//  |    ^    ^   ^       ~~~~~~~~~~~~~~                |
//  |                           ~~          ^           |
//  |           ^            ~~~ <-- 短瀑布的一段单行道   |
//  |   ^                 ~~~~~                         |
//  |            ~~~~~~~~~~~~~~~~~                      |
//  |          ~~~~ Fox Pond ~~~~~~~    ^         ^     |
//  |      ^     ~~~~~~~~~~~~~~~           ^ ^          |
//  |                ~~~~~                              |
//  +---------------------------------------------------+
//
// 我们将根据地图上的地点数量在程序中预留内存。
// 注意我们不必指定此值的类型，因为一旦编译，我们在程序中实际上并不会使用它！
// （如果现在还不明白，别担心。）
const place_count = 6;

// 现在让我们创建站点之间的所有路径。路径从一个地点通往另一个地点，并具有距离。
const Path = struct {
    from: *const Place,
    to: *const Place,
    dist: u8,
};

// 顺便说一句，如果接下来的代码看起来像是一堆乏味的手工活，你说对了！
// Zig 的杀手锏之一是允许我们编写在编译时运行的代码来“自动化”重复代码（非常类似于其他语言中的宏），
// 但我们还没有学过怎么做！
const a_paths = [_]Path{
    Path{
        .from = &a, // from: Archer's Point
        .to = &b, //   to: Bridge
        .dist = 2,
    },
};

const b_paths = [_]Path{
    Path{
        .from = &b, // from: Bridge
        .to = &a, //   to: Archer's Point
        .dist = 2,
    },
    Path{
        .from = &b, // from: Bridge
        .to = &d, //   to: Dogwood Grove
        .dist = 1,
    },
};

const c_paths = [_]Path{
    Path{
        .from = &c, // from: Cottage
        .to = &d, //   to: Dogwood Grove
        .dist = 3,
    },
    Path{
        .from = &c, // from: Cottage
        .to = &e, //   to: East Pond
        .dist = 2,
    },
};

const d_paths = [_]Path{
    Path{
        .from = &d, // from: Dogwood Grove
        .to = &b, //   to: Bridge
        .dist = 1,
    },
    Path{
        .from = &d, // from: Dogwood Grove
        .to = &c, //   to: Cottage
        .dist = 3,
    },
    Path{
        .from = &d, // from: Dogwood Grove
        .to = &f, //   to: Fox Pond
        .dist = 7,
    },
};

const e_paths = [_]Path{
    Path{
        .from = &e, // from: East Pond
        .to = &c, //   to: Cottage
        .dist = 2,
    },
    Path{
        .from = &e, // from: East Pond
        .to = &f, //   to: Fox Pond
        .dist = 1, // （顺着短瀑布的一段单行道！）
    },
};

const f_paths = [_]Path{
    Path{
        .from = &f, // from: Fox Pond
        .to = &d, //   to: Dogwood Grove
        .dist = 7,
    },
};

// 一旦我们策划好了穿过森林的最佳路线，我们就把它变成一次“旅行”（trip）。
// 旅行是由路径连接的一系列地点。
// 我们使用 TripItem 联合体来允许地点和路径位于同一个数组中。
const TripItem = union(enum) {
    place: *const Place,
    path: *const Path,

    // 这是一个小助手函数，用于正确打印两种不同类型的项。
    fn printMe(self: TripItem) void {
        switch (self) {
            // 哎呀！隐士忘了如何在 switch 语句中捕获联合体的值了。
            // 请将每个值捕获为 'p'，以便打印语句正常工作！
            .place => |p| print("{s}", .{p.name}),
            .path => |p| print("--{}->", .{p.dist}),
        }
    }
};

// 隐士的笔记本（Hermit's Notebook）是见证奇迹发生的地方。
// 笔记本条目是地图上发现的一个地点，以及到达那里所走的路径和从起点到达该地点的距离。
// 如果我们找到了到达某个地点的更好的路径（更短的距离），我们就更新该条目。
// 条目还充当“待办事项”列表，这就是我们跟踪下一步要探索哪些路径的方式。
const NotebookEntry = struct {
    place: *const Place,
    coming_from: ?*const Place,
    via_path: ?*const Path,
    dist_to_reach: u16,
};

// +------------------------------------------------+
// |              ~ 隐士的笔记本 ~                  |
// +---+----------------+----------------+----------+
// |   |      地点      |      来自      |   距离   |
// +---+----------------+----------------+----------+
// | 0 | Archer's Point | null           |        0 |
// | 1 | Bridge         | Archer's Point |        2 | < next_entry
// | 2 | Dogwood Grove  | Bridge         |        1 |
// | 3 |                |                |          | < end_of_entries
// |                      ...                       |
// +---+----------------+----------------+----------+
//
const HermitsNotebook = struct {
    // 还记得数组重复运算符 `**` 吗？它不仅仅是个新鲜玩意，还是在数组中分配多个项而无需一一列出的好方法。
    // 在这里，我们用它来初始化一个包含 null 值的数组。
    entries: [place_count]?NotebookEntry = .{null} ** place_count,

    // 下一个条目跟踪我们在“待办事项”列表中的位置。
    next_entry: u8 = 0,

    // 标记笔记本中空白空间的开始。
    end_of_entries: u8 = 0,

    // 我们经常想要通过地点查找条目。如果没找到，我们就返回 null。
    fn getEntry(self: *HermitsNotebook, place: *const Place) ?*NotebookEntry {
        for (&self.entries, 0..) |*entry, i| {
            if (i >= self.end_of_entries) break;

            // 隐士在这里卡住了。我们需要返回一个指向 NotebookEntry 的可选指针（optional pointer）。
            // 而我们手头的 "entry" 恰恰相反：它是一个指向可选 NotebookEntry 的指针！
            //
            // 要从一个得到另一个，我们需要对 "entry" 进行解引用（使用 .*），
            // 并从可选值中获取非空值（使用 .?），然后返回其地址。
            // if 语句提供了一些关于解引用和可选值“拆箱”放在一起是什么样子的线索。
            // 记住，你使用 "&" 运算符返回地址。
            if (place == entry.*.?.place) return &entry.*.?;
            // 试着让你的答案这么长:__________;
        }
        return null;
    }

    // checkNote() 方法是魔法笔记本的核心。
    // 给定一个 NotebookEntry 结构体形式的新笔记，我们检查是否已经有了该地点的条目。
    //
    // 如果没有，我们将该条目以及所走的路径和距离添加到笔记本的末尾。
    //
    // 如果有，我们会检查该路径是否比我们之前记录的路径“更好”（距离更短）。
    // 如果是，我们就用新条目覆盖旧条目。
    fn checkNote(self: *HermitsNotebook, note: NotebookEntry) void {
        const existing_entry = self.getEntry(note.place);

        if (existing_entry == null) {
            self.entries[self.end_of_entries] = note;
            self.end_of_entries += 1;
        } else if (note.dist_to_reach < existing_entry.?.dist_to_reach) {
            existing_entry.?.* = note;
        }
    }

    // 接下来的两个方法允许我们将笔记本用作“待办事项”列表。
    fn hasNextEntry(self: *HermitsNotebook) bool {
        return self.next_entry < self.end_of_entries;
    }

    fn getNextEntry(self: *HermitsNotebook) *const NotebookEntry {
        defer self.next_entry += 1; // 获取条目后递增
        return &self.entries[self.next_entry].?;
    }

    // 在我们完成地图搜索后，我们将计算出到达每个地点的最短路径。
    // 为了收集从起点到终点的完整旅行路线，我们需要从终点的笔记本条目开始向后回溯，
    // 沿着 coming_from 指针回到起点。我们最终得到的是一个 TripItems 数组，
    // 其中的旅行路线是反向排列的。
    //
    // 我们需要将 trip 数组作为参数，因为我们希望 main() 函数“拥有”该数组内存。
    // 你想想，如果我们在这个函数的栈帧（为函数的“局部”数据分配的空间）中分配数组并返回指向它的指针或切片，
    // 会发生什么？
    //
    // 看来隐士在函数的返回值中漏掉了什么。那会是什么呢？
    fn getTripTo(self: *HermitsNotebook, trip: []?TripItem, dest: *Place) TripError!void {
        // 我们从终点条目开始。
        const destination_entry = self.getEntry(dest);

        // 如果请求的终点从未到达，该函数需要返回一个错误。
        // （这在我们的地图中实际上不会发生，因为每个地点都可以从其他任何地点到达。）
        if (destination_entry == null) {
            return TripError.Unreachable;
        }

        // 变量持有我们当前正在检查的条目，以及一个用于跟踪我们在何处追加旅行项的索引。
        var current_entry = destination_entry.?;
        var i: u8 = 0;

        // 在每次循环结束时，一个 continue 表达式会增加我们的索引。
        // 你能明白为什么我们需要增加 2 吗？
        while (true) : (i += 2) {
            trip[i] = TripItem{ .place = current_entry.place };

            // 条目“来自”空（nowhere）意味着我们已经到达了起点，所以大功告成。
            if (current_entry.coming_from == null) break;

            // 否则，条目会有一条路径。
            trip[i + 1] = TripItem{ .path = current_entry.via_path.? };

            // 现在我们追踪“来自”的那个条目。如果我们无法通过地点找到“来自”的条目，
            // 那我们的程序肯定出了严重的问题！（这真的不应该发生。你检查过 grue 吗？）
            // 注意：你不需要在这里修复任何东西。
            const previous_entry = self.getEntry(current_entry.coming_from.?);
            if (previous_entry == null) return TripError.EatenByAGrue;
            current_entry = previous_entry.?;
        }
    }
};

pub fn main() void {
    // 这是隐士决定他想去哪里的时候。一旦你让程序运行起来，试试地图上其他不同的地点！
    const start = &a; // Archer's Point
    const destination = &f; // Fox Pond

    // 将每个路径数组作为切片存储在每个地点中。如上所述，我们需要延迟创建这些引用，
    // 以避免在编译器试图弄清楚如何为每个项分配空间时创建依赖循环。
    a.paths = a_paths[0..];
    b.paths = b_paths[0..];
    c.paths = c_paths[0..];
    d.paths = d_paths[0..];
    e.paths = e_paths[0..];
    f.paths = f_paths[0..];

    // 现在我们创建一个笔记本实例并添加第一个“起点”条目。注意这些 null 值。
    // 阅读上面 checkNote() 方法的注释，了解此条目是如何添加到笔记本中的。
    var notebook = HermitsNotebook{};
    var working_note = NotebookEntry{
        .place = start,
        .coming_from = null,
        .via_path = null,
        .dist_to_reach = 0,
    };
    notebook.checkNote(working_note);

    // 从笔记本中获取下一个条目（第一个是我们刚刚添加的“起点”条目），
    // 直到取完为止。此时我们将已经检查过每一个可到达的地点。
    while (notebook.hasNextEntry()) {
        const place_entry = notebook.getNextEntry();

        // 对于从当前地点出发的每一条路径，创建一个新笔记（以 NotebookEntry 的形式），
        // 包含目标地点以及从起点到达该地点的总距离。
        // 再次阅读 checkNote() 方法的注释以了解它是如何工作的。
        for (place_entry.place.paths) |*path| {
            working_note = NotebookEntry{
                .place = path.to,
                .coming_from = place_entry.place,
                .via_path = path,
                .dist_to_reach = place_entry.dist_to_reach + path.dist,
            };
            notebook.checkNote(working_note);
        }
    }

    // 一旦上面的循环完成，我们就计算出了到达每个可到达地点的最短路径！
    // 我们现在需要做的是为旅行预留内存，并让隐士的笔记本填入从终点回到起点的路线。
    // 注意，这是我们第一次真正使用终点！
    var trip = [_]?TripItem{null} ** (place_count * 2);

    notebook.getTripTo(trip[0..], destination) catch |err| {
        print("Oh no! {}\n", .{err});
        return;
    };

    // 使用下面的一个小助手函数打印旅行路线。
    printTrip(trip[0..]);
}

// 记住，旅行路线将是一系列交替的 TripItems，包含从终点回到起点的地点或路径。
// trip 数组中的剩余空间将包含 null 值，因此我们需要反向遍历这些项，
// 跳过 null，直到到达数组最前面的终点。
fn printTrip(trip: []?TripItem) void {
    // 我们使用内置函数 @intCast() 将 usize 长度转换为 u8，
    // 该函数就像 @import() 一样。我们将在后面的练习中正式学习这些函数。
    var i: u8 = @intCast(trip.len);

    while (i > 0) {
        i -= 1;
        if (trip[i] == null) continue;
        trip[i].?.printMe();
    }

    print("\n", .{});
}

// 更深一步：
//
// 在计算机科学术语中，我们的地图地点是“节点”（nodes）或“顶点”（vertices），
// 而路径是“边”（edges）。它们共同构成了一个“带权有向图”。它是“带权”的，
// 因为每条路径都有一个距离（也称为“代价”，cost）。它是“有向”的，
// 因为每条路径都从一个地点通向另一个地点（无向图允许你在一条边上向任一方向旅行）。
//
// 由于我们将新的笔记本条目追加到列表末尾，然后从头开始依次探索每个条目（就像“待办事项”列表一样），
// 我们将笔记本视为一个“先进先出”（FIFO）队列。
//
// 由于我们在尝试更远的路径之前先检查所有最近的路径（感谢“待办事项”队列），我们正在执行“广度优先搜索”（BFS）。
//
// 通过跟踪“最低代价”路径，我们也可以说我们正在执行“最小代价搜索”。
//
// 更具体地说，隐士的笔记本最接近于爱德华·F·摩尔（Edward F. Moore）提出的最短路径快速算法（SPFA）。
// 通过将我们的简单 FIFO 队列替换为“优先队列”，我们基本上就得到了迪杰斯特拉（Dijkstra）算法。
// 优先队列会按照“权重”排序检索项（在我们的例子中，它会将距离最短的路径保持在队列最前面）。
// 迪杰斯特拉算法效率更高，因为更长的路径可以更快地被排除。（在纸上算算看为什么！）
