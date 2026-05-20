# 单词搜索

英文文件名：`word-search`
分类：backtracking
难度：中等

## 思路

从每个格子 DFS 匹配字符，访问过的格子临时标记。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`word-search.py`
- C：`word-search.c`
