from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def rotate(self, nums: List[int], k: int) -> None:
        k%=len(nums); nums[:]=nums[-k:]+nums[:-k]
