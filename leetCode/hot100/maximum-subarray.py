from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def maxSubArray(self, nums: List[int]) -> int:
        cur=ans=nums[0]
        for x in nums[1:]: cur=max(x,cur+x); ans=max(ans,cur)
        return ans
