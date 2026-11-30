
#include<iostream>
using namespace std;

template<class T>
class Node {
public:
    T data;
    Node* next;

    Node(T val) : data(val), next(NULL) {}
};

template<class T>
void add_node_end(Node<T>*& head, T val) {
    Node<T>* node = new Node<T>(val);

    if (head == NULL) {
        head = node;
        return;
    }

    Node<T>* tmp = head;

    while (tmp->next != NULL) {
        tmp = tmp->next;
    }

    tmp->next = node;
}

template<class T>
bool isCircular(Node<T>* head) {
    if (head == NULL)
        return false;

    Node<T>* tmp = head->next;

    while (tmp != NULL && tmp != head) {
        tmp = tmp->next;
    }

    return tmp == head;
}

int main() {
    Node<int>* head = NULL;

    add_node_end(head, 10);
    add_node_end(head, 20);
    add_node_end(head, 30);
    add_node_end(head, 40);

    Node<int>* tmp = head;

    while (tmp->next != NULL) {
        tmp = tmp->next;
    }

    tmp->next = head;

    if (isCircular(head))
        cout << "Circular Linked List";
    else
        cout << "Not a Circular Linked List";

    return 0;
}

