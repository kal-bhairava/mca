/*
3. Sorting and searching- Store integers in a vector.
Use the STL sort() algorithm to sort them and binary_search() to search for a given value. 
*/

#include<iostream>
#include<vector>
#include<algorithm>
using namespace std;

int main() {
    vector<int> v;

    v.push_back(50);
    v.push_back(10);
    v.push_back(40);
    v.push_back(20);
    v.push_back(30);

    sort(v.begin(), v.end());

    cout << "Sorted elements: ";
    for(vector<int>::iterator itr = v.begin(); itr != v.end(); itr++) {
        cout << *itr << " ";
    }

    int n;
    cout << "\nEnter value to search: ";
    cin >> n;

    if(binary_search(v.begin(), v.end(), n)) {
        cout << "Element found";
    }
    else {
        cout << "Element not found";
    }

    return 0;
}
