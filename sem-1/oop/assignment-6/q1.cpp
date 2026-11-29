/*
1. Create a class Counter with an integer data member count. Overload the unary ++ operator to increase the value of count by 
Create an object and display its value before and after applying ++. 
*/

#include <iostream>

using namespace std;

class Counter{
	int value;
	public:
		Counter() : value(0) {}
		
		void operator++(int){
			this->value += 1;
		}
		
		int get(){
			return value;
		}
};

int main(){
	
	Counter c;
	cout << c.get();
	c++;
	cout << endl << c.get();
	return 0;
}
