#include <iostream>
#include <queue>

using namespace std;

class StackTwoQueues{
	queue<int> q1;
	queue<int> q2;
	
	public:
		void push(int x){
			q2.push(x);
			while(!q1.empty()){
				q2.push(q1.front());
				q1.pop();
			}
			swap(q1, q2);
		}
		
		void pop(){
			if(q1.empty()){
				cout << "Stack is empty" << endl;
				return;
			}
			cout << q1.front() << " popped" << endl;
			q1.pop();
		}
		
		void top(){
			if(q1.empty()){
				cout << "Stack is empty" << endl;
				return;
			}
			cout << "Top element is " << q1.front() << endl;
		}
};

class StackOneQueue{
	queue<int> q;
	
	public:
		void push(int x){
			int size = q.size();
			q.push(x);
			for(int i = 0; i < size; i++){
				q.push(q.front());
				q.pop();
			}
		}
		
		void pop(){
			if(q.empty()){
				cout << "Stack is empty" << endl;
				return;
			}
			cout << q.front() << " popped" << endl;
			q.pop();
		}
		
		void top(){
			if(q.empty()){
				cout << "Stack is empty" << endl;
				return;
			}
			cout << "Top element is " << q.front() << endl;
		}
};

int main(){
	cout << "Stack using two queues" << endl;
	StackTwoQueues s1;
	s1.push(10);
	s1.push(20);
	s1.push(30);
	s1.top();
	s1.pop();
	s1.top();
	
	cout << endl << "Stack using one queue" << endl;
	StackOneQueue s2;
	s2.push(10);
	s2.push(20);
	s2.push(30);
	s2.top();
	s2.pop();
	s2.top();
}
