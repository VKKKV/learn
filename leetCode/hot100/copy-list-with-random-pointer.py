from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def copyRandomList(self, head: "Optional[Node]") -> "Optional[Node]":
        if not head: return None
        cur=head
        while cur:
            cur.next=Node(cur.val,cur.next); cur=cur.next.next
        cur=head
        while cur:
            if cur.random: cur.next.random=cur.random.next
            cur=cur.next.next
        cur=head; new=head.next
        while cur:
            cp=cur.next; cur.next=cp.next; cp.next=cp.next.next if cp.next else None; cur=cur.next
        return new
