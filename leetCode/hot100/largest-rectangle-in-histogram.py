from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def largestRectangleArea(self, heights: List[int]) -> int:
        st=[]; ans=0
        for i,h in enumerate(heights+[0]):
            while st and heights[st[-1]]>h:
                ht=heights[st.pop()]; l=st[-1] if st else -1; ans=max(ans,ht*(i-l-1))
            st.append(i)
        return ans
