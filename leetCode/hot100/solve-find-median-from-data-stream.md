# 数据流的中位数

英文文件名：`find-median-from-data-stream`
分类：heap
难度：困难

## 思路

两个堆维护较小一半和较大一半，并保持大小平衡。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`find-median-from-data-stream.py`
- C：`find-median-from-data-stream.c`
