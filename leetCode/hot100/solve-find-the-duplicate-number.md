# 寻找重复数

英文文件名：`find-the-duplicate-number`
分类：tricks
难度：中等

## 思路

把数组看作链表，Floyd 判环，入环点就是重复数。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`find-the-duplicate-number.py`
- C：`find-the-duplicate-number.c`
