# 寻找两个正序数组的中位数

英文文件名：`median-of-two-sorted-arrays`
分类：binary-search
难度：困难

## 思路

在较短数组上二分切分位置，使左右两边数量相等且有序。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`median-of-two-sorted-arrays.py`
- C：`median-of-two-sorted-arrays.c`
