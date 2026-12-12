#include <iostream>
using namespace std;

int main() {
    string student1 = "Sameh Ghanem";
    string student2 = "Habiba Zein";
    int total = 0;

    cout << "========================================\n";
    cout << "  Operating Systems Project\n";
    cout << "  By: " << student1 << " & " << student2 << "\n";
    cout << "========================================\n";

    for (int i = 1; i <= 5; i++) {
        total = total + i;
    }

    cout << "Sum of 1 to 5 = " << total << "\n";
    return 0;
}
