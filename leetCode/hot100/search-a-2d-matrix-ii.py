from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def searchMatrix(self, matrix: List[List[int]], target: int) -> bool:
        i,j=0,len(matrix[0])-1
        while i<len(matrix) and j>=0:
            if matrix[i][j]==target: return True
            if matrix[i][j]>target: j-=1
            else: i+=1
        return False
