#include <stdio.h>
#include <stdlib.h>

typedef struct student{
    int rno;
    char name[25];
    struct subject{
        int scode;
        char sname[25];
        int mark;
    }sub[3];
    int total;
    float per;
}student;

void create()
{
    student *s;
    FILE *fp;
    int n,i,j;
    printf("Enter the no. of students record: ");
    scanf("%d", &n);

    s = (student*)calloc(n, sizeof(student));
    fp = fopen("students.txt","w");

    for(i=0;i<n;i++)
    {
        s[i].total = 0;
        s[i].per = 0;
        printf("Enter Roll No.: ");
        scanf("%d", &s[i]);
        fflush(stdin);  //While taking an input string with spaces, the buffer does not get cleared for the next input and considers the previous input for the same. To solve this problem fflush(stdin) is used to clear the stream/buffer. It returns zero, if successful otherwise, returns EOF and feof error indicator is set.
        printf("Enter Name: ");
        gets(s[i].name);
        for(j=0;j<3;j++)
        {
            printf("Enter marks of SUBJECT %d: ", j+1);
            scanf("%d", &s[i].sub[j].mark);
            s[i].total += s[i].sub[j].mark;
        }
        s[i].per = s[i].total / 3.0;
        fwrite(&s[i],sizeof(student),1,fp);  //fwrite writes data from the array pointed to, by ptr to the given stream
    }
    fclose(fp);
}

void display()
{
    student s1;
    FILE *fp;
    int j;
    fp = fopen("students.txt", "r");
    while(fread(&s1,sizeof(student),1,fp))
    {
        printf("\n%-5d%-20s", s1.rno, s1.name);  //%-5d means space before printing rno, %-20s means ... name
        for(j=0;j<3;j++)
        {
            printf("%4d", s1.sub[j].mark);
        }
        printf("%5d%7.2f",s1.total, s1.per);
    }
    fclose(fp);
}

void append()
{
    student  *s;
    FILE *fp;
    int n,i,j;
    printf("Enter the no. of students record: ");
    scanf("%d", &n);

    s = (student*)calloc(n, sizeof(student));
    fp = fopen("students.txt","a");

    for(i=0;i<n;i++)
    {
        s[i].total = 0;
        s[i].per = 0;
        printf("Enter Roll No.: ");
        scanf("%d", &s[i]);
        fflush(stdin);
        printf("Enter Name: ");
        gets(s[i].name);
        for(j=0;j<3;j++)
        {
            printf("Enter marks of subject %d: ",j+1);
            scanf("%d", &s[i].sub[j].mark);
            s[i].total += s[i].sub[j].mark;
        }
        s[i].per = s[i].total / 3.0;
        fwrite(&s[i],sizeof(student),1,fp);
    }
    fclose(fp);
}

void no_of_rec()
{
    student s1;
    FILE *fp;
    fp = fopen("students.txt","r");
    fseek(fp,0,SEEK_END);  //fseek() is used to move file pointer in a given file to a specific position, (here from start to end)
    int n = ftell(fp)/sizeof(student);  //ftell returns the current file position of the specified stream with respect to the starting of the file
    printf("\n\nNo. of Students records = %d", n);
    fclose(fp);
}

void search()
{
    student s1;
    FILE *fp;
    int j, rno, found;
    fp = fopen("students.txt", "r");
    printf("Enter roll no. to search: ");
    scanf("%d", &rno);
    while(fread(&s1,sizeof(student),1,fp)) //fread reads data from the given stream into the array pointed to, by ptr
    {
        if(s1.rno == rno)
        {
            found = 1;
            printf("\n%-5d%-20s", s1.rno, s1.name);
            for(j=0;j<3;j++)
            {
                printf("%4d", s1.sub[j].mark);
            }
            printf("%5d%7.2f",s1.total, s1.per);
        }
    }
    if(found!=1)
        printf("\n RECORD NOT FOUND...!!!");

    fclose(fp);
}

void modify()
{
    student s1;
    FILE *fp, *fp1;
    int j, rno, found;
    fp = fopen("students.txt", "r");
    fp1 = fopen("temp.txt", "w");
    printf("Enter roll no. to modify: ");
    scanf("%d", &rno);
    while(fread(&s1,sizeof(student),1,fp))
    {
        if(s1.rno == rno)
        {
            s1.total = 0;
            s1.per = 0;
            found = 1;
            fflush(stdin);
            printf("Enter new name: ");
            gets(s1.name);  
            for(j=0;j<3;j++)
            {
                printf("Enter new marks of SUBJECT %d: ",j+1);
                scanf("%d", &s1.sub[j].mark);
                s1.total += s1.sub[j].mark;
            }
            s1.per = s1.total / 3.0;
        }
        fwrite(&s1,sizeof(student),1,fp1);
    }

    fclose(fp);
    fclose(fp1);

    if(found==1)
    {
        fp1 = fopen("temp.txt", "r");
        fp = fopen("students.txt", "w");

        while(fread(&s1,sizeof(student),1,fp1))
        {
            fwrite(&s1,sizeof(student),1,fp);
        }

        fclose(fp);
        fclose(fp1);
    }
    else
        printf("\n RECORD NOT FOUND...!!!");
}

void delete()
{
    student s1;
    FILE *fp, *fp1;
    int j, rno, found;
    fp = fopen("students.txt", "r");
    fp1 = fopen("temp.txt", "w");
    printf("Enter roll no. to delete: ");
    scanf("%d", &rno);
    while(fread(&s1,sizeof(student),1,fp))
    {
        if(s1.rno == rno)
            found = 1;
        else        
            fwrite(&s1,sizeof(student),1,fp1);  //fwrite writes data from the array pointed to, by ptr to the given stream
    }

    fclose(fp);
    fclose(fp1);
    
    if(found==1)
    {
        fp1 = fopen("temp.txt", "r");
        fp = fopen("students.txt", "w");

        while(fread(&s1,sizeof(student),1,fp1))
        {
            fwrite(&s1,sizeof(student),1,fp);
        }

        fclose(fp);
        fclose(fp1);
    }
    else
        printf("\n RECORD NOT FOUND...!!!");
}

int main()
{
    printf("******STUDENTS' RECORDS*******");
    int ch;
    do{
        printf("\n1.CREATE");
        printf("\n2.DISPLAY");
        printf("\n3.APPEND");
        printf("\n4.NO. OF RECORDS");
        printf("\n5.SEARCH");
        printf("\n6.MODIFY");
        printf("\n7.DELETE");
        printf("\n0.EXIT");

        printf("\nEnter your Choice: ");
        scanf("%d", &ch);

        switch(ch)
        {
            case 1:
                create();
                break;
            case 2:
                display();
                break;
            case 3:
                append();
                break;
            case 4:
                no_of_rec();
                break;
            case 5:
                search();
                break;
            case 6:
                modify();
                break;
            case 7:
                delete();
                break;
        }
        
    }while(ch!=0);

    return 0;
}