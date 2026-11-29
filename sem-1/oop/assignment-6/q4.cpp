/*
4. Create a class Number containing an integer data member. 
Create two objects and overload the following operators: 
	+ to add the values.
	- to subtract the values. 
Display the results of both operations. 
*/

#include <iostream>

using namespace std;

class Number{
	int value;
	public:
		Number(int val) : value(val) {}
		
		void operator+(Number a){
			this->value += a.get();
		}
		
		void operator-(Number a){
			this->value -= a.get();
		}
		
		int get(){
			return value;
		}
};

int main(){
	
	Number a(10),b(20);
	a+b;
	cout << a.get();
	a-b;
	cout << endl << a.get();
	return 0;
}
