/*
1. Using a vector- Write a C++ program using vector to store five integers, display all elements, and calculate their sum. 
*/

#include<iostream>
#include<vector>
using namespace std;

int main(){
	vector<int> a;
	
	a.push_back(1);
    a.push_back(2);
    a.push_back(3);
    a.push_back(4);
    a.push_back(5);
    
	int sum = 0;

    for(vector<int>::iterator itr = a.begin(); itr != a.end(); itr++) {
        cout << *itr << " ";
        sum += *itr;
    }
    
    cout << endl << sum;

    return 0;
}
