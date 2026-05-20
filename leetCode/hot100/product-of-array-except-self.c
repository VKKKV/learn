#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int* productExceptSelf(int* nums,int n,int* returnSize){int*ans=malloc(n*sizeof(int));*returnSize=n;int p=1;for(int i=0;i<n;i++){ans[i]=p;p*=nums[i];}p=1;for(int i=n-1;i>=0;i--){ans[i]*=p;p*=nums[i];}return ans;}
