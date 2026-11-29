/*
4. Using stack and Queue- 
Write a program to demonstrate the operations push(), pop(), and top() using stack, and push(), pop(), and front() using queue. 
*/

#include<iostream>
#include<stack>
#include<queue>
using namespace std;

int main() {
    stack<int> s;
    queue<int> q;

    s.push(10);
    s.push(20);
    s.push(30);

    cout << "Stack top: " << s.top() << endl;

    s.pop();

    cout << "Stack top after pop: " << s.top() << endl;

    q.push(10);
    q.push(20);
    q.push(30);

    cout << "\nQueue front: " << q.front() << endl;

    q.pop();

    cout << "Queue front after pop: " << q.front() << endl;

    return 0;
}
