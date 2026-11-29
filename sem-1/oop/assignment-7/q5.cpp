/*
5. Create a base class Vehicle with a virtual function displayInfo().
Derive classes Car, Bike, and Bus, and override the function in each class to display the vehicle's details.
Demonstrate runtime polymorphism using a base-class pointer. 
*/

#include <iostream>
using namespace std;

class Vehicle {
public:
    virtual void displayInfo() {
        cout << "Vehicle Information" << endl;
    }
};

class Car : public Vehicle {
public:
    void displayInfo() {
        cout << "Car: 4 wheels, 5 seats" << endl;
    }
};

class Bike : public Vehicle {
public:
    void displayInfo() {
        cout << "Bike: 2 wheels, 2 seats" << endl;
    }
};

class Bus : public Vehicle {
public:
    void displayInfo() {
        cout << "Bus: 6 wheels, 50 seats" << endl;
    }
};

int main() {
    Car c;
    Bike b;
    Bus bs;

    Vehicle *ptr;

    ptr = &c;
    ptr->displayInfo();

    ptr = &b;
    ptr->displayInfo();

    ptr = &bs;
    ptr->displayInfo();

    return 0;
}
