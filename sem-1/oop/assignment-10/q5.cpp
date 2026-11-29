/*
5. Using Map- Create a map to store student roll numbers and names.
Allow the user to insert student records, search by roll number, and display all records. 
*/

#include<iostream>
#include<map>
#include<string>
using namespace std;

int main() {
    map<int, string> students;
    int n, roll, searchRoll;
    string name;

    cout << "Enter number of students: ";
    cin >> n;

    for(int i = 0; i < n; i++) {
        cout << "Enter roll number and name: ";
        cin >> roll >> name;
        students[roll] = name;
    }

    cout << "\nAll Student Records:\n";
    for(map<int, string>::iterator itr = students.begin(); itr != students.end(); itr++) {
        cout << "Roll No: " << itr->first << " Name: " << itr->second << endl;
    }

    cout << "\nEnter roll number to search: ";
    cin >> searchRoll;

    map<int, string>::iterator itr = students.find(searchRoll);

    if(itr != students.end()) {
        cout << "Student Found: " << itr->second;
    }
    else {
        cout << "Student Not Found";
    }

    return 0;
}
