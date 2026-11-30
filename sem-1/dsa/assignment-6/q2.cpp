#include<iostream>

using namespace std;

class Node{
	public:
		int data;
		Node* prev;
		Node* next;
		Node(int val) : data(val), next(NULL), prev(NULL) {}
};

Node* search_node(Node* head, int key){
	Node* tmp = head;
	
	while(tmp != NULL && tmp->data != key){
		tmp = tmp->next;
	}
	
	return tmp;
}

void add_node_end(Node*& head, int val) {
    Node* node = new Node(val);

    if (head == NULL) {
        head = node;
        node->next = node;
        node->prev = node;
        return;
    }

    Node* tail = head->prev;

    node->next = head;
    node->prev = tail;

    tail->next = node;
    head->prev = node;
}

void display(Node* head){
	if (head == NULL) {
        cout << "List is empty";
        return;
    }
    
    
	Node* tmp = head;
	do{
		cout << " " << tmp->data;
		tmp = tmp->next;
	}while(tmp != head);
	
	cout << " " << head->data << endl;
}


int main(){
	Node* head = NULL;
	add_node_end(head, 20);
	add_node_end(head, 100);
	add_node_end(head, 40);
	add_node_end(head, 80);
	add_node_end(head, 60);
	
	display(head);
}
