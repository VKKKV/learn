from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def jump(self, nums: List[int]) -> int:
        end=far=ans=0
        for i in range(len(nums)-1):
            far=max(far,i+nums[i])
            if i==end: ans+=1; end=far
        return ans
