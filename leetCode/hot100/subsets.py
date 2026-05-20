from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def subsets(self, nums: List[int]) -> List[List[int]]:
        ans=[]
        def bt(i,path):
            if i==len(nums): ans.append(path[:]); return
            bt(i+1,path); path.append(nums[i]); bt(i+1,path); path.pop()
        bt(0,[]); return ans
