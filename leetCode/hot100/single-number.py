from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def singleNumber(self, nums: List[int]) -> int:
        ans=0
        for x in nums: ans^=x
        return ans
