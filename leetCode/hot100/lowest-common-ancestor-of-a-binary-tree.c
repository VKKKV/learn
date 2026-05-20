#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
struct TreeNode* lowestCommonAncestor(struct TreeNode* root,struct TreeNode* p,struct TreeNode* q){if(!root||root==p||root==q)return root;struct TreeNode*l=lowestCommonAncestor(root->left,p,q),*r=lowestCommonAncestor(root->right,p,q);return l&&r?root:(l?l:r);}
