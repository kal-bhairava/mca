#include <iostream>
#include <queue>

using namespace std;

void interleave(queue<int>& q){
	int half = q.size() / 2;
	queue<int> firstHalf;
	
	for(int i = 0; i < half; i++){
		firstHalf.push(q.front());
		q.pop();
	}
	
	while(!firstHalf.empty()){
		q.push(firstHalf.front());
		firstHalf.pop();
		q.push(q.front());
		q.pop();
	}
}

int main(){
	queue<int> q;
	int arr[] = {4, 7, 11, 20, 5, 9};
	
	for(int i = 0; i < 6; i++){
		q.push(arr[i]);
	}
	
	interleave(q);
	
	while(!q.empty()){
		cout << q.front() << " ";
		q.pop();
	}
}
