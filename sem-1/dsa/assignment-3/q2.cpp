#include <iostream>
#include <string>

using namespace std;

#define MAX 100

char stack[MAX];
int top = -1;

void push(char c){
	top++;
	stack[top] = c;
}

char pop(){
	char c = stack[top];
	top--;
	return c;
}

int main(){
	string str = "DataStructure";
	string rev = "";
	
	for(int i = 0; i < str.length(); i++){
		push(str[i]);
	}
	
	while(top != -1){
		rev += pop();
	}
	
	cout << "Original : " << str << endl;
	cout << "Reversed : " << rev;
}
