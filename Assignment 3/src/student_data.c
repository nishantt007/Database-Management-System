#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

struct student{
    int age;
    int rec;
    char fname[25];
    int jee_marks;
    char city[25];
};

struct index{
    char fname[25];
    int rec;
};

struct city_index{
    char city[25];
    int rec;
};

struct age_index{
    int age;
    int rec;
};

void sort();
void add_record()
{
    struct student input;
    printf("\n\tEnter the FIRST NAME: ");
    scanf("%s", input.fname);
    printf("\tEnter the JEE MARKS: ");
    scanf("%d", &input.jee_marks);
    printf("\tEnter the CITY (Q/W/E/R): ");
    scanf("%s", input.city);
    printf("\tEnter the AGE: ");
    scanf("%d", &input.age);

    FILE *fp;
    fp = fopen("student_data.txt", "a");
    fwrite(&input, sizeof(input), 1, fp);
    fclose(fp);
    sort();
}


void sort()
{
    int count = 0;
    int i;
    struct student temp;

    FILE *fp;
    fp = fopen("student_data.txt", "r");
    while (fread(&temp, sizeof(temp), 1, fp))
    {
        count = count + 1;
    } 
    fclose(fp);
    fp = fopen("student_data.txt", "r");
    struct student arr[count];
    for (i = 0; i < count; i++)
    {
        fread(&arr[i], sizeof(struct student), 1, fp);
    } 

    int j;
    struct student k;
    for (i = 0; i < count; i++)
    {
        for (j = i + 1; j < count; j++)
        {
            if (arr[j].jee_marks <= arr[i].jee_marks)
            {
                k = arr[i];
                arr[i] = arr[j];
                arr[j] = k;
            }
        }
    } 
    fclose(fp);
    fp = fopen("student_data.txt", "w");

    for (i = count - 1; i >= 0; i--)
    {
        arr[i].rec = count - i;
        fwrite(&arr[i], sizeof(temp), 1, fp);
    } 
    fclose(fp);
    FILE *tp;
    struct index arr2[count];
    for (i = 0; i < count; i++)
    {
        strcpy(arr2[i].fname, arr[i].fname);
        arr2[i].rec = arr[i].rec;
    }

    struct index l;
    for (i = 0; i < count; i++)
    {
    for (j = i + 1; j < count; j++)
        {
            if (strcmp(arr2[i].fname, arr2[j].fname) > 0)
            {
                l = arr2[i];
                arr2[i] = arr2[j];
                arr2[j] = l;
            }
        }
    }
    tp = fopen("Fname_index.txt", "w");

    for (i = 0; i < count; i++)
    {
        l = arr2[i];
        fwrite(&l, sizeof(l), 1, tp);
    }
    fclose(tp);
    struct student arr3[count];
    for (i = 0; i < count; i++)
    {
        arr3[i] = arr[i];
    } 
    for (i=0; i<count; i++)
    {
        for (j = i + 1; j < count; j++)
        {
            if (strcmp(arr3[i].city, arr3[j].city) > 0)
            {
                k = arr3[i];
                arr3[i] = arr3[j];
                arr3[j] = k;
            }
        }
    }
    tp = fopen("City_index.txt", "w");
    for (i = 0; i < count; i++)
    {
        k= arr3[i];
        fwrite(&k, sizeof(k), 1, tp);
    } 
    fclose(tp);

    struct student arr4[count];
    for (i = 0; i < count; i++)
    {
        arr4[i] = arr[i];
    } 
    for (i=0; i<count; i++)
    {
        for (j = i + 1; j < count; j++)
        {
            if (arr4[i].age>arr4[j].age)
            {
                k = arr4[i];
                arr4[i] = arr4[j];
                arr4[j] = k;
            }
        }
    } 

    struct age_index a;
    tp = fopen("Age_index.txt", "w");
    for (i = 0; i < count; i++)
    {
        a.age= arr4[i].age;
        a.rec=arr4[i].rec;
        fwrite(&a, sizeof(a), 1, tp);
    } 
    fclose(tp);
}


void search_name()
{
    FILE *fp;
    fp = fopen("Fname_index.txt", "r");
    char name[25];
    struct index temp;

    FILE *tp;
    int rec;
    int i;
    printf("\n\tEnter the NAME to search: ");
    scanf("%s", name);
    while (fread(&temp, sizeof(temp), 1, fp) != 0)
    {
        if (strcmp(temp.fname, name) == 0)
        {
            rec = temp.rec;
            break;
        }  
        else
        {
            rec = 0;
            continue;
        }
    }

    fclose(fp);
    if (rec == 0)
    {
        printf("\n\tERROR..!! Record not found..!!");
    }  
    else
    {
        printf("\n\t      RECORD FOUND    \n\n");
        tp = fopen("student_data.txt", "r");
        fseek(tp, (rec - 1) * sizeof(struct student), SEEK_SET);

        struct student output;
        fread(&output, sizeof(struct student), 1, tp);
        printf("\n\tNAME\t|\tRECORD\t|\tJEE_MARKS\t|\tCITY");
        printf("\n\t%s\t|\t%d\t|\t%d\t\t|\t%s\n", output.fname, output.rec, output.jee_marks, output.city);
        fclose(tp);
    }
}


void display()
{
    FILE *fp;
    fp = fopen("student_data.txt", "r");
    struct student output;

    printf("\n\tRECORD\t|\tJEE_MARKS\t|\tCITY\t|\tNAME");
    while (fread(&output, sizeof(struct student), 1, fp))
    {
        printf("\n\t%d\t|\t%d\t\t|\t%s\t|\t%s", output.rec, output.jee_marks, output.city, output.fname);
    }
    fclose(fp);
}


void display_fname_order()
{
    FILE *tp,*tp1;
    tp = fopen("Fname_index.txt", "r");
    struct index output;

    printf("\n\tRECORD\t|\tCITY\t|\tAGE\t|\tJEE_MARKS\t|\tNAME");
    while (fread(&output, sizeof(output), 1, tp) != 0)
    {
        tp1 = fopen("student_data.txt", "r");
        struct student output1;
        while(fread(&output1, sizeof(output1), 1, tp1)!=0)
        {
            if(output1.rec==output.rec)
            {
                break;
            }
        } 
        fclose(tp1);
        
        printf("\n\t%d\t|\t%s\t|\t%d\t|\t%d\t\t|\t%s", output.rec, output1.city, output1.age, output1.jee_marks, output.fname);
    } 
    fclose(tp);
}


void display_order()
{
    FILE *fp;
    fp = fopen("City_index.txt", "r");
    struct student output;

    printf("\n\tCITY\t|\tRECORD\t|\tAGE\t|\tJEE_MARKS\t|\tNAME");
    while (fread(&output, sizeof(struct student), 1, fp))
    {
        printf("\n\t%s\t|\t%d\t|\t%d\t|\t%d\t\t|\t%s", output.city, output.rec,output.age,output.jee_marks,output.fname);
    } 
    fclose(fp);
}

void display_city()
{
    FILE *fp;
    fp = fopen("student_data.txt", "r");
    struct student output;
    char temp[25] = "Q";

    printf("\n\n\tFrom CITY Q :");
    printf("\n\tNAME\t|\tRECORD\t|\tJEE_MARKS\t|\tAGE");
    while (fread(&output, sizeof(output), 1, fp) != 0)
    {
        if (strcmp(output.city, temp) == 0)
        {
            printf("\n\t%s\t|\t%d\t|\t%d\t\t|\t%d", output.fname, output.rec, output.jee_marks, output.age);
        }
    } 
    
    rewind(fp);
    char temp1[25] = "W";
    printf("\n\n\tFrom CITY W:");
    printf("\n\tNAME\t|\tRECORD\t|\tJEE_MARKS\t|\tAGE");
    while (fread(&output, sizeof(output), 1, fp) != 0)
    {
        if (strcmp(output.city, temp1) == 0)
        {
            printf("\n\t%s\t|\t%d\t|\t%d\t\t|\t%d", output.fname, output.rec, output.jee_marks,output.age);
        }
    }

    rewind(fp);
    char temp2[25] = "E";
    printf("\n\n\tFrom CITY E:");
    printf("\n\tNAME\t|\tRECORD\t|\tJEE_MARKS\t|\tAGE");
    while (fread(&output, sizeof(output), 1, fp) != 0)
    {
        if (strcmp(output.city, temp2) == 0)
        {
            printf("\n\t%s\t|\t%d\t|\t%d\t\t|\t%d", output.fname, output.rec, output.jee_marks,output.age);
        }
    }

    rewind(fp);
    char temp3[25] = "R";
    printf("\n\n\tFrom CITY R:");
    printf("\n\tNAME\t|\tRECORD\t|\tJEE_MARKS\t|\tAGE");
    while (fread(&output, sizeof(output), 1, fp) != 0)
    {
        if (strcmp(output.city, temp3) == 0)
        {
            printf("\n\t%s\t|\t%d\t|\t%d\t\t|\t%d", output.fname, output.rec, output.jee_marks,output.age);
        }
    }
    printf("\n");
    fclose(fp);
}


void main()
{
    clock_t start, end;
    double runtime;
    int n;
    printf("\n\n\t****INDEX-SEQUENNTIAL ACCESS FILE ORGANIZATION****\n\n");
    printf("\tPRESS 1 - ADD new record.\n");
    printf("\tPRESS 2 - DISPLAY records of main file.\n");
    printf("\tPRESS 3 - DISPLAY list of students in ascending order of F_NAME.\n");
    printf("\tPRESS 4 - SEARCH for the student's F_NAME using INDEX FILE and DISPLAY the record from the student file.\n");
    printf("\tPRESS 5 - SHOW the execution time to display city wise records of students from the sequential file.\n");
    printf("\tPRESS 6 - Show the execution time to display city wise records of students by creating the student's City using INDEX FILE.\n");
    printf("\tPRESS 7 - EXIT.");
    while (1)
    {
        printf("\n\n\tENTER YOUR CHOICE: ");
        scanf("%d", &n);
        switch (n)
        { 
            case 1: 
                add_record();
                break;
            case 2:
                display();
                break;
            case 3:
                display_fname_order();
                break;
            case 4:
                search_name();
                break;
            case 5:
                start = clock();
                display_city();
                end = clock();
                runtime = ((double)(end - start)) / CLOCKS_PER_SEC;
                printf("\n\tRUNTIME FOR THIS = %lf\n", runtime);
                break;
            case 6:
                start = clock();
                display_order();
                end = clock();
                runtime = ((double)(end - start)) / CLOCKS_PER_SEC;
                printf("\n\n\tRUNTIME FOR THIS = %lf\n", runtime);
                break;
            case 7:
                exit(1);
        }
    }
}