from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def kthSmallest(self, root: Optional[TreeNode], k: int) -> int:
        st=[]
        while True:
            while root: st.append(root); root=root.left
            root=st.pop(); k-=1
            if k==0: return root.val
            root=root.right
