# 接雨水

英文文件名：`trapping-rain-water`
分类：two-pointers
难度：困难

## 思路

双指针维护左右最大值，较低一侧可以确定当前位置接水量。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`trapping-rain-water.py`
- C：`trapping-rain-water.c`
