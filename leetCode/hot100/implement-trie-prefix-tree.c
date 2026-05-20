#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <limits.h>
struct ListNode{int val;struct ListNode*next;};
struct TreeNode{int val;struct TreeNode*left;struct TreeNode*right;};
struct Node{int val;struct Node*next;struct Node*random;};
static int cmpInt(const void*a,const void*b){int x=*(const int*)a,y=*(const int*)b;return (x>y)-(x<y);}
static int cmpInterval(const void*a,const void*b){int*x=*(int**)a,*y=*(int**)b;return (x[0]>y[0])-(x[0]<y[0]);}
typedef struct Trie{struct Trie* child[26];bool end;}Trie;Trie* trieCreate(){return calloc(1,sizeof(Trie));}void trieInsert(Trie* obj,char* word){for(int i=0;word[i];i++){int c=word[i]-97;if(!obj->child[c])obj->child[c]=trieCreate();obj=obj->child[c];}obj->end=true;}bool trieSearch(Trie* obj,char* word){for(int i=0;word[i];i++){int c=word[i]-97;if(!obj->child[c])return false;obj=obj->child[c];}return obj->end;}bool trieStartsWith(Trie* obj,char* pre){for(int i=0;pre[i];i++){int c=pre[i]-97;if(!obj->child[c])return false;obj=obj->child[c];}return true;}void trieFree(Trie* obj){free(obj);}
