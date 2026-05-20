from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def maxArea(self, height: List[int]) -> int:
        l,r=0,len(height)-1; ans=0
        while l<r:
            ans=max(ans,(r-l)*min(height[l],height[r]))
            if height[l]<height[r]: l+=1
            else: r-=1
        return ans
