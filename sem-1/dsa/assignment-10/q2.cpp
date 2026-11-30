#include<iostream>
#include<vector>
#include<unordered_set>

using namespace std;

vector<int> commonElements(vector<int>& A, vector<int>& B) {
    unordered_set<int> setA(A.begin(), A.end());
    vector<int> result;

    for (int num : B) {
        if (setA.find(num) != setA.end()) {
            result.push_back(num);
            setA.erase(num);
        }
    }

    return result;
}

int main() {
    vector<int> A = {1, 2, 3, 4};
    vector<int> B = {3, 4, 5, 6};

    vector<int> common = commonElements(A, B);

    cout << "Common elements: ";
    for (int i = 0; i < (int)common.size(); i++) {
        cout << common[i];
        if (i != (int)common.size() - 1) cout << ", ";
    }
    cout << endl;

    return 0;
}
