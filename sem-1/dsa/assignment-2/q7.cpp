#include <iostream>

using namespace std;

int countInversions(float arr[], int n){
	int count = 0;
	
	for(int i = 0; i < n; i++){
		for(int j = i + 1; j < n; j++){
			if(arr[i] > arr[j]){
				count++;
			}
		}
	}
	
	return count;
}

int main(){
	float arr[] = {8.5, 4.2, 2.1, 1.7, 3.3};
	int n = 5;
	
	int inversions = countInversions(arr, n);
	
	cout << "Number of inversions : " << inversions;
}
