#include <stdio.h>

int main(void) {
    for (int number = 1; number <= 100; number++) {
        if (number > 1) {
            printf(", ");
        }

        if (number % 15 == 0) {
            printf("fizzbuzz");
        } else if (number % 3 == 0) {
            printf("fizz");
        } else if (number % 5 == 0) {
            printf("buzz");
        } else {
            printf("%d", number);
        }
    }

    printf(".\n");
    return 0;
}