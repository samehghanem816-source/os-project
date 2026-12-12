#include <stdio.h>

int main() {
    char student1[] = "Sameh Ghanem";
    char student2[] = "Habiba Zein";
    int total = 0;

    printf("========================================\n");
    printf("  Operating Systems Project\n");
    printf("  By: %s & %s\n", student1, student2);
    printf("========================================\n");

    for (int i = 1; i <= 5; i++) {
        total = total + i;
    }

    printf("Sum of 1 to 5 = %d\n", total);
    return 0;
}
