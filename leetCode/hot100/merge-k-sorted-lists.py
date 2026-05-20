from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

import heapq
class Solution:
    def mergeKLists(self, lists: List[Optional[ListNode]]) -> Optional[ListNode]:
        h=[]
        for i,node in enumerate(lists):
            if node: heapq.heappush(h,(node.val,i,node))
        d=ListNode(); c=d
        while h:
            _,i,node=heapq.heappop(h); c.next=node; c=c.next
            if node.next: heapq.heappush(h,(node.next.val,i,node.next))
        return d.next
