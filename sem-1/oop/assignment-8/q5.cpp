/*
5. Create a class LibraryAccount with a data member availableBooks and a function issueBook().
Throw an exception if the withdrawal amount exceeds the available books. 
*/

#include<iostream>
using namespace std;

class LibraryAccount {
    int availableBooks;

public:
    LibraryAccount(int b) {
        availableBooks = b;
    }

    void issueBook(int n) {
        try {
            if(n > availableBooks)
                throw "Not enough books available";

            availableBooks -= n;
            cout << "Books issued successfully" << endl;
            cout << "Available books = " << availableBooks;
        }
        catch(const char* msg) {
            cout << msg;
        }
    }
};

int main() {
    LibraryAccount l(10);
    int n;

    cout << "Enter number of books to issue: ";
    cin >> n;

    l.issueBook(n);

    return 0;
}
