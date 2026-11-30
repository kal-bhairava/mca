#include <iostream>

using namespace std;

#define MAX 5

int queue[MAX];
int front = -1;
int rear = -1;

bool isEmpty(){
	return front == -1 || front > rear;
}

bool isFull(){
	return rear == MAX - 1;
}

void enqueue(int x){
	if(isFull()){
		cout << "Queue Overflow" << endl;
		return;
	}
	if(front == -1){
		front = 0;
	}
	rear++;
	queue[rear] = x;
	cout << x << " enqueued" << endl;
}

void dequeue(){
	if(isEmpty()){
		cout << "Queue Underflow" << endl;
		return;
	}
	cout << queue[front] << " dequeued" << endl;
	front++;
}

void peek(){
	if(isEmpty()){
		cout << "Queue is empty" << endl;
		return;
	}
	cout << "Front element is " << queue[front] << endl;
}

void display(){
	if(isEmpty()){
		cout << "Queue is empty" << endl;
		return;
	}
	cout << "Queue : ";
	for(int i = front; i <= rear; i++){
		cout << queue[i] << " ";
	}
	cout << endl;
}

int main(){
	int choice, x;
	
	while(true){
		cout << endl << "1. Enqueue" << endl;
		cout << "2. Dequeue" << endl;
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
				enqueue(x);
				break;
			case 2:
				dequeue();
				break;
			case 3:
				if(isEmpty()) cout << "Queue is empty" << endl;
				else cout << "Queue is not empty" << endl;
				break;
			case 4:
				if(isFull()) cout << "Queue is full" << endl;
				else cout << "Queue is not full" << endl;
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
