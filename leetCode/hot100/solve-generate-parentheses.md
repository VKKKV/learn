# 括号生成

英文文件名：`generate-parentheses`
分类：backtracking
难度：中等

## 思路

回溯时保证左括号数量不超过 n，右括号数量不超过左括号。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`generate-parentheses.py`
- C：`generate-parentheses.c`
