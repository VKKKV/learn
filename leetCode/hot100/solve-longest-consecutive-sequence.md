# 最长连续序列

英文文件名：`longest-consecutive-sequence`
分类：hash
难度：中等

## 思路

把数字放入 set，只从没有前驱的数字开始扩展连续段。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`longest-consecutive-sequence.py`
- C：`longest-consecutive-sequence.c`
