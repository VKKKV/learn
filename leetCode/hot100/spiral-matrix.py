from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def spiralOrder(self, matrix: List[List[int]]) -> List[int]:
        top,bot,l,r=0,len(matrix)-1,0,len(matrix[0])-1; ans=[]
        while top<=bot and l<=r:
            ans+=matrix[top][l:r+1]; top+=1
            for i in range(top,bot+1): ans.append(matrix[i][r])
            r-=1
            if top<=bot: ans+=matrix[bot][l:r+1][::-1]; bot-=1
            if l<=r:
                for i in range(bot,top-1,-1): ans.append(matrix[i][l])
                l+=1
        return ans
