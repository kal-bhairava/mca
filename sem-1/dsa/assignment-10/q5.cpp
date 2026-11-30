#include<iostream>
#include<unordered_set>

using namespace std;

class Node {
    public:
        int data;
        Node* next;
        Node(int x) : data(x), next(NULL) {}
};

bool hasLoop(Node* head) {
    unordered_set<Node*> visited;
    Node* temp = head;

    while (temp != NULL) {
        if (visited.find(temp) != visited.end()) {
            return true;
        }
        visited.insert(temp);
        temp = temp->next;
    }

    return false;
}

int main() {
    Node* head = new Node(1);
    head->next = new Node(2);
    head->next->next = new Node(3);
    head->next->next->next = new Node(4);

    head->next->next->next->next = head->next;

    if (hasLoop(head)) {
        cout << "true" << endl;
    }
    else {
        cout << "false" << endl;
    }

    return 0;
}
