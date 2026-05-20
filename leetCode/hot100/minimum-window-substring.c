#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
char* minWindow(char*s,char*t){int need[128]={0},miss=0;for(int i=0;t[i];i++){need[(int)t[i]]++;miss++;}int l=0,bl=0,b=INT_MAX;for(int r=0;s[r];r++){if(need[(int)s[r]]>0)miss--;need[(int)s[r]]--;while(miss==0){if(r-l+1<b){b=r-l+1;bl=l;}need[(int)s[l]]++;if(need[(int)s[l]]>0)miss++;l++;}}if(b==INT_MAX){char*e=malloc(1);e[0]=0;return e;}char*ans=malloc(b+1);memcpy(ans,s+bl,b);ans[b]=0;return ans;}
