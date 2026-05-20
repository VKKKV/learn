from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def threeSum(self, nums: List[int]) -> List[List[int]]:
        nums.sort(); ans=[]; n=len(nums)
        for i in range(n-2):
            if i and nums[i]==nums[i-1]: continue
            l,r=i+1,n-1
            while l<r:
                s=nums[i]+nums[l]+nums[r]
                if s==0:
                    ans.append([nums[i],nums[l],nums[r]]); l+=1; r-=1
                    while l<r and nums[l]==nums[l-1]: l+=1
                    while l<r and nums[r]==nums[r+1]: r-=1
                elif s<0: l+=1
                else: r-=1
        return ans
