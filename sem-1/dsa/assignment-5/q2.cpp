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

int countKey(Node* head, int key){
	int count = 0;
	Node* temp = head;
	
	while(temp != NULL){
		if(temp->data == key){
			count++;
		}
		temp = temp->next;
	}
	
	return count;
}

void deleteKey(Node*& head, int key){
	while(head != NULL && head->data == key){
		Node* del = head;
		head = head->next;
		delete del;
	}
	
	Node* temp = head;
	while(temp != NULL && temp->next != NULL){
		if(temp->next->data == key){
			Node* del = temp->next;
			temp->next = del->next;
			delete del;
		}else{
			temp = temp->next;
		}
	}
}

void display(Node* head){
	Node* temp = head;
	while(temp != NULL){
		cout << temp->data;
		if(temp->next != NULL) cout << "->";
		temp = temp->next;
	}
	cout << endl;
}

int main(){
	Node* head = NULL;
	int arr[] = {1, 2, 1, 2, 1, 3, 1};
	int key = 1;
	
	for(int i = 0; i < 7; i++){
		insertAtEnd(head, arr[i]);
	}
	
	cout << "Linked List : ";
	display(head);
	
	cout << "Count : " << countKey(head, key) << endl;
	
	deleteKey(head, key);
	
	cout << "Updated Linked List : ";
	display(head);
}
