from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def isValidBST(self, root: Optional[TreeNode]) -> bool:
        def f(x,lo,hi): return not x or (lo<x.val<hi and f(x.left,lo,x.val) and f(x.right,x.val,hi))
        return f(root,float("-inf"),float("inf"))
