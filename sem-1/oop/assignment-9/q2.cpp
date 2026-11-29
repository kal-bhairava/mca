/*
2. Write a function template swapValues() to exchange two values.
Demonstrate it using integers and characters. 
*/

#include<iostream>
using namespace std;

template<class T>
void swapValues(T &a, T &b) {
    T temp = a;
    a = b;
    b = temp;
}

int main() {
    int a = 10, b = 20;
    swapValues(a, b);
    cout << a << " " << b;

    char x = 'a', y = 'b';
    swapValues(x, y);
    cout << endl << x << " " << y;

    return 0;
}
