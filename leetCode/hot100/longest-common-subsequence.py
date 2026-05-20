from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def longestCommonSubsequence(self, text1: str, text2: str) -> int:
        n=len(text2); dp=[0]*(n+1)
        for a in text1:
            pre=0
            for j,b in enumerate(text2,1):
                tmp=dp[j]; dp[j]=pre+1 if a==b else max(dp[j],dp[j-1]); pre=tmp
        return dp[-1]
