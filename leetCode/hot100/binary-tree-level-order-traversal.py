from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def levelOrder(self, root: Optional[TreeNode]) -> List[List[int]]:
        if not root: return []
        q=deque([root]); ans=[]
        while q:
            level=[]
            for _ in range(len(q)):
                n=q.popleft(); level.append(n.val)
                if n.left: q.append(n.left)
                if n.right: q.append(n.right)
            ans.append(level)
        return ans
