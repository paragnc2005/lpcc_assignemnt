#include <stdio.h>

int main() {
    int num1 = 120;
    float val = 45.37;
    char ch = 'A';

    if (num1 >= 100) {
        printf("%d is large\n", num1);
    }

    while (num1 > 0) {
        num1 = num1 - 1;
    }

    for (int i = 0; i < 500; i++) {
        val = val + 23.5678;
    }

    if (num1 == 0 && val >= 0) {
        printf("%f\n", val);
    }

    return 0;
}
