#include<iostream>
#include<vector>
#include<algorithm>

using namespace std;

struct Edge {
    int u, v, wt;
};

bool cmp(Edge a, Edge b) {
    return a.wt < b.wt;
}

int findParent(int node, vector<int>& parent) {
    if (parent[node] == node) {
        return node;
    }

    return parent[node] = findParent(parent[node], parent);
}

void unite(int u, int v, vector<int>& parent, vector<int>& rank) {
    u = findParent(u, parent);
    v = findParent(v, parent);

    if (u == v) return;

    if (rank[u] < rank[v]) {
        parent[u] = v;
    }
    else if (rank[u] > rank[v]) {
        parent[v] = u;
    }
    else {
        parent[v] = u;
        rank[u]++;
    }
}

void Kruskal(int V, vector<Edge>& edges) {
    sort(edges.begin(), edges.end(), cmp);

    vector<int> parent(V);
    vector<int> rank(V, 0);

    for (int i = 0; i < V; i++) {
        parent[i] = i;
    }

    int totalWeight = 0;
    int count = 0;

    for (auto e : edges) {
        if (findParent(e.u, parent) != findParent(e.v, parent)) {
            unite(e.u, e.v, parent, rank);

            cout << e.u << " - " << e.v << " : " << e.wt << endl;

            totalWeight += e.wt;
            count++;

            if (count == V - 1) break;
        }
    }

    if (count != V - 1) {
        cout << "Graph is disconnected. MST does not exist." << endl;
        return;
    }

    cout << "Total MST Weight: " << totalWeight << endl;
}
