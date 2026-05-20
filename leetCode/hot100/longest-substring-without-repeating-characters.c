#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
int lengthOfLongestSubstring(char* s){int last[256];for(int i=0;i<256;i++)last[i]=-1;int left=0,ans=0;for(int r=0;s[r];r++){unsigned char c=s[r];if(last[c]>=left)left=last[c]+1;last[c]=r;if(r-left+1>ans)ans=r-left+1;}return ans;}
