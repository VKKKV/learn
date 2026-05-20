# 二叉树的最近公共祖先

英文文件名：`lowest-common-ancestor-of-a-binary-tree`
分类：tree
难度：中等

## 思路

递归搜索左右子树，若两侧都命中则当前节点是 LCA。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`lowest-common-ancestor-of-a-binary-tree.py`
- C：`lowest-common-ancestor-of-a-binary-tree.c`
