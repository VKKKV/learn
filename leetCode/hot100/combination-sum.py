from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def combinationSum(self, candidates: List[int], target: int) -> List[List[int]]:
        candidates.sort(); ans=[]
        def bt(start,rem,path):
            if rem==0: ans.append(path[:]); return
            for i in range(start,len(candidates)):
                if candidates[i]>rem: break
                path.append(candidates[i]); bt(i,rem-candidates[i],path); path.pop()
        bt(0,target,[]); return ans
