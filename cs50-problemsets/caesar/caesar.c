#include <cs50.h>
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

bool only_digits(string text);
void rotate(char *text, int k);

int main(int argc, string argv[])
{
    // one command-line argument
    // !only_digits(argv[1])
    if (argc != 2)
    {
        printf("Usage:  %s key\n", argv[0]);
        return 1;
    }

    if (!only_digits(argv[1]))
    {
        printf("Usage: %s key\n", argv[0]);
        return 1;
    }

    // Convert argv[1] from a `string` to an `int`
    int k = atoi(argv[1]);

    // plaintext
    string plaintext = get_string("plaintext:  ");

    // rotate
    printf("ciphertext:  ");
    rotate(plaintext, k);
    printf("\n");
    return 0;
}

bool only_digits(string text)
{
    // every character in argv[1] is a digit
    for (int i = 0; text[i] != '\0'; i++)
    {
        if (!isdigit(text[i]))
        {
            return false;
        }
    }
    return true;
}

void rotate(char *text, int k)
{
    for (int i = 0, n = strlen(text); i < n; i++)
    {
        if (isalpha(text[i]))
        {
            char base = isupper(text[i]) ? 'A' : 'a';
            text[i] = (text[i] - base + k) % 26;
            text[i] += base;
        }
        printf("%c", text[i]);
    }
}
