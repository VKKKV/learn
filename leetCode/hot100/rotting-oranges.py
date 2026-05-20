from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def orangesRotting(self, grid: List[List[int]]) -> int:
        m,n=len(grid),len(grid[0]); q=deque(); fresh=0
        for i in range(m):
            for j in range(n):
                if grid[i][j]==2: q.append((i,j))
                elif grid[i][j]==1: fresh+=1
        t=0
        while q and fresh:
            for _ in range(len(q)):
                i,j=q.popleft()
                for di,dj in ((1,0),(-1,0),(0,1),(0,-1)):
                    x,y=i+di,j+dj
                    if 0<=x<m and 0<=y<n and grid[x][y]==1:
                        grid[x][y]=2; fresh-=1; q.append((x,y))
            t+=1
        return t if fresh==0 else -1
