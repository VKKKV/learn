from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def letterCombinations(self, digits: str) -> List[str]:
        if not digits: return []
        mp={"2":"abc","3":"def","4":"ghi","5":"jkl","6":"mno","7":"pqrs","8":"tuv","9":"wxyz"}; ans=[]
        def bt(i,s):
            if i==len(digits): ans.append(s); return
            for c in mp[digits[i]]: bt(i+1,s+c)
        bt(0,""); return ans
