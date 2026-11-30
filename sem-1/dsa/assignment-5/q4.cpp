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

Node* reverse(Node* head){
	Node* prev = NULL;
	Node* curr = head;
	Node* next = NULL;
	
	while(curr != NULL){
		next = curr->next;
		curr->next = prev;
		prev = curr;
		curr = next;
	}
	
	return prev;
}

void display(Node* head){
	Node* temp = head;
	while(temp != NULL){
		cout << temp->data << "->";
		temp = temp->next;
	}
	cout << "NULL" << endl;
}

int main(){
	Node* head = NULL;
	
	for(int i = 1; i <= 4; i++){
		insertAtEnd(head, i);
	}
	
	cout << "Original : ";
	display(head);
	
	head = reverse(head);
	
	cout << "Reversed : ";
	display(head);
}
