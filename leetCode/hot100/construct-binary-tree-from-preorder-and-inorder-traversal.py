from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def buildTree(self, preorder: List[int], inorder: List[int]) -> Optional[TreeNode]:
        pos={v:i for i,v in enumerate(inorder)}
        def f(pl,pr,il,ir):
            if pl>pr: return None
            root=TreeNode(preorder[pl]); k=pos[root.val]; left=k-il
            root.left=f(pl+1,pl+left,il,k-1); root.right=f(pl+left+1,pr,k+1,ir); return root
        return f(0,len(preorder)-1,0,len(inorder)-1)
