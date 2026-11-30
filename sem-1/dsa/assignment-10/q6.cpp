#include<iostream>
#include<unordered_set>

using namespace std;

class TreeNode {
    public:
        int data;
        TreeNode* left;
        TreeNode* right;
        TreeNode(int x) : data(x), left(NULL), right(NULL) {}
};

bool hasDuplicate(TreeNode* root, unordered_set<int>& seen) {
    if (root == NULL) return false;

    if (seen.find(root->data) != seen.end()) {
        return true;
    }
    seen.insert(root->data);

    return hasDuplicate(root->left, seen) || hasDuplicate(root->right, seen);
}

void check(TreeNode* root) {
    unordered_set<int> seen;

    if (hasDuplicate(root, seen)) {
        cout << "Duplicates Found" << endl;
    }
    else {
        cout << "No Duplicates" << endl;
    }
}

int main() {
    TreeNode* root1 = new TreeNode(1);
    root1->left = new TreeNode(2);
    root1->right = new TreeNode(3);
    root1->left->left = new TreeNode(4);
    root1->left->right = new TreeNode(2);
    root1->right->right = new TreeNode(5);

    TreeNode* root2 = new TreeNode(1);
    root2->left = new TreeNode(2);
    root2->right = new TreeNode(3);
    root2->left->left = new TreeNode(4);
    root2->left->right = new TreeNode(5);

    cout << "Tree 1: ";
    check(root1);

    cout << "Tree 2: ";
    check(root2);

    return 0;
}
