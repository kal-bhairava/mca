/*
3. Create a class Number containing an integer data member value.
Create two objects and overload the binary + operator to add the values stored in the two objects. Display the result. 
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
		
		int get(){
			return value;
		}
};

int main(){
	
	Number a(10),b(20);
	a+b;
	cout << a.get();
	return 0;
}
