/*
1. Write a function template maximum() that accepts two values and returns the greater value.
Test it with integers and floating-point numbers. 
*/

#include<iostream>
using namespace std;

template<class T>
T maximum(T a, T b){
	return a > b ? a : b;
}

int main(){
	cout << maximum(19, 20);
	cout << endl << maximum(10.2, 202.4);
	return 0;
}
