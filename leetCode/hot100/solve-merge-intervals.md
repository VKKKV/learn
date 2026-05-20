# 合并区间

英文文件名：`merge-intervals`
分类：array
难度：中等

## 思路

按左端点排序，重叠则扩展右端点，不重叠则新增区间。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`merge-intervals.py`
- C：`merge-intervals.c`
