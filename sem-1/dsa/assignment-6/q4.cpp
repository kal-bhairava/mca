
#include<iostream>
using namespace std;

template<class T>
class Node {
public:
    T data;
    Node* prev;
    Node* next;

    Node(T val) : data(val), prev(NULL), next(NULL) {}
};

template<class T>
Node<T>* search_node(Node<T>* head, T key) {
    Node<T>* tmp = head;

    while (tmp != NULL && tmp->data != key) {
        tmp = tmp->next;
    }

    return tmp;
}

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
    node->prev = tmp;
}

template<class T>
int get_size(Node<T>* head) {
    int size = 0;

    while (head != NULL) {
        size++;
        head = head->next;
    }

    return size;
}

template<class T>
bool isPalindrome(Node<T>* head) {
    if (head == NULL)
        return true;

    Node<T>* left = head;
    Node<T>* right = head;

    while (right->next != NULL) {
        right = right->next;
    }

    while (left != right && left->prev != right) {
        if (left->data != right->data)
            return false;

        left = left->next;
        right = right->prev;
    }

    return true;
}

template<class T>
void display(Node<T>* head) {
    while (head != NULL) {
        cout << head->data << " <-> ";
        head = head->next;
    }

    cout << "NULL\n";
}

int main() {
    Node<char>* head = NULL;

    add_node_end(head, 'L');
    add_node_end(head, 'E');
    add_node_end(head, 'V');
    add_node_end(head, 'E');
    add_node_end(head, 'L');

    cout << "Doubly Linked List: ";
    display(head);

    cout << "List check palindrome: "
         << boolalpha << isPalindrome(head);

    return 0;
}

