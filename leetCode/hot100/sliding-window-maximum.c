#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int* maxSlidingWindow(int* nums,int n,int k,int* returnSize){int*out=malloc((n-k+1)*sizeof(int)),*q=malloc(n*sizeof(int)),h=0,t=0;*returnSize=0;for(int i=0;i<n;i++){while(h<t&&nums[q[t-1]]<=nums[i])t--;q[t++]=i;if(q[h]<=i-k)h++;if(i>=k-1)out[(*returnSize)++]=nums[q[h]];}free(q);return out;}
