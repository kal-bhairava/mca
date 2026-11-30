#include <iostream>

using namespace std;

#define MAX 50

void printTriplet(int t[MAX][3]){
	cout << "Row Col Val" << endl;
	for(int i = 0; i <= t[0][2]; i++){
		cout << t[i][0] << "   " << t[i][1] << "   " << t[i][2] << endl;
	}
}

void transpose(int a[MAX][3], int res[MAX][3]){
	res[0][0] = a[0][1];
	res[0][1] = a[0][0];
	res[0][2] = a[0][2];
	
	int k = 1;
	
	for(int col = 0; col < a[0][1]; col++){
		for(int i = 1; i <= a[0][2]; i++){
			if(a[i][1] == col){
				res[k][0] = a[i][1];
				res[k][1] = a[i][0];
				res[k][2] = a[i][2];
				k++;
			}
		}
	}
}

void add(int a[MAX][3], int b[MAX][3], int res[MAX][3]){
	int i = 1;
	int j = 1;
	int k = 1;
	
	while(i <= a[0][2] && j <= b[0][2]){
		if(a[i][0] < b[j][0] || (a[i][0] == b[j][0] && a[i][1] < b[j][1])){
			res[k][0] = a[i][0];
			res[k][1] = a[i][1];
			res[k][2] = a[i][2];
			i++;
		}else if(a[i][0] > b[j][0] || (a[i][0] == b[j][0] && a[i][1] > b[j][1])){
			res[k][0] = b[j][0];
			res[k][1] = b[j][1];
			res[k][2] = b[j][2];
			j++;
		}else{
			res[k][0] = a[i][0];
			res[k][1] = a[i][1];
			res[k][2] = a[i][2] + b[j][2];
			i++;
			j++;
		}
		k++;
	}
	
	while(i <= a[0][2]){
		res[k][0] = a[i][0];
		res[k][1] = a[i][1];
		res[k][2] = a[i][2];
		i++;
		k++;
	}
	
	while(j <= b[0][2]){
		res[k][0] = b[j][0];
		res[k][1] = b[j][1];
		res[k][2] = b[j][2];
		j++;
		k++;
	}
	
	res[0][0] = a[0][0];
	res[0][1] = a[0][1];
	res[0][2] = k - 1;
}

void multiply(int a[MAX][3], int b[MAX][3], int res[MAX][3]){
	int k = 1;
	
	for(int i = 1; i <= a[0][2]; i++){
		for(int j = 1; j <= b[0][2]; j++){
			if(a[i][1] == b[j][0]){
				int r = a[i][0];
				int c = b[j][1];
				int val = a[i][2] * b[j][2];
				
				int found = 0;
				for(int x = 1; x < k; x++){
					if(res[x][0] == r && res[x][1] == c){
						res[x][2] += val;
						found = 1;
					}
				}
				
				if(found == 0){
					res[k][0] = r;
					res[k][1] = c;
					res[k][2] = val;
					k++;
				}
			}
		}
	}
	
	for(int i = 1; i < k; i++){
		for(int j = 1; j < k - i; j++){
			if(res[j][0] > res[j + 1][0] || (res[j][0] == res[j + 1][0] && res[j][1] > res[j + 1][1])){
				swap(res[j][0], res[j + 1][0]);
				swap(res[j][1], res[j + 1][1]);
				swap(res[j][2], res[j + 1][2]);
			}
		}
	}
	
	res[0][0] = a[0][0];
	res[0][1] = b[0][1];
	res[0][2] = k - 1;
}

int main(){
	int a[MAX][3] = {
		{3, 3, 3},
		{0, 0, 1},
		{1, 2, 2},
		{2, 1, 3}
	};
	
	int b[MAX][3] = {
		{3, 3, 3},
		{0, 0, 4},
		{1, 1, 5},
		{2, 1, 6}
	};
	
	int t[MAX][3];
	int s[MAX][3];
	int m[MAX][3];
	
	cout << "Matrix A" << endl;
	printTriplet(a);
	
	cout << endl << "Matrix B" << endl;
	printTriplet(b);
	
	transpose(a, t);
	cout << endl << "Transpose of A" << endl;
	printTriplet(t);
	
	add(a, b, s);
	cout << endl << "A + B" << endl;
	printTriplet(s);
	
	multiply(a, b, m);
	cout << endl << "A * B" << endl;
	printTriplet(m);
}
