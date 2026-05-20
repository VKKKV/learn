from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def setZeroes(self, matrix: List[List[int]]) -> None:
        m,n=len(matrix),len(matrix[0]); r0=any(matrix[0][j]==0 for j in range(n)); c0=any(matrix[i][0]==0 for i in range(m))
        for i in range(1,m):
            for j in range(1,n):
                if matrix[i][j]==0: matrix[i][0]=matrix[0][j]=0
        for i in range(1,m):
            for j in range(1,n):
                if matrix[i][0]==0 or matrix[0][j]==0: matrix[i][j]=0
        if r0: matrix[0][:]=[0]*n
        if c0:
            for i in range(m): matrix[i][0]=0
