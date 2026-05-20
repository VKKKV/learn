from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def maxProduct(self, nums: List[int]) -> int:
        hi=lo=ans=nums[0]
        for x in nums[1:]:
            if x<0: hi,lo=lo,hi
            hi=max(x,hi*x); lo=min(x,lo*x); ans=max(ans,hi)
        return ans
