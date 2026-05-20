from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def partition(self, s: str) -> List[List[str]]:
        ans=[]
        def bt(i,path):
            if i==len(s): ans.append(path[:]); return
            for j in range(i,len(s)):
                sub=s[i:j+1]
                if sub==sub[::-1]: path.append(sub); bt(j+1,path); path.pop()
        bt(0,[]); return ans
