from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def invertTree(self, root: Optional[TreeNode]) -> Optional[TreeNode]:
        if root: root.left,root.right=self.invertTree(root.right),self.invertTree(root.left)
        return root
