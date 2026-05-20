# 组合总和

英文文件名：`combination-sum`
分类：backtracking
难度：中等

## 思路

排序后回溯，同一数字可重复选择，超过目标立即剪枝。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`combination-sum.py`
- C：`combination-sum.c`
