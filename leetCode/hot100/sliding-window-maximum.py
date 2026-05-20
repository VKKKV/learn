from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def maxSlidingWindow(self, nums: List[int], k: int) -> List[int]:
        q=deque(); ans=[]
        for i,x in enumerate(nums):
            while q and nums[q[-1]]<=x: q.pop()
            q.append(i)
            if q[0]<=i-k: q.popleft()
            if i>=k-1: ans.append(nums[q[0]])
        return ans
