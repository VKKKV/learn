from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def moveZeroes(self, nums: List[int]) -> None:
        j=0
        for i,x in enumerate(nums):
            if x!=0:
                nums[j],nums[i]=nums[i],nums[j]; j+=1
