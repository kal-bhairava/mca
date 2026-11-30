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

bool isBalanced(string exp){
	top = -1;
	
	for(int i = 0; i < exp.length(); i++){
		char c = exp[i];
		
		if(c == '(' || c == '{' || c == '['){
			push(c);
		}else if(c == ')' || c == '}' || c == ']'){
			if(top == -1){
				return false;
			}
			
			char open = pop();
			
			if((c == ')' && open != '(') || (c == '}' && open != '{') || (c == ']' && open != '[')){
				return false;
			}
		}
	}
	
	return top == -1;
}

int main(){
	string exp1 = "{(a+b)*[c-d]}";
	string exp2 = "((a+b)*c]";
	
	if(isBalanced(exp1)) cout << exp1 << " is balanced" << endl;
	else cout << exp1 << " is not balanced" << endl;
	
	if(isBalanced(exp2)) cout << exp2 << " is balanced" << endl;
	else cout << exp2 << " is not balanced" << endl;
}
