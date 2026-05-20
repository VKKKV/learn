from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def canPartition(self, nums: List[int]) -> bool:
        s=sum(nums)
        if s%2: return False
        target=s//2; dp={0}
        for x in nums: dp |= {v+x for v in list(dp) if v+x<=target}
        return target in dp
