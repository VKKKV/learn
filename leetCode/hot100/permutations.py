from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def permute(self, nums: List[int]) -> List[List[int]]:
        ans=[]
        def bt(path,rest):
            if not rest: ans.append(path[:]); return
            for i,x in enumerate(rest): bt(path+[x], rest[:i]+rest[i+1:])
        bt([],nums); return ans
