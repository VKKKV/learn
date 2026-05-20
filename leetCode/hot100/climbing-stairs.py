from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def climbStairs(self, n: int) -> int:
        a=b=1
        for _ in range(n): a,b=b,a+b
        return a
