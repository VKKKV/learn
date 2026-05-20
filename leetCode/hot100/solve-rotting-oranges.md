# 腐烂的橘子

英文文件名：`rotting-oranges`
分类：graph
难度：中等

## 思路

多源 BFS 从所有烂橘子同步扩散，最后检查新鲜橘子是否清零。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`rotting-oranges.py`
- C：`rotting-oranges.c`
