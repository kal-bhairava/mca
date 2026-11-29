/*
3. Implement a class template Calculator that stores two values and provides 
functions to perform addition, subtraction, multiplication, and division. 
*/
#include <iostream>
using namespace std;

template<class T>
class Calculator{
	T a, b;
	public:
		Calculator(T a, T b) : a(a), b(b) {}
		
		T addition(){
			return a+b;
		}
		T substraction(){
			return a-b;
		}
		T multiplication(){
			return a*b;
		}
		T devision(){
			return a/b;
		}
};

int main(){
	Calculator<int> c(10, 20);
	cout << c.addition() << endl << c.substraction() << endl << c.multiplication() << endl << c.devision();
	return 0;
}
