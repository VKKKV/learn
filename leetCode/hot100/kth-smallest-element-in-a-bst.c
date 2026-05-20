#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
void kthDfs(struct TreeNode*r,int*k,int*ans){if(!r||!*k)return;kthDfs(r->left,k,ans);if(--*k==0){*ans=r->val;return;}kthDfs(r->right,k,ans);}int kthSmallest(struct TreeNode* r,int k){int ans=0;kthDfs(r,&k,&ans);return ans;}
