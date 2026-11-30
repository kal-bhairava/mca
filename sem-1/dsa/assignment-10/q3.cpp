#include<iostream>
#include<vector>
#include<unordered_map>

using namespace std;

void countFrequency(vector<int>& nums) {
    unordered_map<int, int> freq;

    for (int num : nums) {
        freq[num]++;
    }

    for (int num : nums) {
        if (freq[num] == 0) continue;

        cout << num << " -> " << freq[num];
        if (freq[num] == 1) cout << " time" << endl;
        else cout << " times" << endl;

        freq[num] = 0;
    }
}

int main() {
    vector<int> nums = {2, 3, 2, 4, 3, 2};

    countFrequency(nums);

    return 0;
}
