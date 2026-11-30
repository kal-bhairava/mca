#include <iostream>
#include <queue>
#include <string>

using namespace std;

void firstNonRepeating(string str){
	queue<char> q;
	int freq[26] = {0};
	
	for(int i = 0; i < str.length(); i++){
		char c = str[i];
		freq[c - 'a']++;
		q.push(c);
		
		while(!q.empty() && freq[q.front() - 'a'] > 1){
			q.pop();
		}
		
		if(q.empty()){
			cout << -1 << " ";
		}else{
			cout << q.front() << " ";
		}
	}
}

int main(){
	string str = "aabc";
	
	firstNonRepeating(str);
}
