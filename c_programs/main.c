#include <stdio.h>
#include <string.h>

int main(){

	char password[] = "password1234";
	char i[20];
	printf("[?] Enter password:  ");
	fgets(i, sizeof(i), stdin);
	i[strcspn(i,"\n")] = '\0';
	
	int cmp = strcmp(i,password);

	if (cmp==0){
		printf("[!] YOU HAVE WON! ");
	} else {
		printf("[!] FAILED");
	}

	return 0;
}
