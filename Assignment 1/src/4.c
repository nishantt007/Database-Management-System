#include <stdio.h>
#include <stdlib.h>

void main()
{
    FILE* fp1 = fopen("D:/College Assignments/DBMS Lab Assignments/Assignment 1/emp.txt", "r");
    FILE* fp2 = fopen("D:/College Assignments/DBMS Lab Assignments/Assignment 1/append.txt", "a");
    if(fp1 == NULL || fp2 == NULL)
    {
        puts("Could not open the required files...!!!");
        return;
    }

    char ch;
    while( (ch = fgetc(fp1)) != EOF)
    {
        fputc(ch, fp2);
    }

    printf("The two files were appended successfully!");

    fclose(fp1);
    fclose(fp2);
}  