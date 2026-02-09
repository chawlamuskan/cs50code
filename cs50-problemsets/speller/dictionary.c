// Implements a dictionary's functionality

#include <ctype.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>

#include "dictionary.h"

// Represents a node in a hash table
typedef struct node
{
    char word[LENGTH + 1];
    struct node *next;
} node;

// TODO: Choose number of buckets in hash table
const unsigned int N = 26;

// Hash table
node *table[N];

unsigned int word_count;
unsigned int hash_value;

// Returns true if word is in dictionary, else false
bool check(const char *word)
{
    // TODO
    // Hash the word to obtain its hash value
    hash_value = hash(word);

    // Search the hash table at the location specified by the word’s hash value
    // Return true if the word is found
    node *cursor = table[hash_value];

    while (cursor != 0)
    {
        if (strcasecmp(word, cursor->word) == 0)
        {
            return true;
        }
        cursor = cursor->next;
    }

    // Return false if no word is found
    return false;
}

// Hashes word to a number
unsigned int hash(const char *word)
{
    // TODO: Improve this hash function
    unsigned long total = 0;
    for (int i = 0; i < strlen(word); i++)
    {
        total += tolower(word[i]);
    }
    return total % N;
}

// Loads dictionary into memory, returning true if successful, else false
bool load(const char *dictionary)
{
    // TODO
    // Open the dictionary file
    FILE *source = fopen(dictionary, "r");
    if (source == NULL)
    {
        printf("Could not open.\n");
        return 1;
    }

    // Read each word in the file
    char word[LENGTH + 1];

    while (fscanf(source, "%s", word) != EOF)
    {
        // Add each word to the hash table

        // Create space for a new hash table node
        node *new_word = malloc(sizeof(node));
        if (new_word == NULL)
        {
            return false;
        }
        // Copy the word into the new node
        strcpy(new_word->word, word);

        // Hash the word to obtain its hash value
        hash_value = hash(word);

        // Insert the new node into the hash table (using the index specified by its hash value)
        new_word->next = table[hash_value];
        table[hash_value] = new_word;
        word_count++;
    }

    // Close the dictionary file
    fclose(source);
    return true;
}

// Returns number of words in dictionary if loaded, else 0 if not yet loaded
unsigned int size(void)
{
    // TODO
    if (word_count > 0)
    {
        return word_count;
    }
    return 0;
}

// Unloads dictionary from memory, returning true if successful, else false
bool unload(void)
{
    // TODO
    for (int i = 0; i < N; i++)
    {
        // cursor to start of linked list
        node *cursor = table[i];

        // if not NULL
        while (cursor != NULL)
        {
            // create temp
            node *tmp = cursor;
            cursor = cursor->next;
            free(tmp);
        }
    }
    return true;
}
