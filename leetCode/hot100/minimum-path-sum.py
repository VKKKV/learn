from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def minPathSum(self, grid: List[List[int]]) -> int:
        m,n=len(grid),len(grid[0]); dp=[10**9]*n; dp[0]=0
        for i in range(m):
            for j in range(n): dp[j]=min(dp[j], dp[j-1] if j else 10**9)+grid[i][j] if i or j else grid[0][0]
        return dp[-1]
