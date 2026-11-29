/*
2. Using a List- Write a program using list to insert elements at the beginning and end, remove an element, and display the list. 
*/

#include<iostream>
#include<list>
using namespace std;

int main() {
    list<int> l;

    l.push_back(10);
    l.push_back(20);
    l.push_back(30);

    l.push_front(5);

    cout << "List elements: ";
    for(list<int>::iterator itr = l.begin(); itr != l.end(); itr++) {
        cout << *itr << " ";
    }

    l.pop_front();

    cout << "\nAfter removing first element: ";
    for(list<int>::iterator itr = l.begin(); itr != l.end(); itr++) {
        cout << *itr << " ";
    }

    l.pop_back();

    cout << "\nAfter removing last element: ";
    for(list<int>::iterator itr = l.begin(); itr != l.end(); itr++) {
        cout << *itr << " ";
    }

    return 0;
}
