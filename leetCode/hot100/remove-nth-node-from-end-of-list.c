#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
struct ListNode* removeNthFromEnd(struct ListNode* head,int n){struct ListNode d={0,head},*f=&d,*s=&d;for(int i=0;i<n;i++)f=f->next;while(f->next){f=f->next;s=s->next;}s->next=s->next->next;return d.next;}
