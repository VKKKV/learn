from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def lengthOfLongestSubstring(self, s: str) -> int:
        last={}; left=ans=0
        for right,ch in enumerate(s):
            if ch in last and last[ch]>=left: left=last[ch]+1
            last[ch]=right; ans=max(ans,right-left+1)
        return ans
