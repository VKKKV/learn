# 分割等和子集

英文文件名：`partition-equal-subset-sum`
分类：dp
难度：中等

## 思路

转化为 0/1 背包，判断能否凑出总和的一半。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`partition-equal-subset-sum.py`
- C：`partition-equal-subset-sum.c`
