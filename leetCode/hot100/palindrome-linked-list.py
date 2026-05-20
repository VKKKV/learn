from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def isPalindrome(self, head: Optional[ListNode]) -> bool:
        vals=[]
        while head: vals.append(head.val); head=head.next
        return vals==vals[::-1]
