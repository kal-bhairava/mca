/*
5. Create a class template Pair that stores two values, which may have different data types.
Implement functions to display both values. Test it with an integer and a string. 
*/

#include<iostream>
#include<string>
using namespace std;

template<class T1, class T2>
class Pair {
    T1 a;
    T2 b;

public:
    Pair(T1 x, T2 y) {
        a = x;
        b = y;
    }

    void display() {
        cout << "First value = " << a << endl;
        cout << "Second value = " << b << endl;
    }
};

int main() {
    Pair<int, string> p(10, "Hello");

    p.display();

    return 0;
}
