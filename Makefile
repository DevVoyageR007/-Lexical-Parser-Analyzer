all: project

project: lexer.o parser.o symbol_table.o
	gcc -o project lexer.o parser.o symbol_table.o

lexer.o: lexer.c parser.h
	gcc -c lexer.c

parser.o: parser.c
	gcc -c parser.c

symbol_table.o: symbol_table.c symbol_table.h
	gcc -c symbol_table.c

lexer.c: lexer.l
	flex -o lexer.c lexer.l

parser.c parser.h: parser.y
	bison -d -o parser.c parser.y

clean:
	rm -f *.o *.c *.h project
