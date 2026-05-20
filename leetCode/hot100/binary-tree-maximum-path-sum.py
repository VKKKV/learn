from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def maxPathSum(self, root: Optional[TreeNode]) -> int:
        ans=-10**18
        def dfs(x):
            nonlocal ans
            if not x: return 0
            l=max(0,dfs(x.left)); r=max(0,dfs(x.right)); ans=max(ans,x.val+l+r); return x.val+max(l,r)
        dfs(root); return ans
