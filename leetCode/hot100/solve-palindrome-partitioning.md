# 分割回文串

英文文件名：`palindrome-partitioning`
分类：backtracking
难度：中等

## 思路

枚举当前位置之后的回文前缀，递归处理剩余后缀。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`palindrome-partitioning.py`
- C：`palindrome-partitioning.c`
