//
// Zig 允许你以几种方便的格式表达整数字面量。这些都是相同的值：
//
//     const a1: u8 = 65;          // 十进制 (decimal)
//     const a2: u8 = 0x41;        // 十六进制 (hexadecimal)
//     const a3: u8 = 0o101;       // 八进制 (octal)
//     const a4: u8 = 0b1000001;   // 二进制 (binary)
//     const a5: u8 = 'A';         // ASCII 码点字面量 (ASCII code point literal)
//     const a6: u16 = '\u{0041}'; // Unicode 码点最多可达 21 位 (Unicode code points can take up to 21 bits)
//
// 你也可以在数字中放置下划线以提高可读性：
//
//     const t1: u32 = 14_689_520 // 1909-1927 年福特 T 型车销量
//     const t2: u32 = 0xE0_24_F0 // 相同的，以十六进制对形式表示
//
// 请修复该消息：

const print = @import("std").debug.print;

pub fn main() void {
    const zig = [_]u8{
        0o132, // 八进制
        0b1101001, // 二进制
        0x67, // 十六进制
    };

    print("{s} is cool.\n", .{zig});
}
