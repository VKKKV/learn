# 删除链表的倒数第 N 个结点

英文文件名：`remove-nth-node-from-end-of-list`
分类：linked-list
难度：中等

## 思路

快指针先走 n 步，再和慢指针同步走到待删节点前。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`remove-nth-node-from-end-of-list.py`
- C：`remove-nth-node-from-end-of-list.c`
