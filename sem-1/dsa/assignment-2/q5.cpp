#include <iostream>

using namespace std;

#define N 4

void printMatrix(int m[N][N]){
	for(int i = 0; i < N; i++){
		for(int j = 0; j < N; j++){
			cout << m[i][j] << " ";
		}
		cout << endl;
	}
}

void diagonalMatrix(int m[N][N]){
	int d[N];
	
	for(int i = 0; i < N; i++){
		d[i] = m[i][i];
	}
	
	cout << "Diagonal Matrix (stored " << N << " elements)" << endl;
	for(int i = 0; i < N; i++){
		for(int j = 0; j < N; j++){
			if(i == j){
				cout << d[i] << " ";
			}else{
				cout << 0 << " ";
			}
		}
		cout << endl;
	}
}

void triDiagonalMatrix(int m[N][N]){
	int t[3 * N - 2];
	int k = 0;
	
	for(int i = 0; i < N; i++){
		for(int j = 0; j < N; j++){
			if(i - j == 1 || i - j == 0 || i - j == -1){
				t[k] = m[i][j];
				k++;
			}
		}
	}
	
	cout << "Tri-diagonal Matrix (stored " << k << " elements)" << endl;
	for(int i = 0; i < N; i++){
		for(int j = 0; j < N; j++){
			if(i - j == 1 || i - j == 0 || i - j == -1){
				cout << t[2 * i + j] << " ";
			}else{
				cout << 0 << " ";
			}
		}
		cout << endl;
	}
}

void lowerTriangularMatrix(int m[N][N]){
	int l[N * (N + 1) / 2];
	int k = 0;
	
	for(int i = 0; i < N; i++){
		for(int j = 0; j <= i; j++){
			l[k] = m[i][j];
			k++;
		}
	}
	
	cout << "Lower Triangular Matrix (stored " << k << " elements)" << endl;
	for(int i = 0; i < N; i++){
		for(int j = 0; j < N; j++){
			if(i >= j){
				cout << l[i * (i + 1) / 2 + j] << " ";
			}else{
				cout << 0 << " ";
			}
		}
		cout << endl;
	}
}

void upperTriangularMatrix(int m[N][N]){
	int u[N * (N + 1) / 2];
	int k = 0;
	
	for(int i = 0; i < N; i++){
		for(int j = i; j < N; j++){
			u[k] = m[i][j];
			k++;
		}
	}
	
	cout << "Upper Triangular Matrix (stored " << k << " elements)" << endl;
	for(int i = 0; i < N; i++){
		for(int j = 0; j < N; j++){
			if(i <= j){
				cout << u[i * N - i * (i - 1) / 2 + (j - i)] << " ";
			}else{
				cout << 0 << " ";
			}
		}
		cout << endl;
	}
}

void symmetricMatrix(int m[N][N]){
	int s[N * (N + 1) / 2];
	int k = 0;
	
	for(int i = 0; i < N; i++){
		for(int j = 0; j <= i; j++){
			s[k] = m[i][j];
			k++;
		}
	}
	
	cout << "Symmetric Matrix (stored " << k << " elements)" << endl;
	for(int i = 0; i < N; i++){
		for(int j = 0; j < N; j++){
			if(i >= j){
				cout << s[i * (i + 1) / 2 + j] << " ";
			}else{
				cout << s[j * (j + 1) / 2 + i] << " ";
			}
		}
		cout << endl;
	}
}

int main(){
	int diag[N][N] = {
		{1, 0, 0, 0},
		{0, 2, 0, 0},
		{0, 0, 3, 0},
		{0, 0, 0, 4}
	};
	
	int tri[N][N] = {
		{1, 2, 0, 0},
		{3, 4, 5, 0},
		{0, 6, 7, 8},
		{0, 0, 9, 1}
	};
	
	int lower[N][N] = {
		{1, 0, 0, 0},
		{2, 3, 0, 0},
		{4, 5, 6, 0},
		{7, 8, 9, 1}
	};
	
	int upper[N][N] = {
		{1, 2, 3, 4},
		{0, 5, 6, 7},
		{0, 0, 8, 9},
		{0, 0, 0, 1}
	};
	
	int sym[N][N] = {
		{1, 2, 3, 4},
		{2, 5, 6, 7},
		{3, 6, 8, 9},
		{4, 7, 9, 1}
	};
	
	diagonalMatrix(diag);
	cout << endl;
	triDiagonalMatrix(tri);
	cout << endl;
	lowerTriangularMatrix(lower);
	cout << endl;
	upperTriangularMatrix(upper);
	cout << endl;
	symmetricMatrix(sym);
}
