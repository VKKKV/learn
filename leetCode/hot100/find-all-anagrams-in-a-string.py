from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def findAnagrams(self, s: str, p: str) -> List[int]:
        n,m=len(s),len(p)
        if n<m: return []
        need=[0]*26; win=[0]*26; ans=[]
        for c in p: need[ord(c)-97]+=1
        for i,c in enumerate(s):
            win[ord(c)-97]+=1
            if i>=m: win[ord(s[i-m])-97]-=1
            if win==need: ans.append(i-m+1)
        return ans
