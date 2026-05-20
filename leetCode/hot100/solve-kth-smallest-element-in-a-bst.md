# 二叉搜索树中第 K 小的元素

英文文件名：`kth-smallest-element-in-a-bst`
分类：tree
难度：中等

## 思路

BST 中序遍历递增，第 k 个即答案。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`kth-smallest-element-in-a-bst.py`
- C：`kth-smallest-element-in-a-bst.c`
