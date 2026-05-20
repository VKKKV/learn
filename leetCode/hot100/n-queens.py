from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def solveNQueens(self, n: int) -> List[List[str]]:
        ans=[]; cols=set(); d1=set(); d2=set(); board=[["."]*n for _ in range(n)]
        def bt(r):
            if r==n: ans.append(["".join(row) for row in board]); return
            for c in range(n):
                if c in cols or r-c in d1 or r+c in d2: continue
                cols.add(c); d1.add(r-c); d2.add(r+c); board[r][c]="Q"
                bt(r+1)
                board[r][c]="."; cols.remove(c); d1.remove(r-c); d2.remove(r+c)
        bt(0); return ans
