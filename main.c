#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int main(void) {
    int number, guess, attempts = 0;

    // Initialize random seed
    srand(time(NULL));
    number = rand() % 100 + 1;  // Random number 1-100

    printf("Welcome to the Number Guessing Game!\n");
    printf("I have picked a number between 1 and 100.\n");

    do {
        printf("Enter your guess: ");
        if (scanf("%d", &guess) != 1) {
            printf("Please enter a valid number!\n");
            // Clear invalid input
            while(getchar() != '\n');
            continue;
        }
        attempts++;

        if (guess < number) {
            printf("Too low!\n");
        } else if (guess > number) {
            printf("Too high!\n");
        } else {
            printf("Congratulations! You guessed it in %d attempts!\n", attempts);
        }

    } while (guess != number);

    return 0;
}
