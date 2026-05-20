from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def numIslands(self, grid: List[List[str]]) -> int:
        m,n=len(grid),len(grid[0]); ans=0
        def dfs(i,j):
            if i<0 or i>=m or j<0 or j>=n or grid[i][j]!="1": return
            grid[i][j]="0"
            for di,dj in ((1,0),(-1,0),(0,1),(0,-1)): dfs(i+di,j+dj)
        for i in range(m):
            for j in range(n):
                if grid[i][j]=="1": ans+=1; dfs(i,j)
        return ans
