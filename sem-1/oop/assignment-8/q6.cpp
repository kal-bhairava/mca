/*
6. Create a class Student that accepts marks in five subjects.
Throw exceptions if any mark is outside the range 0–100. Handle invalid input and display the average only when all marks are valid. 
*/

#include<iostream>
using namespace std;

class Student {
    int marks[5];

public:
    void inputMarks() {
        try {
            cout << "Enter marks in five subjects: ";

            for(int i = 0; i < 5; i++) {
                cin >> marks[i];

                if(marks[i] < 0 || marks[i] > 100)
                    throw "Invalid marks! Marks must be between 0 and 100.";
            }

            int sum = 0;

            for(int i = 0; i < 5; i++) {
                sum += marks[i];
            }

            cout << "Average marks = " << sum / 5.0;
        }
        catch(const char* msg) {
            cout << msg;
        }
    }
};

int main() {
    Student s;
    s.inputMarks();

    return 0;
}
