from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def isValid(self, s: str) -> bool:
        mp={")":"(","]":"[","}":"{"}; st=[]
        for c in s:
            if c in mp.values(): st.append(c)
            elif not st or st.pop()!=mp[c]: return False
        return not st
