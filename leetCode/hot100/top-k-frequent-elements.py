from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def topKFrequent(self, nums: List[int], k: int) -> List[int]:
        return [x for x,_ in Counter(nums).most_common(k)]
