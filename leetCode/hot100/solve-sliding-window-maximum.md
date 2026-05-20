# 滑动窗口最大值

英文文件名：`sliding-window-maximum`
分类：subarray
难度：困难

## 思路

单调递减队列保存下标，队首始终是窗口最大值。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`sliding-window-maximum.py`
- C：`sliding-window-maximum.c`
