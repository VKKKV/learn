from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class MedianFinder:
    def __init__(self): self.small=[]; self.large=[]
    def addNum(self, num: int) -> None:
        heapq.heappush(self.small,-num); heapq.heappush(self.large,-heapq.heappop(self.small))
        if len(self.large)>len(self.small): heapq.heappush(self.small,-heapq.heappop(self.large))
    def findMedian(self) -> float:
        return -self.small[0] if len(self.small)>len(self.large) else (-self.small[0]+self.large[0])/2
