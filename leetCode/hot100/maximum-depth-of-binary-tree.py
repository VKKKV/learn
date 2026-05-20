from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def maxDepth(self, root: Optional[TreeNode]) -> int:
        return 0 if not root else 1+max(self.maxDepth(root.left),self.maxDepth(root.right))
