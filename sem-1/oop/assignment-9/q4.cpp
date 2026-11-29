/*
4. Create a class template ArrayOperations that stores an array of elements and provides 
functions to display the elements and find the largest element. 
*/

#include<iostream>
using namespace std;

template<class T>
class ArrayOperations {
    T arr[5];

public:
    void input() {
        cout << "Enter 5 elements: ";
        for(int i = 0; i < 5; i++) {
            cin >> arr[i];
        }
    }

    void display() {
        cout << "Array elements: ";
        for(int i = 0; i < 5; i++) {
            cout << arr[i] << " ";
        }
        cout << endl;
    }

    T largest() {
        T max = arr[0];

        for(int i = 1; i < 5; i++) {
            if(arr[i] > max) {
                max = arr[i];
            }
        }

        return max;
    }
};

int main() {
    ArrayOperations<int> a;

    a.input();
    a.display();

    cout << "Largest element = " << a.largest();

    return 0;
}
