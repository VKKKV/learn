from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def searchMatrix(self, matrix: List[List[int]], target: int) -> bool:
        m,n=len(matrix),len(matrix[0]); l,r=0,m*n-1
        while l<=r:
            mid=(l+r)//2; x=matrix[mid//n][mid%n]
            if x==target: return True
            if x<target: l=mid+1
            else: r=mid-1
        return False
