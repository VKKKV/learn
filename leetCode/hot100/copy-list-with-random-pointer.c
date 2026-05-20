#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
struct Node* copyRandomList(struct Node* head){if(!head)return 0;for(struct Node*c=head;c;c=c->next->next){struct Node*n=malloc(sizeof(*n));n->val=c->val;n->random=0;n->next=c->next;c->next=n;}for(struct Node*c=head;c;c=c->next->next)if(c->random)c->next->random=c->random->next;struct Node*new=head->next;for(struct Node*c=head;c;){struct Node*n=c->next;c->next=n->next;n->next=n->next?n->next->next:0;c=c->next;}return new;}
