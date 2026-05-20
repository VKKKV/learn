from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def rob(self, nums: List[int]) -> int:
        a=b=0
        for x in nums: a,b=b,max(b,a+x)
        return b
