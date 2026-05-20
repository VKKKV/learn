from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def longestPalindrome(self, s: str) -> str:
        ans=""
        for c in range(len(s)):
            for l,r in ((c,c),(c,c+1)):
                while l>=0 and r<len(s) and s[l]==s[r]: l-=1; r+=1
                if r-l-1>len(ans): ans=s[l+1:r]
        return ans
