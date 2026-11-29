/*
2. Create a base class Animal with a virtual function sound().
Derive classes Dog and Cat that override sound() to display their respective sounds.
Call the functions using base-class pointers. 
*/

#include<iostream>
using namespace std;

class Animal{
	public:
		void virtual sound () {}
};

class Dog : Animal{
	public:
		void sound(){
			cout << endl << "Bark";
		}
};

class Cat : Animal{
	public:
		void sound(){
			cout << endl << "Meow";
		}
};

int main(){
	Dog d;
	Cat c;
	
	d.sound();
	c.sound();
	return 0;
}
