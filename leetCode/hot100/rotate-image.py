from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def rotate(self, matrix: List[List[int]]) -> None:
        n=len(matrix)
        for i in range(n):
            for j in range(i+1,n): matrix[i][j],matrix[j][i]=matrix[j][i],matrix[i][j]
        for row in matrix: row.reverse()
