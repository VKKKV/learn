# LRU 缓存

英文文件名：`lru-cache`
分类：linked-list
难度：中等

## 思路

哈希表定位节点，双向链表维护最近使用顺序。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`lru-cache.py`
- C：`lru-cache.c`
