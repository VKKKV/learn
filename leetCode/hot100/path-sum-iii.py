from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def pathSum(self, root: Optional[TreeNode], targetSum: int) -> int:
        cnt=defaultdict(int); cnt[0]=1
        def dfs(x,s):
            if not x: return 0
            s+=x.val; ans=cnt[s-targetSum]; cnt[s]+=1
            ans+=dfs(x.left,s)+dfs(x.right,s); cnt[s]-=1; return ans
        return dfs(root,0)
