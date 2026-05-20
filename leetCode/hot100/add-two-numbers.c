#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
struct ListNode* addTwoNumbers(struct ListNode*a,struct ListNode*b){struct ListNode d,*c=&d;d.next=0;int carry=0;while(a||b||carry){int s=carry+(a?a->val:0)+(b?b->val:0);carry=s/10;struct ListNode*n=malloc(sizeof(*n));n->val=s%10;n->next=0;c->next=n;c=n;if(a)a=a->next;if(b)b=b->next;}return d.next;}
