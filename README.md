# Custom Unix Shell in C++

A lightweight Unix-style shell implemented in C++. This project demonstrates fundamental operating system concepts including command parsing, process creation, execution of external programs, and built-in shell commands.

## Overview

This shell provides an interactive command-line interface that allows users to execute commands similarly to a traditional Unix shell. The project was developed to explore process management, system calls, and command interpretation in a Linux environment.

## Features

- Interactive command prompt
- Command parsing and tokenization
- Execution of external programs
- Support for built-in commands
- Error handling and validation
- Automated build process using Makefile
- Unit testing using GoogleTest

## Technologies

- C++
- Makefile
- GoogleTest
- Linux/Unix System Calls

## Project Structure

```text
.
├── src/
├── include/
├── lib/
├── test/
├── googletest/
├── obj/      ← generated during build
├── Makefile
└── README.md
```

## Building the Project

Compile the shell using:

```bash
make
```

This generates the executable.

## Running the Shell

Launch the shell with:

```bash
./tsh
```

Example session:

```bash
tsh> pwd
/home/user/project

tsh> ls
src include tests Makefile README.md

tsh> exit
```

## Running Unit Tests

This project uses GoogleTest to verify shell functionality.

Run the test suite with:

```bash
make test
```

Tests cover:

- Command parsing
- Built-in command behavior
- Input validation
- Error handling

## Cleaning Build Files

Remove generated binaries and object files:

```bash
make clean
```

## Learning Objectives

This project was designed to strengthen understanding of:

- Operating system fundamentals
- Process creation and management
- Command-line interfaces
- C++ software development
- Automated testing practices
- Build systems using Make
