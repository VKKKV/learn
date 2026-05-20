# 寻找旋转排序数组中的最小值

英文文件名：`find-minimum-in-rotated-sorted-array`
分类：binary-search
难度：中等

## 思路

和右端点比较，最小值一定在无序一侧。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`find-minimum-in-rotated-sorted-array.py`
- C：`find-minimum-in-rotated-sorted-array.c`
