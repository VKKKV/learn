# 划分字母区间

英文文件名：`partition-labels`
分类：greedy
难度：中等

## 思路

记录每个字符最后位置，扫描到当前片段最远边界时切分。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`partition-labels.py`
- C：`partition-labels.c`
