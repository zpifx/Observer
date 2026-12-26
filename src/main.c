#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#include "cli/commands.h"

void print_usage(const char *program_name) 
{
    printf("Usage: %s <command> [args...]\n", program_name);
    printf("Commands:\n");
    printf("  start   - Start the observer\n");
    printf("  stop    - Stop the observer\n");
    printf("  status  - Check the status of the observer\n");
}

void arg_check(int argc, int min_args, const char *program_name) 
{
    if (argc < min_args) {
        fprintf(stderr, "Error: Not enough arguments provided.\n");
        print_usage(program_name);
        exit(EXIT_FAILURE);
    }
}

int main(int argc, char *argv[]) 
{
    arg_check(argc, 2, argv[0]);

    execute_command(argv[1], (const char **)(argv + 2));
}