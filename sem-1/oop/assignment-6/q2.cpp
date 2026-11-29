/*
2. Create a class Number with an integer data member value. Overload the unary -- operator to decrease the value of the object by 1
. Display the value before and after applying the operator. 
*/

#include <iostream>

using namespace std;

class Counter{
	int value;
	public:
		Counter() : value(0) {}
		
		void operator--(int){
			this->value -= 1;
		}
		
		int get(){
			return value;
		}
};

int main(){
	
	Counter c;
	cout << c.get();
	c--;
	cout << endl << c.get();
	return 0;
}
