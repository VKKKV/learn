from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def diameterOfBinaryTree(self, root: Optional[TreeNode]) -> int:
        ans=0
        def dfs(x):
            nonlocal ans
            if not x: return 0
            l,r=dfs(x.left),dfs(x.right); ans=max(ans,l+r); return 1+max(l,r)
        dfs(root); return ans
