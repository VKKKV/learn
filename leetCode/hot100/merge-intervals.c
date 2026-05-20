#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int** merge(int** intervals,int n,int* col,int* returnSize,int** returnColumnSizes){qsort(intervals,n,sizeof(int*),cmpInterval);int**ans=malloc((n?n:1)*sizeof(int*));*returnColumnSizes=malloc((n?n:1)*sizeof(int));*returnSize=0;for(int i=0;i<n;i++){if(!*returnSize||ans[*returnSize-1][1]<intervals[i][0]){ans[*returnSize]=malloc(2*sizeof(int));ans[*returnSize][0]=intervals[i][0];ans[*returnSize][1]=intervals[i][1];(*returnColumnSizes)[*returnSize]=2;(*returnSize)++;}else if(intervals[i][1]>ans[*returnSize-1][1])ans[*returnSize-1][1]=intervals[i][1];}return ans;}
