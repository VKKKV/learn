from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def inorderTraversal(self, root: Optional[TreeNode]) -> List[int]:
        return self.inorderTraversal(root.left)+[root.val]+self.inorderTraversal(root.right) if root else []
