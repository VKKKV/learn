# 在排序数组中查找元素的第一个和最后一个位置

英文文件名：`find-first-and-last-position-of-element-in-sorted-array`
分类：binary-search
难度：中等

## 思路

两次二分查找 target 的左边界和 target+1 的左边界。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`find-first-and-last-position-of-element-in-sorted-array.py`
- C：`find-first-and-last-position-of-element-in-sorted-array.c`
