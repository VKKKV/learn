from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def majorityElement(self, nums: List[int]) -> int:
        cand=cnt=0
        for x in nums:
            if cnt==0: cand=x
            cnt += 1 if x==cand else -1
        return cand
