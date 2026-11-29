/*
6. Implement a class template Stack using an array.
Include functions push(), pop(), and display(). Handle stack overflow and underflow conditions. 
*/

#include<iostream>
using namespace std;

template<class T>
class Stack {
    T arr[5];
    int top;

public:
    Stack() {
        top = -1;
    }

    void push(T x) {
        if(top == 4) {
            cout << "Stack Overflow" << endl;
        }
        else {
            arr[++top] = x;
            cout << "Element pushed: " << x << endl;
        }
    }

    void pop() {
        if(top == -1) {
            cout << "Stack Underflow" << endl;
        }
        else {
            cout << "Element popped: " << arr[top--] << endl;
        }
    }

    void display() {
        if(top == -1) {
            cout << "Stack is empty" << endl;
        }
        else {
            cout << "Stack elements: ";
            for(int i = top; i >= 0; i--) {
                cout << arr[i] << " ";
            }
            cout << endl;
        }
    }
};

int main() {
    Stack<int> s;

    s.push(10);
    s.push(20);
    s.push(30);

    s.display();

    s.pop();

    s.display();

    return 0;
}
