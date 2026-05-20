from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Solution:
    def findMedianSortedArrays(self, nums1: List[int], nums2: List[int]) -> float:
        a,b=nums1,nums2
        if len(a)>len(b): a,b=b,a
        m,n=len(a),len(b); l,r=0,m
        while True:
            i=(l+r)//2; j=(m+n+1)//2-i
            al=a[i-1] if i else float("-inf"); ar=a[i] if i<m else float("inf")
            bl=b[j-1] if j else float("-inf"); br=b[j] if j<n else float("inf")
            if al<=br and bl<=ar:
                return max(al,bl) if (m+n)%2 else (max(al,bl)+min(ar,br))/2
            if al>br: r=i-1
            else: l=i+1
