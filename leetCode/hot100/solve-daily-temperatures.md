# 每日温度

英文文件名：`daily-temperatures`
分类：stack
难度：中等

## 思路

单调递减栈保存下标，遇到更高温度时结算等待天数。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`daily-temperatures.py`
- C：`daily-temperatures.c`
