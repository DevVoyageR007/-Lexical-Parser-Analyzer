# 📘 Lexical-Parser-Analyzer

## 📌 Description
**Lexical & Parser Analyzer** is a compiler design project that performs both **lexical analysis** (tokenization) and **syntax parsing**.  
The lexical analyzer breaks input source code into tokens, while the parser checks if the token stream follows the grammar rules.  

This project demonstrates the **front-end of a compiler**, showcasing how source code is processed and validated step by step.  

## 🚀 Features
- ✅ Tokenizes source code into identifiers, keywords, operators, literals  
- ✅ Parses token sequence based on defined grammar  
- ✅ Reports syntax errors with line numbers  
- ✅ Supports semantic checks (if implemented)  
- ✅ Easy to extend with new grammar rules  

## 🛠️ Technologies & Tools
- **Flex (Lex)** → Lexical analysis (token generation)  
- **Bison (Yacc)** → Parser generation (grammar checking)  
- **C/C++** → Backend implementation  
- **GCC** → Compilation  

## 📐 Working Principle
1. **Lexical Analyzer (Scanner)**  
   - Reads input program  
   - Splits into tokens (keywords, identifiers, operators, constants, etc.)  

2. **Parser (Syntax Analyzer)**  
   - Reads tokens from scanner  
   - Validates tokens against grammar rules  
   - Reports syntax errors or confirms validity  

3. *(Optional)* Semantic checks → Ensures variable declarations, type matching, etc.
