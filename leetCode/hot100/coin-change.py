from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def coinChange(self, coins: List[int], amount: int) -> int:
        dp=[0]+[10**9]*amount
        for c in coins:
            for x in range(c,amount+1): dp[x]=min(dp[x],dp[x-c]+1)
        return -1 if dp[amount]==10**9 else dp[amount]
