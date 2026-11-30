#include <iostream>

using namespace std;

class Node{
	public:
		int data;
		Node* next;
		Node(int x) : data(x), next(NULL) {}
};

Node* head = NULL;

void insertAtBeginning(int x){
	Node* newNode = new Node(x);
	newNode->next = head;
	head = newNode;
}

void insertAtEnd(int x){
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

void insertBefore(int key, int x){
	if(head == NULL){
		cout << "List is empty" << endl;
		return;
	}
	
	if(head->data == key){
		insertAtBeginning(x);
		return;
	}
	
	Node* temp = head;
	while(temp->next != NULL && temp->next->data != key){
		temp = temp->next;
	}
	
	if(temp->next == NULL){
		cout << "Node " << key << " not found" << endl;
		return;
	}
	
	Node* newNode = new Node(x);
	newNode->next = temp->next;
	temp->next = newNode;
}

void insertAfter(int key, int x){
	Node* temp = head;
	while(temp != NULL && temp->data != key){
		temp = temp->next;
	}
	
	if(temp == NULL){
		cout << "Node " << key << " not found" << endl;
		return;
	}
	
	Node* newNode = new Node(x);
	newNode->next = temp->next;
	temp->next = newNode;
}

void deleteFromBeginning(){
	if(head == NULL){
		cout << "List is empty" << endl;
		return;
	}
	
	Node* temp = head;
	head = head->next;
	cout << temp->data << " deleted" << endl;
	delete temp;
}

void deleteFromEnd(){
	if(head == NULL){
		cout << "List is empty" << endl;
		return;
	}
	
	if(head->next == NULL){
		cout << head->data << " deleted" << endl;
		delete head;
		head = NULL;
		return;
	}
	
	Node* temp = head;
	while(temp->next->next != NULL){
		temp = temp->next;
	}
	cout << temp->next->data << " deleted" << endl;
	delete temp->next;
	temp->next = NULL;
}

void deleteNode(int key){
	if(head == NULL){
		cout << "List is empty" << endl;
		return;
	}
	
	if(head->data == key){
		deleteFromBeginning();
		return;
	}
	
	Node* temp = head;
	while(temp->next != NULL && temp->next->data != key){
		temp = temp->next;
	}
	
	if(temp->next == NULL){
		cout << "Node " << key << " not found" << endl;
		return;
	}
	
	Node* del = temp->next;
	temp->next = del->next;
	cout << del->data << " deleted" << endl;
	delete del;
}

void search(int key){
	Node* temp = head;
	int pos = 1;
	
	while(temp != NULL){
		if(temp->data == key){
			cout << key << " found at position " << pos << endl;
			return;
		}
		temp = temp->next;
		pos++;
	}
	
	cout << key << " not found" << endl;
}

void display(){
	if(head == NULL){
		cout << "List is empty" << endl;
		return;
	}
	
	Node* temp = head;
	while(temp != NULL){
		cout << temp->data << " -> ";
		temp = temp->next;
	}
	cout << "NULL" << endl;
}

int main(){
	int choice, x, key;
	
	while(true){
		cout << endl << "1. Insert at beginning" << endl;
		cout << "2. Insert at end" << endl;
		cout << "3. Insert before a node" << endl;
		cout << "4. Insert after a node" << endl;
		cout << "5. Delete from beginning" << endl;
		cout << "6. Delete from end" << endl;
		cout << "7. Delete a specific node" << endl;
		cout << "8. Search a node" << endl;
		cout << "9. Display" << endl;
		cout << "10. Exit" << endl;
		cout << "Enter choice : ";
		cin >> choice;
		
		switch(choice){
			case 1:
				cout << "Enter value : ";
				cin >> x;
				insertAtBeginning(x);
				break;
			case 2:
				cout << "Enter value : ";
				cin >> x;
				insertAtEnd(x);
				break;
			case 3:
				cout << "Enter node value to insert before : ";
				cin >> key;
				cout << "Enter new value : ";
				cin >> x;
				insertBefore(key, x);
				break;
			case 4:
				cout << "Enter node value to insert after : ";
				cin >> key;
				cout << "Enter new value : ";
				cin >> x;
				insertAfter(key, x);
				break;
			case 5:
				deleteFromBeginning();
				break;
			case 6:
				deleteFromEnd();
				break;
			case 7:
				cout << "Enter value to delete : ";
				cin >> key;
				deleteNode(key);
				break;
			case 8:
				cout << "Enter value to search : ";
				cin >> key;
				search(key);
				break;
			case 9:
				display();
				break;
			case 10:
				return 0;
			default:
				cout << "Invalid choice" << endl;
		}
	}
}
