# 买卖股票的最佳时机

英文文件名：`best-time-to-buy-and-sell-stock`
分类：greedy
难度：简单

## 思路

维护历史最低买入价，用当前价更新最大利润。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`best-time-to-buy-and-sell-stock.py`
- C：`best-time-to-buy-and-sell-stock.c`
