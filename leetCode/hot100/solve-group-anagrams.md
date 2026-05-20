# 字母异位词分组

英文文件名：`group-anagrams`
分类：hash
难度：中等

## 思路

用排序后的字符串或字符计数作为 key，将同类字符串放入同一组。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`group-anagrams.py`
- C：`group-anagrams.c`
