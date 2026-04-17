#include <stdio.h>
#include <stdlib.h>

void main()
{
    FILE* fp;
    int ch;
    fp = fopen("D:/College Assignments/DBMS Lab Assignments/Assignment 1/emp.txt", "r");
    if(fp == NULL)
    {
        printf("File does not exist!!");
        return;
    }

    while( (ch = fgetc(fp)) != EOF)
    {
        printf("%c", ch);
    }

    fclose(fp);
}  