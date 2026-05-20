# 下一个排列

英文文件名：`next-permutation`
分类：tricks
难度：中等

## 思路

从右找首个下降点，换成右侧更大的最小数，再反转后缀。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`next-permutation.py`
- C：`next-permutation.c`
