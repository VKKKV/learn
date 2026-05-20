#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
bool isMirror(struct TreeNode*a,struct TreeNode*b){return(!a&&!b)||(a&&b&&a->val==b->val&&isMirror(a->left,b->right)&&isMirror(a->right,b->left));}bool isSymmetric(struct TreeNode* r){return !r||isMirror(r->left,r->right);}
