#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int trap(int* h,int n){int l=0,r=n-1,lm=0,rm=0,ans=0;while(l<r){if(h[l]<h[r]){if(h[l]>lm)lm=h[l];else ans+=lm-h[l];l++;}else{if(h[r]>rm)rm=h[r];else ans+=rm-h[r];r--;}}return ans;}
