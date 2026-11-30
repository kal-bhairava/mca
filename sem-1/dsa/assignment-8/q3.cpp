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
        if(val == node->data){
        	break;
		}
		else if (val < node->data) {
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

TreeNode* min_node(TreeNode* root){
	if(root == NULL){
		return NULL;
	}
	
	TreeNode* node = root;
	while(node->left != NULL){
		node = node->left;
	}
	return root;
}

void delete_node(TreeNode*& root, int key){
	if (root == NULL) {
        return;
    }

    if (key < root->data) {
        delete_node(root->left, key);
    }
    else if (key > root->data) {
        delete_node(root->right, key);
    }
    else {
        if (root->left == NULL && root->right == NULL) {
            delete root;
            root = NULL;
        }
        else if (root->left == NULL) {
            TreeNode* temp = root;
            root = root->right;
            delete temp;
        }
        else if (root->right == NULL) {
            TreeNode* temp = root;
            root = root->left;
            delete temp;
        }
        else {
            TreeNode* temp = min_node(root->right);

            root->data = temp->data;

            delete_node(root->right, temp->data);
        }
}
}

int max_depth(TreeNode* root) {
    if (root == NULL) {
        return 0;
    }

    int left = max_depth(root->left);
    int right = max_depth(root->right);

    return 1 + max(left, right);
}

int min_depth(TreeNode* root) {
    if (root == NULL) {
        return 0;
    }

    if (root->left == NULL) {
        return 1 + min_depth(root->right);
    }

    if (root->right == NULL) {
        return 1 + min_depth(root->left);
    }

    int left = min_depth(root->left);
    int right = min_depth(root->right);

    return 1 + min(left, right);
}


int main() {
    TreeNode* root = NULL;

    add_node(root, 40);
    add_node(root, 20);
    add_node(root, 60);
    add_node(root, 10);
    add_node(root, 30);
    add_node(root, 50);
    add_node(root, 70);
    add_node(root, 80);

    cout << "Maximum depth: " << max_depth(root) << endl;
    cout << "Minimum depth: " << min_depth(root) << endl;


    delete_node(root, 60);

    cout << "\nAfter deleting 60:" << endl;
    cout << "Maximum depth: " << max_depth(root) << endl;
    cout << "Minimum depth: " << min_depth(root) << endl;


    return 0;
}
