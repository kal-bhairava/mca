
#include<iostream>
using namespace std;

void selectionSort(int arr[], int n) {
    int start = 0;
    int end = n - 1;

    while(start < end) {
        int minIndex = start;
        int maxIndex = start;

        for(int i = start + 1; i <= end; i++) {
            if(arr[i] < arr[minIndex])
                minIndex = i;

            if(arr[i] > arr[maxIndex])
                maxIndex = i;
        }

        swap(arr[start], arr[minIndex]);

        if(maxIndex == start)
            maxIndex = minIndex;

        swap(arr[end], arr[maxIndex]);

        start++;
        end--;
    }
}

int main() {
    int n;

    cout << "Enter number of elements: ";
    cin >> n;

    int arr[n];

    cout << "Enter array elements: ";
    for(int i = 0; i < n; i++) {
        cin >> arr[i];
    }

    selectionSort(arr, n);

    cout << "Sorted array: ";

    for(int i = 0; i < n; i++) {
        cout << arr[i] << " ";
    }

    return 0;
}

