from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def maxProfit(self, prices: List[int]) -> int:
        mn=10**9; ans=0
        for p in prices: mn=min(mn,p); ans=max(ans,p-mn)
        return ans
