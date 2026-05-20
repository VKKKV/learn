from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def isSymmetric(self, root: Optional[TreeNode]) -> bool:
        def f(a,b): return (not a and not b) or (a and b and a.val==b.val and f(a.left,b.right) and f(a.right,b.left))
        return f(root.left,root.right) if root else True
