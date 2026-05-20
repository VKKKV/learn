# 数组中的第K个最大元素

英文文件名：`kth-largest-element-in-an-array`
分类：heap
难度：中等

## 思路

维护大小为 k 的最小堆，堆顶即第 k 大。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`kth-largest-element-in-an-array.py`
- C：`kth-largest-element-in-an-array.c`
