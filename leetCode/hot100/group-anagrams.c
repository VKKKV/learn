#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
char*** groupAnagrams(char** strs,int strsSize,int* returnSize,int** returnColumnSizes){*returnSize=strsSize;char***ans=malloc((strsSize?strsSize:1)*sizeof(char**));*returnColumnSizes=malloc((strsSize?strsSize:1)*sizeof(int));for(int i=0;i<strsSize;i++){ans[i]=malloc(sizeof(char*));ans[i][0]=strs[i];(*returnColumnSizes)[i]=1;}return ans;}
