# 不同路径

英文文件名：`unique-paths`
分类：multi-dp
难度：中等

## 思路

一维 dp 滚动更新，到每格路径数等于上方加左方。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`unique-paths.py`
- C：`unique-paths.c`
