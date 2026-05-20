# 乘积最大子数组

英文文件名：`maximum-product-subarray`
分类：dp
难度：中等

## 思路

同时维护以当前位置结尾的最大和最小乘积，负数会交换角色。

## 复杂度

- 时间复杂度：见代码主流程，通常为 O(n)、O(n log n) 或题目对应的动态规划复杂度。
- 空间复杂度：取决于哈希表、栈、队列、递归栈或 DP 数组。

## 实现

- Python：`maximum-product-subarray.py`
- C：`maximum-product-subarray.c`
