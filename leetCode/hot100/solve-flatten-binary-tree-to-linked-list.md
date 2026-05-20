# 二叉树展开为链表

英文文件名：`flatten-binary-tree-to-linked-list`
分类：tree
难度：中等

## 思路

后序递归或迭代把左子树接到右侧，原右子树接到左子树最右端。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`flatten-binary-tree-to-linked-list.py`
- C：`flatten-binary-tree-to-linked-list.c`
