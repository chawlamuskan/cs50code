#include <cs50.h>
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

bool rule_key(string text);
void substitute(string text, string key);

int main(int argc, string argv[])
{
    // no key - remind of ./sub key - error 1
    if (argc != 2)
    {
        printf("Usage: %s key\n", argv[0]);
        return 1;
    }

    if (!rule_key(argv[1]))
    {
        printf("key must contain 26 characters\n");
        return 1;
    }
    // prompt for plaintext - get_string

    string plaintext = get_string("plaintext: ");

    // output ciphertext
    printf("ciphertext: ");
    substitute(plaintext, argv[1]);
    printf("\n");
    return 0;
}

bool rule_key(string text)
{
    // key 26 letters -> get key
    int len = strlen(text);

    if (len != 26)
    {
        return false;
    }

    // only letters - not alphabetic chara eg number
    for (int i = 0; i < len; i++)
    {
        if (!isalpha(text[i]))
        {
            return false;
        }
    }

    // key no double same character case insensitive
    for (int i = 0; i < len; i++)
    {
        for (int j = i + 1; j < len; j++)
        {
            if (text[i] == text[j])
            {
                return false;
            }
        }
    }

    return true;
}

void substitute(string text, string key)
{
    for (int i = 0, len = strlen(text); i < len; i++)
    {
        if (isalpha(text[i]))
        {
            char base = isupper(text[i]) ? 'A' : 'a';
            int index = isupper(text[i]) ? text[i] - 'A' : text[i] - 'a';
            char substituted_char = isupper(text[i]) ? toupper(key[index]) : tolower(key[index]);
            printf("%c", substituted_char);
        }
        else
        {
            printf("%c", text[i]);
        }
    }
}
