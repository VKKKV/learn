# 二叉树中的最大路径和

英文文件名：`binary-tree-maximum-path-sum`
分类：tree
难度：困难

## 思路

DFS 返回单侧最大贡献，用左右贡献加当前节点更新全局答案。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`binary-tree-maximum-path-sum.py`
- C：`binary-tree-maximum-path-sum.c`
