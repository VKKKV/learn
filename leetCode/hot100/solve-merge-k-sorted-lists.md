# 合并 K 个升序链表

英文文件名：`merge-k-sorted-lists`
分类：linked-list
难度：困难

## 思路

用最小堆每次取当前最小节点，接到结果链表。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`merge-k-sorted-lists.py`
- C：`merge-k-sorted-lists.c`
