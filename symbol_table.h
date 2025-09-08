#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

typedef enum { 
    INT_TYPE = 1, 
    FLOAT_TYPE = 2,
    CHAR_TYPE = 3 
} VarType;

typedef struct Symbol {
    char name[50];
    VarType type;
    struct Symbol* next;
} Symbol;

void insert_symbol(const char* name, VarType type);
VarType get_type(const char* name);
int exists(const char* name);
void print_symbols();

#endif