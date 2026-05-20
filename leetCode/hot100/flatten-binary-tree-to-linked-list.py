from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def flatten(self, root: Optional[TreeNode]) -> None:
        cur=root
        while cur:
            if cur.left:
                p=cur.left
                while p.right: p=p.right
                p.right=cur.right; cur.right=cur.left; cur.left=None
            cur=cur.right
