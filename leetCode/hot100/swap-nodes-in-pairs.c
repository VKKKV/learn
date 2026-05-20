#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
struct ListNode* swapPairs(struct ListNode* head){struct ListNode d={0,head},*p=&d;while(p->next&&p->next->next){struct ListNode*a=p->next,*b=a->next;p->next=b;a->next=b->next;b->next=a;p=a;}return d.next;}
