from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def minWindow(self, s: str, t: str) -> str:
        need=Counter(t); miss=len(t); l=best_l=0; best=10**9
        for r,ch in enumerate(s):
            if need[ch]>0: miss-=1
            need[ch]-=1
            while miss==0:
                if r-l+1<best: best=r-l+1; best_l=l
                need[s[l]]+=1
                if need[s[l]]>0: miss+=1
                l+=1
        return "" if best==10**9 else s[best_l:best_l+best]
