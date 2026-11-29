/*
4. Create a base class Employee with data members name and basicSalary and a virtual function calculateSalary().
Derive classes PermanentEmployee and ContractEmployee that calculate salary differently.
Call the overridden functions using a base-class pointer. 
*/

#include <iostream>
using namespace std;

class Employee {
protected:
    string name;
    float basicSalary;

public:
    Employee(string n, float s) {
        name = n;
        basicSalary = s;
    }

    virtual void calculateSalary() {
        cout << "Employee Salary" << endl;
    }
};

class PermanentEmployee : public Employee {
public:
    PermanentEmployee(string n, float s) : Employee(n, s) {}

    void calculateSalary() {
        cout << "Permanent Employee: " << name << endl;
        cout << "Salary = " << basicSalary + (basicSalary * 0.20) << endl;
    }
};

class ContractEmployee : public Employee {
public:
    ContractEmployee(string n, float s) : Employee(n, s) {}

    void calculateSalary() {
        cout << "Contract Employee: " << name << endl;
        cout << "Salary = " << basicSalary + (basicSalary * 0.10) << endl;
    }
};

int main() {
    PermanentEmployee p("Rahul", 30000);
    ContractEmployee c("Aman", 20000);

    Employee *ptr;

    ptr = &p;
    ptr->calculateSalary();

    ptr = &c;
    ptr->calculateSalary();

    return 0;
}
