#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
void rev(int*a,int l,int r){while(l<r){int t=a[l];a[l++]=a[r];a[r--]=t;}}void rotate(int* nums,int n,int k){if(!n)return;k%=n;rev(nums,0,n-1);rev(nums,0,k-1);rev(nums,k,n-1);}
