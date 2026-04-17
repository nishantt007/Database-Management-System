#include <stdio.h>
#include <stdlib.h>

void main()
{
    FILE* fp;
    char name[20];
    int age;
    float salary;

    fp = fopen("D:/College Assignments/DBMS Lab Assignments/Assignment 1/emp.txt", "w");
    if(fp == NULL)
    {
        printf("File does not exist!!");
        return;
    }

    printf("ENTER your name: ");
    scanf("%s", name);
    fprintf(fp, "Name = %s\n", name);
    printf("ENTER your age: ");
    scanf("%d", &age);
    fprintf(fp, "Age = %d\n", age);
    printf("ENTER your salary: ");
    scanf("%f", &salary);
    fprintf(fp, "Name = %f\n", salary);

    printf("A new file was created successfully with above detalis..!!");
    fclose(fp);
}