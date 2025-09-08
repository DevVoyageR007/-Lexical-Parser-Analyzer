#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symbol_table.h"

Symbol* head = NULL;

void insert_symbol(const char* name, VarType type) {
    Symbol* new_symbol = (Symbol*)malloc(sizeof(Symbol));
    strncpy(new_symbol->name, name, 49);
    new_symbol->name[49] = '\0';
    new_symbol->type = type;
    new_symbol->next = head;
    head = new_symbol;
}

int exists(const char* name) {
    Symbol* temp = head;
    while (temp != NULL) {
        if (strcmp(temp->name, name) == 0) return 1;
        temp = temp->next;
    }
    return 0;
}

VarType get_type(const char* name) {
    Symbol* temp = head;
    while (temp != NULL) {
        if (strcmp(temp->name, name) == 0) return temp->type;
        temp = temp->next;
    }
    printf("Semantic Error: Variable '%s' not declared\n", name);
    exit(1);
}

void print_symbols() {
    Symbol* temp = head;
    printf("\nSymbol Table:\n");
    while (temp != NULL) {
        const char* typeStr;
        switch(temp->type) {
            case INT_TYPE: typeStr = "int"; break;
            case FLOAT_TYPE: typeStr = "float"; break;
            case CHAR_TYPE: typeStr = "char"; break;
            default: typeStr = "unknown";
        }
        printf("Name: %-15s Type: %s\n", temp->name, typeStr);
        temp = temp->next;
    }
}