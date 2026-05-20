# 从前序与中序遍历序列构造二叉树

英文文件名：`construct-binary-tree-from-preorder-and-inorder-traversal`
分类：tree
难度：中等

## 思路

前序首元素为根，在中序中切分左右子树递归构造。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`construct-binary-tree-from-preorder-and-inorder-traversal.py`
- C：`construct-binary-tree-from-preorder-and-inorder-traversal.c`
