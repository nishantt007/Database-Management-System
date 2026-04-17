#include <stdio.h>
#include <stdlib.h>

void main()
{
    FILE* fp;
    int ch;
    fp = fopen("D:/College Assignments/DBMS Lab Assignments/Assignment 1/test.txt", "w");
    if(fp == NULL)
    {
        printf("File does not exist!!");
        return;
    }

    fputc('A' , fp);
    fprintf(fp , "\nHey there!!");

    printf("One character and string inserted successfully...!!!");

    fclose(fp);
}  