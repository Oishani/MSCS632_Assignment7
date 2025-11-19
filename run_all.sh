#!/bin/bash

# Script to compile and run statistics calculators in all three languages

set -e  # Exit on error

echo "======================================================================"
echo "Statistics Calculator - Multi-Language Implementation"
echo "======================================================================"
echo ""
echo "This script demonstrates basic statistics calculations (mean, median,"
echo "and mode) across three programming paradigms:"
echo "  - C (Procedural)"
echo "  - OCaml (Functional)"
echo "  - Python (Object-Oriented)"
echo ""
echo "======================================================================"
echo ""

# Test datasets
echo "Preloaded test datasets:"
echo "  Dataset 1: [5, 2, 8, 2, 9, 1, 5, 5, 7, 3]"
echo "  Dataset 2: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]"
echo "  Dataset 3: [10, 10, 20, 20, 30, 30]"
echo ""
echo "======================================================================"
echo ""

# Function to run C program
run_c() {
    echo "----------------------------------------------------------------------"
    echo "RUNNING C IMPLEMENTATION (Procedural Paradigm)"
    echo "----------------------------------------------------------------------"
    echo ""
    
    # Compile C program
    echo "Compiling C program..."
    cd c
    gcc -o statistics statistics.c -std=c99
    echo "Compilation successful!"
    echo ""
    
    echo "--- Test 1: Default Dataset ---"
    ./statistics
    echo ""
    
    echo "--- Test 2: Even-sized Dataset (for median calculation) ---"
    ./statistics 1 2 3 4 5 6 7 8 9 10
    echo ""
    
    echo "--- Test 3: Multiple Modes ---"
    ./statistics 10 10 20 20 30 30
    echo ""
    
    cd ..
}

# Function to run OCaml program
run_ocaml() {
    echo "----------------------------------------------------------------------"
    echo "RUNNING OCAML IMPLEMENTATION (Functional Paradigm)"
    echo "----------------------------------------------------------------------"
    echo ""
    
    # Check if OCaml is installed
    if ! command -v ocamlopt &> /dev/null && ! command -v ocamlc &> /dev/null; then
        echo "⚠️  OCaml is not installed on this system."
        echo ""
        echo "To install OCaml:"
        echo "  macOS:   brew install ocaml"
        echo "  Ubuntu:  sudo apt-get install ocaml"
        echo ""
        echo "Skipping OCaml tests..."
        echo ""
        return 1
    fi
    
    # Compile OCaml program
    echo "Compiling OCaml program..."
    cd ocaml
    
    # Try native compiler first, fall back to bytecode
    if command -v ocamlopt &> /dev/null; then
        ocamlopt -o statistics statistics.ml
    else
        ocamlc -o statistics statistics.ml
    fi
    
    echo "Compilation successful!"
    echo ""
    
    echo "--- Test 1: Default Dataset ---"
    ./statistics
    echo ""
    
    echo "--- Test 2: Even-sized Dataset (for median calculation) ---"
    ./statistics 1 2 3 4 5 6 7 8 9 10
    echo ""
    
    echo "--- Test 3: Multiple Modes ---"
    ./statistics 10 10 20 20 30 30
    echo ""
    
    cd ..
}

# Function to run Python program
run_python() {
    echo "----------------------------------------------------------------------"
    echo "RUNNING PYTHON IMPLEMENTATION (Object-Oriented Paradigm)"
    echo "----------------------------------------------------------------------"
    echo ""
    
    echo "Running Python program..."
    cd python
    chmod +x statistics.py
    echo ""
    
    echo "--- Test 1: Default Dataset ---"
    ./statistics.py
    echo ""
    
    echo "--- Test 2: Even-sized Dataset (for median calculation) ---"
    ./statistics.py 1 2 3 4 5 6 7 8 9 10
    echo ""
    
    echo "--- Test 3: Multiple Modes ---"
    ./statistics.py 10 10 20 20 30 30
    echo ""
    
    cd ..
}

# Check if specific language is requested
if [ $# -eq 1 ]; then
    case $1 in
        c|C)
            run_c
            ;;
        ocaml|OCaml|OCAML)
            run_ocaml
            ;;
        python|Python|PYTHON)
            run_python
            ;;
        *)
            echo "Unknown language: $1"
            echo "Usage: $0 [c|ocaml|python]"
            echo "  Run without arguments to execute all languages"
            exit 1
            ;;
    esac
else
    # Run all languages
    run_c
    ocaml_ran=true
    run_ocaml || ocaml_ran=false
    run_python
    
    echo "======================================================================"
    echo "ALL TESTS COMPLETED"
    echo "======================================================================"
    echo ""
    echo "Summary:"
    echo "  ✓ C implementation demonstrates procedural programming"
    if [ "$ocaml_ran" = true ]; then
        echo "  ✓ OCaml implementation demonstrates functional programming"
    else
        echo "  ⚠ OCaml implementation skipped (not installed)"
    fi
    echo "  ✓ Python implementation demonstrates object-oriented programming"
    echo ""
    echo "All implementations calculate:"
    echo "  • Mean (average of all values)"
    echo "  • Median (middle value when sorted)"
    echo "  • Mode (most frequently occurring value(s))"
    echo "======================================================================"
fi
