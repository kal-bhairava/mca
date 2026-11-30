#include <iostream>

using namespace std;

#define MAX 5

int stack[MAX];
int top = -1;

bool isEmpty(){
	return top == -1;
}

bool isFull(){
	return top == MAX - 1;
}

void push(int x){
	if(isFull()){
		cout << "Stack Overflow" << endl;
		return;
	}
	top++;
	stack[top] = x;
	cout << x << " pushed" << endl;
}

void pop(){
	if(isEmpty()){
		cout << "Stack Underflow" << endl;
		return;
	}
	cout << stack[top] << " popped" << endl;
	top--;
}

void peek(){
	if(isEmpty()){
		cout << "Stack is empty" << endl;
		return;
	}
	cout << "Top element is " << stack[top] << endl;
}

void display(){
	if(isEmpty()){
		cout << "Stack is empty" << endl;
		return;
	}
	cout << "Stack : ";
	for(int i = top; i >= 0; i--){
		cout << stack[i] << " ";
	}
	cout << endl;
}

int main(){
	int choice, x;
	
	while(true){
		cout << endl << "1. Push" << endl;
		cout << "2. Pop" << endl;
		cout << "3. isEmpty" << endl;
		cout << "4. isFull" << endl;
		cout << "5. Display" << endl;
		cout << "6. Peek" << endl;
		cout << "7. Exit" << endl;
		cout << "Enter choice : ";
		cin >> choice;
		
		switch(choice){
			case 1:
				cout << "Enter value : ";
				cin >> x;
				push(x);
				break;
			case 2:
				pop();
				break;
			case 3:
				if(isEmpty()) cout << "Stack is empty" << endl;
				else cout << "Stack is not empty" << endl;
				break;
			case 4:
				if(isFull()) cout << "Stack is full" << endl;
				else cout << "Stack is not full" << endl;
				break;
			case 5:
				display();
				break;
			case 6:
				peek();
				break;
			case 7:
				return 0;
			default:
				cout << "Invalid choice" << endl;
		}
	}
}
