#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int* twoSum(int* nums,int numsSize,int target,int* returnSize){int*ans=malloc(2*sizeof(int));*returnSize=0;for(int i=0;i<numsSize;i++)for(int j=i+1;j<numsSize;j++)if(nums[i]+nums[j]==target){ans[0]=i;ans[1]=j;*returnSize=2;return ans;}return ans;}
