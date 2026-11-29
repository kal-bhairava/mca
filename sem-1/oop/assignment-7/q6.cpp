/*
6. Create a base class Person with a virtual destructor and a derived class Student with its own destructor.
Create a dynamically allocated Student object using a base-class pointer and delete it.
Observe and explain the order in which the destructors execute. 
*/

#include <iostream>
using namespace std;
class Person;

class Person {
public:
    virtual ~Person() {
        cout << "Person destructor called" << endl;
    }
};

class Student : public Person {
public:
    ~Student() {
        cout << "Student destructor called" << endl;
    }
};

int main() {
    Person *ptr = new Student();

    delete ptr;

    return 0;
}
