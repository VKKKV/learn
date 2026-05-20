from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def uniquePaths(self, m: int, n: int) -> int:
        dp=[1]*n
        for _ in range(1,m):
            for j in range(1,n): dp[j]+=dp[j-1]
        return dp[-1]
