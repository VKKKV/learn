#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int same26(int*a,int*b){for(int i=0;i<26;i++)if(a[i]!=b[i])return 0;return 1;}int* findAnagrams(char*s,char*p,int* returnSize){int n=strlen(s),m=strlen(p);int*ans=malloc((n+1)*sizeof(int));*returnSize=0;int need[26]={0},win[26]={0};for(int i=0;i<m;i++)need[p[i]-97]++;for(int i=0;i<n;i++){win[s[i]-97]++;if(i>=m)win[s[i-m]-97]--;if(i>=m-1&&same26(need,win))ans[(*returnSize)++]=i-m+1;}return ans;}
