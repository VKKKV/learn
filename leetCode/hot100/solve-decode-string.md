# 字符串解码

英文文件名：`decode-string`
分类：stack
难度：中等

## 思路

栈保存进入括号前的字符串和重复次数，右括号时展开。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`decode-string.py`
- C：`decode-string.c`
