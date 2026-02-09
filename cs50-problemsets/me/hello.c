#include <cs50.h>
#include <stdio.h>

int main(void)
{
    string answer = get_string("What's yours name? ");
    printf("hello, %s\n", answer);
}
