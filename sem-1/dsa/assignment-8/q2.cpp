#include<iostream>

using namespace std;

class TreeNode{
	public:
		int data;
		TreeNode* left;
		TreeNode* right;
		TreeNode(int x) : data(x), left(NULL), right(NULL) {}
};

void add_node(TreeNode*& root, int val){
	if (root == NULL) {
        root = new TreeNode(val);
        return;
    }
    
	TreeNode* node = root;
	
	while (true) {
        if (val < node->data) {
            if (node->left == NULL) {
                node->left = new TreeNode(val);
                return;
            }
            node = node->left;
        }
        else {
            if (node->right == NULL) {
                node->right = new TreeNode(val);
                return;
            }
            node = node->right;
        }
    }
}

TreeNode* search(TreeNode* root, int key){
	TreeNode* node = root;
	while(node != NULL){
		if(node->data == key){
			return node;
		}
		else if(node->data > key){
			node = node->left;
		}
		else{
			node = node->right;
		}
	}
	return NULL;
}

int max_node(TreeNode* root){
	if(root == NULL){
		return -1;
	}
	
	TreeNode* node = root;
	while(node->right != NULL){
		node = node->right;
	}
	return node->data;
}

int min_node(TreeNode* root){
	if(root == NULL){
		return -1;
	}
	
	TreeNode* node = root;
	while(node->left != NULL){
		node = node->left;
	}
	return node->data;
}

int main(){
	TreeNode* root = NULL;
	add_node(root, 40);
	add_node(root, 20);
	add_node(root, 10);
	add_node(root, 30);
	
	if(search(root, 20) == NULL){
		cout << "Node does not exist";
	}else{
		cout << "Node found";
	}
	
	cout << endl << "Max elm of tree is " << max_node(root);
	cout << endl << "Min elm of tree is " << min_node(root);
}
