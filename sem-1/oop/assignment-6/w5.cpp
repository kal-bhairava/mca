/*
5. Create a class Complex with two data members real and imaginary.
Overload the + operator to add two complex number objects and display the resulting complex number. 
*/


#include <iostream>
using namespace std;

class Complex {
    int real, imaginary;

public:
    Complex(int r = 0, int i = 0) {
        real = r;
        imaginary = i;
    }

    Complex operator+(Complex c) {
        return Complex(real + c.real, imaginary + c.imaginary);
    }

    void display() {
        cout << real << " + " << imaginary << "i" << endl;
    }
};

int main() {
    Complex c1(5, 3), c2(4, 2), c3;

    c3 = c1 + c2;

    cout << "Sum of complex numbers: ";
    c3.display();

    return 0;
}
