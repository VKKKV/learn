from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def lengthOfLIS(self, nums: List[int]) -> int:
        tails=[]
        for x in nums:
            i=bisect_left(tails,x)
            if i==len(tails): tails.append(x)
            else: tails[i]=x
        return len(tails)
