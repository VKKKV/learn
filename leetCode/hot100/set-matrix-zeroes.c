#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
void setZeroes(int** a,int m,int* cs){int n=cs[0],r0=0,c0=0;for(int j=0;j<n;j++)if(!a[0][j])r0=1;for(int i=0;i<m;i++)if(!a[i][0])c0=1;for(int i=1;i<m;i++)for(int j=1;j<n;j++)if(!a[i][j])a[i][0]=a[0][j]=0;for(int i=1;i<m;i++)for(int j=1;j<n;j++)if(!a[i][0]||!a[0][j])a[i][j]=0;if(r0)for(int j=0;j<n;j++)a[0][j]=0;if(c0)for(int i=0;i<m;i++)a[i][0]=0;}
