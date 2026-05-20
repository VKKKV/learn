# 找到字符串中所有字母异位词

英文文件名：`find-all-anagrams-in-a-string`
分类：sliding-window
难度：中等

## 思路

固定长度窗口维护 26 个字母频次，与目标频次相同则记录起点。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`find-all-anagrams-in-a-string.py`
- C：`find-all-anagrams-in-a-string.c`
