#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
struct ListNode* detectCycle(struct ListNode* head){struct ListNode*s=head,*f=head;while(f&&f->next){s=s->next;f=f->next->next;if(s==f){struct ListNode*p=head;while(p!=s){p=p->next;s=s->next;}return p;}}return 0;}
