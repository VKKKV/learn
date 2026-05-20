#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int diaAns;int dep(struct TreeNode*r){if(!r)return 0;int l=dep(r->left),rr=dep(r->right);if(l+rr>diaAns)diaAns=l+rr;return 1+(l>rr?l:rr);}int diameterOfBinaryTree(struct TreeNode* root){diaAns=0;dep(root);return diaAns;}
