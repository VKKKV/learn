//
// 测验时间 —— 异步 I/O！
//
// Zoraptera 博士的昆虫模拟进展顺利，但她
// 意识到她的虚拟花园需要天气数据！昆虫
// 的行为根据温度、湿度和风力条件而有所不同。
//
// 她在花园周围设置了三个天气传感器，它们
// 并行测量环境并报告读数
// 通过一个共享数据通道。一个收集器任务收集这些
// 读数，在所有传感器报告完毕后，将打印花园报告。
//
// 但 Z 博士匆忙编写了代码（她当时正被一只蚱蜢追赶），
// 留下了几个 bug。你能修复它们吗？
//
// 程序应该执行的操作：
//   1. 三个传感器任务通过队列各自发送正好 3 个读数
//   2. 一个收集器任务并发接收读数，
//      并受互斥锁 (Mutex) 保护
//   3. 所有传感器完成后，关闭队列
//   4. 最终报告在取消受保护部分中编写
//
// *************************************************************
// *                关于本练习的说明                           *
// *                                                           *
// * 本测验使用来自练习 085-094 的概念。                       *
// * 有 6 个 bug 需要修复 —— 请寻找 ???！                      *
// *                                                           *
// *************************************************************
//
const std = @import("std");
const print = std.debug.print;

const SensorType = enum { thermometer, hygrometer, anemometer };

const Reading = struct {
    sensor_type: SensorType,
    value: i32,
};

const GardenWeather = struct {
    temperature: i32 = 0,
    humidity: i32 = 0,
    wind: i32 = 0,
    readings_count: u32 = 0,
    mutex: std.Io.Mutex = .init,

    fn addReading(self: *GardenWeather, io: std.Io, reading: Reading) void {
        // Bug 1: 收集器在修改共享状态之前需要锁定。
        // 哪种 Mutex 方法可以获取锁？
        self.mutex.lock(io) catch return;
        defer self.mutex.unlock(io);

        switch (reading.sensor_type) {
            .thermometer => self.temperature = reading.value,
            .hygrometer => self.humidity = reading.value,
            .anemometer => self.wind = reading.value,
        }
        self.readings_count += 1;
    }
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var weather = GardenWeather{};

    var reading_buf: [8]Reading = undefined;
    var queue: std.Io.Queue(Reading) = .init(&reading_buf);

    // 收集器必须并发运行，以便在传感器仍在发送时处理读数。
    // 先启动它，以确保保留其并发单元。
    //
    // Bug 2: 收集器需要保证的并发。
    // 哪种方法可以确保独立的并发单元？
    // (别忘了：它可能会失败！)
    var collector_future = try io.concurrent(collector, .{ io, &queue, &weather });
    defer _ = collector_future.cancel(io);

    // 传感器组：传感器可以使用 async —— 它们只需要运行即可，
    // 而且 async 的移植性更好。
    var sensors: std.Io.Group = .init;

    sensors.async(io, sensor, .{ io, &queue, .thermometer, 20 });
    sensors.async(io, sensor, .{ io, &queue, .hygrometer, 60 });
    sensors.async(io, sensor, .{ io, &queue, .anemometer, 10 });

    // Bug 3: 等待所有传感器完成发送读数。
    // 哪种 Group 方法会阻塞直到所有任务完成？
    try sensors.await(io);

    // 所有传感器已完成 —— 关闭队列，以便收集器知道
    // 不再有数据。
    queue.close(io);

    // Bug 4: 我们如何等待收集器排空剩余的队列？
    _ = collector_future.await(io);

    // 现在编写花园报告。这很关键 —— 它绝不能
    // 被中断，即使有人试图取消我们！
    //
    // Bug 5: 保护此部分不被取消。
    // 哪种 Io 方法可以交换取消保护状态？
    const old_protection = io.swapCancelProtection(.blocked);
    defer _ = io.swapCancelProtection(old_protection);

    printGardenReport(&weather);
}

fn sensor(
    io: std.Io,
    queue: *std.Io.Queue(Reading),
    sensor_type: SensorType,
    base_value: i32,
) void {
    // 每个传感器测量正好 3 次。
    for (1..4) |i| {
        io.sleep(std.Io.Duration.fromMilliseconds(100), .awake) catch return;

        const reading = Reading{
            .sensor_type = sensor_type,
            .value = base_value + @as(i32, @intCast(i)),
        };

        // Bug 6: 将读数发送到队列中。
        // 哪种 Queue 方法可以发送单个元素？
        queue.putOne(io, reading) catch return;
    }
}

fn collector(
    io: std.Io,
    queue: *std.Io.Queue(Reading),
    weather: *GardenWeather,
) void {
    while (true) {
        const reading = queue.getOne(io) catch |err| switch (err) {
            error.Closed => break,
            error.Canceled => return,
        };
        weather.addReading(io, reading);
    }
}

fn printGardenReport(weather: *GardenWeather) void {
    print("=== Doctor Zoraptera's Garden Report ===\n", .{});
    print("Temperature : {}C\n", .{weather.temperature});
    print("Humidity    : {}%\n", .{weather.humidity});
    print("Wind        : {} km/h\n", .{weather.wind});
    print("Readings    : {}\n", .{weather.readings_count});

    if (weather.temperature > 20 and weather.wind < 15) {
        print("Bee-friendly conditions! Expect high pollination.\n", .{});
    } else {
        print("Grasshoppers will be grumpy today.\n", .{});
    }
}

// 为好奇者准备的进一步阅读：
//
// 本测验涵盖了主要的异步 I/O 原语：
//   io.async()              - 启动一个任务 (可能内联运行)
//   io.concurrent()         - 保证并发单元
//   Future.await/cancel     - 收集或取消单个任务
//   Group.async/await/cancel - 管理即发即弃 (fire-and-forget) 任务
//   Select.async/await      - 竞争任务，在第一个任务完成后执行操作
//   Queue                   - 任务之间的有界通道
//   Mutex                   - 保护共享状态
//   CancelProtection        - 保护临界区
//
// 还有更多我们没有涵盖的同步原语：
//   Condition  - 等待条件变为真
//   RwLock     - 多个读者或一个写者
//   Semaphore  - 限制对资源的并发访问
//   Futex      - 内存地址上的低级等待/唤醒
//   Batch      - 一次提交多个 I/O 操作
//
// 关键见解：所有这些都通过 Io VTable 工作，
// 因此你的代码可以在后端之间移植 —— 无论是 Threaded
// (操作系统线程池)，还是 Evented (M:N 绿线程 / 纤程
// 即使在单个操作系统线程上也可以提供并发性)。
//
// Zoraptera 博士对此表示赞赏。
