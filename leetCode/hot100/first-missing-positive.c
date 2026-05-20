#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int firstMissingPositive(int* nums,int n){for(int i=0;i<n;i++)while(nums[i]>=1&&nums[i]<=n&&nums[nums[i]-1]!=nums[i]){int j=nums[i]-1,t=nums[i];nums[i]=nums[j];nums[j]=t;}for(int i=0;i<n;i++)if(nums[i]!=i+1)return i+1;return n+1;}
