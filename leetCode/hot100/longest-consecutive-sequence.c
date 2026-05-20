#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int longestConsecutive(int* nums,int numsSize){if(!numsSize)return 0;qsort(nums,numsSize,sizeof(int),cmpInt);int ans=1,cur=1;for(int i=1;i<numsSize;i++){if(nums[i]==nums[i-1])continue; if(nums[i]==nums[i-1]+1)cur++;else cur=1;if(cur>ans)ans=cur;}return ans;}
