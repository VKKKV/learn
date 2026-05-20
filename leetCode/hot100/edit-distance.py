from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def minDistance(self, word1: str, word2: str) -> int:
        n=len(word2); dp=list(range(n+1))
        for i,a in enumerate(word1,1):
            pre,dp[0]=dp[0],i
            for j,b in enumerate(word2,1):
                tmp=dp[j]; dp[j]=pre if a==b else 1+min(pre,dp[j],dp[j-1]); pre=tmp
        return dp[-1]
