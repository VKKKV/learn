from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def reverseKGroup(self, head: Optional[ListNode], k: int) -> Optional[ListNode]:
        d=ListNode(0,head); pre=d
        while True:
            end=pre
            for _ in range(k):
                end=end.next
                if not end: return d.next
            start,nxt=pre.next,end.next; end.next=None
            pre.next=self._rev(start); start.next=nxt; pre=start
    def _rev(self,node):
        pre=None
        while node:
            nxt=node.next; node.next=pre; pre=node; node=nxt
        return pre
