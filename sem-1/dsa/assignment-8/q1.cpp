#include<iostream>

using namespace std;

template<class T>
class TreeNode{
	public:
		T data;
		TreeNode<T>* left;
		TreeNode<T>* right;
		TreeNode(T x) : data(x), left(NULL), right(NULL) {}
};

template<class T>
void in_order_traversal(TreeNode<T>* root){
	if(root == NULL) return;
	
	in_order_traversal(root->left);
	cout << " " << root->data;
	in_order_traversal(root->right);
}

template<class T>
void pre_order_traversal(TreeNode<T>* root){
	if(root == NULL) return;
	
	cout << root->data;
	in_order_traversal(root->left);
	in_order_traversal(root->right);
}

template<class T>
void post_order_traversal(TreeNode<T>* root){
	if(root == NULL) return;
	
	in_order_traversal(root->left);
	in_order_traversal(root->right);
	cout << root->data;
}

int main(){
	TreeNode<int>* root = new TreeNode<int>(10);
	root->left = new TreeNode<int>(20);
	root->right = new TreeNode<int>(30);
	
	root->left->right = new TreeNode<int>(40);
	
	cout << "In order" << endl;
	in_order_traversal(root);
	cout << endl << "Pre order" << endl;
	pre_order_traversal(root);
	cout << endl << "Post order" << endl;
	post_order_traversal(root);
	return 0;
}
