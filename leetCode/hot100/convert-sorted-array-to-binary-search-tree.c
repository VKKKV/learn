#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
struct TreeNode* buildBST(int*a,int l,int r){if(l>r)return 0;int m=(l+r)/2;struct TreeNode*n=malloc(sizeof(*n));n->val=a[m];n->left=buildBST(a,l,m-1);n->right=buildBST(a,m+1,r);return n;}struct TreeNode* sortedArrayToBST(int* nums,int n){return buildBST(nums,0,n-1);}
