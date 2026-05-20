# 验证二叉搜索树

英文文件名：`validate-binary-search-tree`
分类：tree
难度：中等

## 思路

递归维护每个节点允许的上下界。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`validate-binary-search-tree.py`
- C：`validate-binary-search-tree.c`
