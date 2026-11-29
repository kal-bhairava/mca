/*
1. Write a C++ program to divide two numbers.
If the denominator is zero, throw an exception and handle it using try and catch. 
*/

#include<iostream>

using namespace std;

int main(){
	float a,b;
	cin >> a >> b;
	try{
		if(b==0) throw "denominator is zero";
		cout << a/b;
	}catch(const char* msg){
		cout << msg;
	}
	return 0;
}
