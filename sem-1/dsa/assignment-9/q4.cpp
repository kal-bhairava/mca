#include<iostream>
#include<vector>
#include<queue>

using namespace std;

void Prim(int V, vector<pair<int,int>> adj[]) {
    vector<bool> visited(V, false);

    priority_queue<
        pair<int,int>,
        vector<pair<int,int>>,
        greater<pair<int,int>>
    > pq;

    pq.push({0, 0});

    int totalWeight = 0;
    int count = 0;

    while (!pq.empty()) {
        int wt = pq.top().first;
        int node = pq.top().second;
        pq.pop();

        if (visited[node]) continue;

        visited[node] = true;
        totalWeight += wt;
        count++;

        if (node != 0) {
            cout << "Node: " << node << " Weight: " << wt << endl;
        }

        for (auto it : adj[node]) {
            int neighbor = it.first;
            int edgeWeight = it.second;

            if (!visited[neighbor]) {
                pq.push({edgeWeight, neighbor});
            }
        }
    }

    if (count != V) {
        cout << "Graph is disconnected. MST does not exist." << endl;
        return;
    }

    cout << "Total MST Weight: " << totalWeight << endl;
}
