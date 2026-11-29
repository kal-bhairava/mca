/*
2. Write a program to input a person's age.
Throw an exception if the age is negative and display an appropriate error message. 
*/

#include<iostream>
using namespace std;

int main(){
	int age;
	cout << "Enter you rage : ";
	try{
		cin >> age;
		if(age < 0) throw "Negative age";
		cout << "Age is " << age;	
	}catch(const char* msg){
		cout << msg;
	}
	
	return 0;
}
