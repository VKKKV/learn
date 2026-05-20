# 缺失的第一个正数

英文文件名：`first-missing-positive`
分类：array
难度：困难

## 思路

把 x 放到 x-1 的位置，首个不匹配下标就是答案。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`first-missing-positive.py`
- C：`first-missing-positive.c`
