# 柱状图中最大的矩形

英文文件名：`largest-rectangle-in-histogram`
分类：stack
难度：困难

## 思路

单调递增栈，弹出柱子时以它为最矮柱计算面积。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`largest-rectangle-in-histogram.py`
- C：`largest-rectangle-in-histogram.c`
