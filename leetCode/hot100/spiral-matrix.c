#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int* spiralOrder(int** a,int m,int* cs,int* returnSize){int n=cs[0],*ans=malloc(m*n*sizeof(int));*returnSize=0;int top=0,bot=m-1,l=0,r=n-1;while(top<=bot&&l<=r){for(int j=l;j<=r;j++)ans[(*returnSize)++]=a[top][j];top++;for(int i=top;i<=bot;i++)ans[(*returnSize)++]=a[i][r];r--;if(top<=bot){for(int j=r;j>=l;j--)ans[(*returnSize)++]=a[bot][j];bot--;}if(l<=r){for(int i=bot;i>=top;i--)ans[(*returnSize)++]=a[i][l];l++;}}return ans;}
