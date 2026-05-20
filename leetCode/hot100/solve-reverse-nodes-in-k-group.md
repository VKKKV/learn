# K 个一组翻转链表

英文文件名：`reverse-nodes-in-k-group`
分类：linked-list
难度：困难

## 思路

每次确认后面够 k 个节点，再局部反转并接回。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`reverse-nodes-in-k-group.py`
- C：`reverse-nodes-in-k-group.c`
