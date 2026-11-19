#include <stdio.h>
#include <string.h>
#include <ncurses.h>


WINDOW *create_newwin(int height, int width, int starty, int startx); // Declares the function that will return the pointer to the new window
void destroy_win(WINDOW *local_win); // Will run the delwin funciton on the window stored at the window pointer
int change_val(int* val, int iter, int type);

int main(){
	WINDOW *my_win;
	int height, width, starty, startx;
	int ch;

	initscr();
	raw();
	keypad(stdscr, TRUE);	
	noecho();

	height = LINES/2;
	width = COLS/2;
	starty = (LINES - height) / 2;	/* Calculating for a center placement */
	startx = (COLS - width) / 2;	/* of the window		*/
	printw("Press F1 to exit");
	refresh();
	my_win = create_newwin(height, width, starty, startx);

	while(((ch=getch()) != KEY_F(1))){
		switch(ch){	
			case KEY_LEFT:
				destroy_win(my_win);
				my_win = create_newwin(height, change_val(&width,2,0), starty, ++startx);
				break;
			case KEY_RIGHT:
				destroy_win(my_win);
				my_win = create_newwin(height, change_val(&width,2,1), starty, --startx);
				break;
			case KEY_UP:
				destroy_win(my_win);
				my_win = create_newwin(change_val(&height,2,1), width, --starty, startx);
				break;
			case KEY_DOWN:
				destroy_win(my_win);
				my_win = create_newwin(change_val(&height,2,0), width, ++starty, startx);
				break;	
		}
	}	

	endwin();

	return 0;
}


int change_val(int* val, int iter, int type){
	if (type == 0){
		for (int i=0; i<iter; ++i){
			-- *val;
		}
	} else if (type == 1){
		for (int i=0; i<iter; ++i){
			++ *val;
		}
	}
	return *val;
}

WINDOW *create_newwin(int height, int width, int starty, int startx){
	WINDOW *local_win;

	local_win=newwin(height, width, starty, startx);
	box(local_win, 0, 0);

	wrefresh(local_win);	

	return local_win;
}

void destroy_win(WINDOW *local_win){
	wborder(local_win, ' ',' ',' ',' ',' ',' ',' ',' ');

	wrefresh(local_win);
	delwin(local_win);
}
