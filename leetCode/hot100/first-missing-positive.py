from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def firstMissingPositive(self, nums: List[int]) -> int:
        n=len(nums)
        for i in range(n):
            while 1<=nums[i]<=n and nums[nums[i]-1]!=nums[i]:
                j=nums[i]-1; nums[i],nums[j]=nums[j],nums[i]
        for i,x in enumerate(nums):
            if x!=i+1: return i+1
        return n+1
