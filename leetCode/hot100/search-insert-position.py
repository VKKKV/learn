from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def searchInsert(self, nums: List[int], target: int) -> int:
        l,r=0,len(nums)
        while l<r:
            m=(l+r)//2
            if nums[m]<target: l=m+1
            else: r=m
        return l
