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

void add_node_end(Node*& head, int val){
	Node* node = new Node(val);
	
	if(head == NULL) {
		head = node;
		return;
	}
	
	Node* tmp = head;
	
	while(!tmp->next == NULL){
		tmp = tmp->next;
	}
	tmp->next = node;
	node->prev = tmp;
} 

void add_node_at(Node* head, int key, int val, bool after = true){
	Node* tmp = head;
	
	while(tmp != NULL && tmp->data != key){
		tmp = tmp->next;
	}
	
	Node* node = new Node(val);
	
	if(after){
		Node* tmp1 = tmp->next;
		tmp->next = node;
		node->prev = tmp;
		tmp1->prev = node;
	}else{
		Node* tmp1 = tmp->prev;
		node->next = tmp;
		tmp1->next = node;
		node->prev = tmp1;
	}
}

void delete_node(Node*& head, int key) {
    Node* tmp = search_node(head, key);

    if (tmp == NULL) {
        cout << "Node not found\n";
        return;
    }

    if (tmp->prev != NULL) {
        tmp->prev->next = tmp->next;
    }
    else {
        head = tmp->next;
    }

    if (tmp->next != NULL) {
        tmp->next->prev = tmp->prev;
    }

    delete tmp;
}

int main(){
	Node* head = NULL;
	int opt, v, a;
	char c;
	do{
		cout << endl;
		cout << "1. Insert at end\n2. Insert after node\n3. Inter before node\n4.Delete node";	
		cin >> opt;
		
		switch(opt){
			case 1:
				cout << endl << "Enter node value : ";
				cin >> v;
				add_node_end(head, v);
				break;
			case 2:
				cout << endl << "Enter node value : ";
				cin >> v;
				cout << endl << "Add after value : ";
				cin >> a;
				add_node_at(head, a, v);
				break;
			case 3:
				cout << endl << "Enter node value : ";
				cin >> v;
				cout << endl << "Add before value : ";
				cin >> a;
				add_node_at(head, a, v, false);
				break;
			case 4:
				cout << endl << "Enter node value : ";
				cin >> v;
				delete_node(head, v);
				break;
			default:
				cout << "Choose a valid option";
		}
		cout << "Do you want to continue [Y/y]";
		cin >> c;
	}while(c == int('y') || c == int('Y'));
	return 0;
}
