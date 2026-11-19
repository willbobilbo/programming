#include <stdio.h>
#include <strings.h>


void increment(int *val, int iter);

int main(){
	int val=20;

	printf("Initial value: %d\n",val);

	increment(&val, 2);

	printf("Final value: %d",val);
	return 0;
}

void increment(int *val, int iter){
	printf("Changing %d, with iterations: %d\n", *val, iter);
	for (int i=0; i<iter; ++i){
		++*val;
	}
	printf("Value is now: %d\n",*val);
}

