from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def reverseList(self, head: Optional[ListNode]) -> Optional[ListNode]:
        pre=None; cur=head
        while cur:
            nxt=cur.next; cur.next=pre; pre=cur; cur=nxt
        return pre
