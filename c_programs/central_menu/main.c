#include <stdio.h>
#include <strings.h>
#include <ncurses.h>

#define KEY_ESC 27

WINDOW* create_window(int height, int width, int starty, int startx);
void delete_window(WINDOW *local_win);

void window_loop(WINDOW *local_win){
	int x, y, max_x, max_y;
	int ch;
	getyx(local_win,y,x);
	++x;
	++y;
	wmove(local_win,y,x);
	getmaxyx(local_win,max_y,max_x);

	while((ch=wgetch(local_win)) != KEY_ESC){
		getyx(local_win,y,x);


		if (ch==KEY_BACKSPACE){
			if (x != 1){
				wmove(local_win,y,x-1);
				wprintw(local_win," ");
				wmove(local_win,y,x-1);
				wrefresh(local_win);
			} else {
				wmove(local_win,y-1,max_x-2);
				wprintw(local_win," ");
				wmove(local_win,y-1,max_x-2);
				wrefresh(local_win);
			}
		} else if(ch=='\n'){
			wprintw(local_win,"%c ",ch);
			wrefresh(local_win);
		} else {
			if (x!=max_x-2 || y!=max_y-2){
				wprintw(local_win,"%c",ch);
				wrefresh(local_win);
			}
		}
		box(local_win, 0, 0);
		wrefresh(local_win);
		
		getyx(local_win,y,x);
		if (x==max_x-1){
			x=1;
			++y;
		}
		if (y==max_y-1){
			--y;
			x=max_x-2;
		}
		if (x==0){
			++x;
		}
		if (y==0){
			++y;
			x=1;
		}
		wmove(local_win,y,x);
		wrefresh(local_win);
	}


	box(local_win,0,0);
	wrefresh(local_win);
	refresh();
}


int main(){
	WINDOW *menu;
	int height, width, starty, startx;


	initscr();
	raw();
	noecho();
	keypad(stdscr, TRUE);
	
	printw("Press enter to escape");

	height= 10;
	width= 40;
	starty= (LINES-height)/2;
	startx= (COLS-width)/2;

	refresh();
	menu=create_window(height, width, starty, startx);

	window_loop(menu);

	getch();
	endwin();

	return 0;
}


WINDOW* create_window(int height, int width, int starty, int startx){
	WINDOW *local_win;
	local_win=newwin(height, width, starty, startx);
	keypad(local_win,TRUE);
	box(local_win,0,0);
	wrefresh(local_win);

	return local_win;
}

void delete_window(WINDOW *local_win){
	wborder(local_win, ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ');
	wrefresh(local_win);
	delwin(local_win);
}
