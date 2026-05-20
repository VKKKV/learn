# 无重复字符的最长子串

英文文件名：`longest-substring-without-repeating-characters`
分类：sliding-window
难度：中等

## 思路

滑动窗口记录字符上次出现位置，重复时移动左边界。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`longest-substring-without-repeating-characters.py`
- C：`longest-substring-without-repeating-characters.c`
