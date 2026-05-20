from typing import *
from collections import *
from bisect import *
from functools import *
import heapq

class Trie:
    def __init__(self):
        self.ch={}; self.end=False
    def insert(self, word: str) -> None:
        node=self
        for c in word: node=node.ch.setdefault(c,Trie())
        node.end=True
    def search(self, word: str) -> bool:
        node=self
        for c in word:
            if c not in node.ch: return False
            node=node.ch[c]
        return node.end
    def startsWith(self, prefix: str) -> bool:
        node=self
        for c in prefix:
            if c not in node.ch: return False
            node=node.ch[c]
        return True
