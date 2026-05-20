from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def generateParenthesis(self, n: int) -> List[str]:
        ans=[]
        def bt(s,l,r):
            if len(s)==2*n: ans.append(s); return
            if l<n: bt(s+"(",l+1,r)
            if r<l: bt(s+")",l,r+1)
        bt("",0,0); return ans
