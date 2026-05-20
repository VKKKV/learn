#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
static struct ListNode* mergeListLocal(struct ListNode*a,struct ListNode*b){struct ListNode d,*c=&d;d.next=0;while(a&&b){if(a->val<b->val){c->next=a;a=a->next;}else{c->next=b;b=b->next;}c=c->next;}c->next=a?a:b;return d.next;}
static struct ListNode* reverseListLocal(struct ListNode* head){struct ListNode*pre=0,*cur=head;while(cur){struct ListNode*n=cur->next;cur->next=pre;pre=cur;cur=n;}return pre;}
struct ListNode* reverseKGroup(struct ListNode* head,int k){struct ListNode d={0,head},*pre=&d;while(1){struct ListNode*end=pre;for(int i=0;i<k&&end;i++)end=end->next;if(!end)break;struct ListNode*start=pre->next,*nxt=end->next;end->next=0;pre->next=reverseListLocal(start);start->next=nxt;pre=start;}return d.next;}
