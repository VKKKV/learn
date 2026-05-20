from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def removeNthFromEnd(self, head: Optional[ListNode], n: int) -> Optional[ListNode]:
        dummy=ListNode(0,head); fast=slow=dummy
        for _ in range(n): fast=fast.next
        while fast.next: fast=fast.next; slow=slow.next
        slow.next=slow.next.next
        return dummy.next
