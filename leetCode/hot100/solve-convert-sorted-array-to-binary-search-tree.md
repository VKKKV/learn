# 将有序数组转换为二叉搜索树

英文文件名：`convert-sorted-array-to-binary-search-tree`
分类：tree
难度：简单

## 思路

每次选择中点作为根，递归构造左右子树。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`convert-sorted-array-to-binary-search-tree.py`
- C：`convert-sorted-array-to-binary-search-tree.c`
