# 搜索旋转排序数组

英文文件名：`search-in-rotated-sorted-array`
分类：binary-search
难度：中等

## 思路

二分判断哪一半有序，再决定舍弃哪一半。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`search-in-rotated-sorted-array.py`
- C：`search-in-rotated-sorted-array.c`
