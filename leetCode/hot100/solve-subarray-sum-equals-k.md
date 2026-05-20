# 和为 K 的子数组

英文文件名：`subarray-sum-equals-k`
分类：subarray
难度：中等

## 思路

前缀和 + 哈希计数：当前 prefix 需要之前出现 prefix-k。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`subarray-sum-equals-k.py`
- C：`subarray-sum-equals-k.c`
