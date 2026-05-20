from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def sortList(self, head: Optional[ListNode]) -> Optional[ListNode]:
        if not head or not head.next: return head
        slow,fast=head,head.next
        while fast and fast.next: slow=slow.next; fast=fast.next.next
        mid=slow.next; slow.next=None
        return self._merge(self.sortList(head), self.sortList(mid))
    def _merge(self,a,b):
        d=ListNode(); c=d
        while a and b:
            if a.val<b.val: c.next=a; a=a.next
            else: c.next=b; b=b.next
            c=c.next
        c.next=a or b; return d.next
