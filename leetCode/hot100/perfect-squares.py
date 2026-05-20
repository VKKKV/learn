from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def numSquares(self, n: int) -> int:
        dp=[0]+[10**9]*n
        for x in range(1,int(n**0.5)+1):
            sq=x*x
            for i in range(sq,n+1): dp[i]=min(dp[i],dp[i-sq]+1)
        return dp[n]
