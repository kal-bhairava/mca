#include <iostream>

using namespace std;

class Node{
	public:
		int data;
		Node* next;
		Node(int x) : data(x), next(NULL) {}
};

void insertAtEnd(Node*& head, int x){
	Node* newNode = new Node(x);
	
	if(head == NULL){
		head = newNode;
		return;
	}
	
	Node* temp = head;
	while(temp->next != NULL){
		temp = temp->next;
	}
	temp->next = newNode;
}

Node* findMiddle(Node* head){
	Node* slow = head;
	Node* fast = head;
	
	while(fast != NULL && fast->next != NULL){
		slow = slow->next;
		fast = fast->next->next;
	}
	
	return slow;
}

int main(){
	Node* head = NULL;
	
	for(int i = 1; i <= 5; i++){
		insertAtEnd(head, i);
	}
	
	Node* mid = findMiddle(head);
	
	cout << "Middle element : " << mid->data;
}
