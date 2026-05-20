#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
bool valid(struct TreeNode*r,long lo,long hi){return !r||(lo<r->val&&r->val<hi&&valid(r->left,lo,r->val)&&valid(r->right,r->val,hi));}bool isValidBST(struct TreeNode* r){return valid(r,LONG_MIN,LONG_MAX);}
