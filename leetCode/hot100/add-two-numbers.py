from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def addTwoNumbers(self, l1: Optional[ListNode], l2: Optional[ListNode]) -> Optional[ListNode]:
        dummy=ListNode(); cur=dummy; carry=0
        while l1 or l2 or carry:
            s=carry+(l1.val if l1 else 0)+(l2.val if l2 else 0)
            carry=s//10; cur.next=ListNode(s%10); cur=cur.next
            l1=l1.next if l1 else None; l2=l2.next if l2 else None
        return dummy.next
