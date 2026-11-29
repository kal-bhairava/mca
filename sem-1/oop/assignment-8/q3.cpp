/*
3. Write a program that accepts an integer and throws different exceptions if the number is negative or greater than 100.
Handle both exceptions separately. 
*/

#include<iostream>
using namespace std;

int main(){
	int age;
	cout << "Enter you rage : ";
	try{
		cin >> age;
		if(age < 0) throw "Negative age";
		if(age > 100) throw "Number greater then 100";
		cout << "Age is " << age;	
	}catch(const char* msg){
		cout << msg;
	}
	
	return 0;
}
