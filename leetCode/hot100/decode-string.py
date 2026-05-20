from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def decodeString(self, s: str) -> str:
        st=[]; cur=""; num=0
        for c in s:
            if c.isdigit(): num=num*10+int(c)
            elif c=="[": st.append((cur,num)); cur=""; num=0
            elif c=="]": pre,k=st.pop(); cur=pre+cur*k
            else: cur+=c
        return cur
