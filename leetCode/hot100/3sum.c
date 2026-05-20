#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int** threeSum(int* nums,int numsSize,int* returnSize,int** returnColumnSizes){qsort(nums,numsSize,sizeof(int),cmpInt);int cap=16;int**ans=malloc(cap*sizeof(int*));*returnColumnSizes=malloc(cap*sizeof(int));*returnSize=0;for(int i=0;i<numsSize-2;i++){if(i&&nums[i]==nums[i-1])continue;int l=i+1,r=numsSize-1;while(l<r){long s=(long)nums[i]+nums[l]+nums[r];if(s==0){if(*returnSize==cap){cap*=2;ans=realloc(ans,cap*sizeof(int*));*returnColumnSizes=realloc(*returnColumnSizes,cap*sizeof(int));}ans[*returnSize]=malloc(3*sizeof(int));ans[*returnSize][0]=nums[i];ans[*returnSize][1]=nums[l];ans[*returnSize][2]=nums[r];(*returnColumnSizes)[*returnSize]=3;(*returnSize)++;l++;r--;while(l<r&&nums[l]==nums[l-1])l++;while(l<r&&nums[r]==nums[r+1])r--;}else if(s<0)l++;else r--;}}return ans;}
