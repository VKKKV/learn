# 随机链表的复制

英文文件名：`copy-list-with-random-pointer`
分类：linked-list
难度：中等

## 思路

把复制节点插入原节点之后，再设置 random，最后拆分两条链表。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`copy-list-with-random-pointer.py`
- C：`copy-list-with-random-pointer.c`
