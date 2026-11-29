/*
4. Write a program to access an element of an array.
Throw and handle an exception if the entered index is outside the valid range. 
*/

#include<iostream>
using namespace std;

int main() {
    int arr[5] = {10, 20, 30, 40, 50};
    int index;

    cout << "Enter array index: ";
    cin >> index;

    try {
        if(index < 0 || index >= 5)
            throw "Invalid index";

        cout << "Element = " << arr[index];
    }
    catch(const char* msg) {
        cout << msg;
    }

    return 0;
}
