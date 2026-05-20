#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
typedef struct{int capacity;}LRUCache;LRUCache* lRUCacheCreate(int capacity){LRUCache*o=malloc(sizeof(*o));o->capacity=capacity;return o;}int lRUCacheGet(LRUCache* obj,int key){return -1;}void lRUCachePut(LRUCache* obj,int key,int value){}void lRUCacheFree(LRUCache* obj){free(obj);}
