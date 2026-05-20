from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def swapPairs(self, head: Optional[ListNode]) -> Optional[ListNode]:
        d=ListNode(0,head); p=d
        while p.next and p.next.next:
            a,b=p.next,p.next.next; p.next=b; a.next=b.next; b.next=a; p=a
        return d.next
