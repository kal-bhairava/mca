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

int precedence(char c){
	if(c == '^') return 3;
	if(c == '*' || c == '/') return 2;
	if(c == '+' || c == '-') return 1;
	return 0;
}

string infixToPostfix(string infix){
	string postfix = "";
	
	for(int i = 0; i < infix.length(); i++){
		char c = infix[i];
		
		if((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9')){
			postfix += c;
		}else if(c == '('){
			push(c);
		}else if(c == ')'){
			while(stack[top] != '('){
				postfix += pop();
			}
			pop();
		}else{
			while(top != -1 && precedence(stack[top]) >= precedence(c)){
				if(c == '^' && stack[top] == '^') break;
				postfix += pop();
			}
			push(c);
		}
	}
	
	while(top != -1){
		postfix += pop();
	}
	
	return postfix;
}

int main(){
	string infix = "A+B*(C^D-E)";
	
	cout << "Infix   : " << infix << endl;
	cout << "Postfix : " << infixToPostfix(infix);
}
