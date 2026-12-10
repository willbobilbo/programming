#include <stdio.h>
#include <strings.h>

int main(){
	printf("Testing if cases: \n");
	int x;
	int y;
	printf("Enter x: ");
	scanf("%d",&x);
	printf("Enter y: ");
	scanf("%d",&y);
	printf("x=%d | y=%d\n",x,y);
	if (x==y){
		printf("x==y\n");
	} else if (x>y) {
		printf("x>y\n");
	} else if (x<y) {
		printf("x<y\n");
	}
}
