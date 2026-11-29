/*
1. Create a base class with a function show() that prints "Current month is October".
Create a derived class that overrides the show() function to print "Next month will be November". 
Create objects of both classes and call their functions. 
*/

#include<iostream>
using namespace std;

class Base{
	public:
		void show(){
			cout << endl <<  "Current month is October";
		}
};

class Derived : Base{
	public: 
		void show(){
			cout << endl << "Next month will be november";
		}
};

int main(){
	Base b;
	Derived d;
	b.show();
	d.show();
	return 0;
}
