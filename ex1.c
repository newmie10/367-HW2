#include <stdio.h>

void functionOne(char *buf, char *arg2, int arg1) {
	int count = arg1;
	char *write_from = arg2;
	char *write_to = buf;

	while (count != 0 && *write_from != '\0') {
		*write_to = *write_from;
		count--;
		write_from++;
		write_to++;
	}
	return;
}

int main(int argc, char** argv) {
	if (argc <= 2) {
		puts("Not enough argument!");
		return -1;
	}

	int arg1 = atoi(argv[1]);
	char buf[512];	

	if (arg1 >= 512) {
		puts("Count is too large!");
		return -2;
	}

	functionOne(buf, argv[2], arg1);

	printf("The following string was stored: %s\n", buf);

	return 0;
}
