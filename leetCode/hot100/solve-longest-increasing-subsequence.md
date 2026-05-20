# 最长递增子序列

英文文件名：`longest-increasing-subsequence`
分类：dp
难度：中等

## 思路

tails[i] 保存长度 i+1 的递增子序列最小结尾。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`longest-increasing-subsequence.py`
- C：`longest-increasing-subsequence.c`
