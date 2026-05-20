from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def rightSideView(self, root: Optional[TreeNode]) -> List[int]:
        if not root: return []
        q=deque([root]); ans=[]
        while q:
            ans.append(q[-1].val)
            for _ in range(len(q)):
                n=q.popleft();
                if n.left: q.append(n.left)
                if n.right: q.append(n.right)
        return ans
