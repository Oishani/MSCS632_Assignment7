# Statistics Calculator - Multi-Language Implementation

## Overview

This project implements a statistics calculator that computes **mean**, **median**, and **mode** for a list of integers. The program is implemented in three different programming languages, each demonstrating a distinct programming paradigm:

- **C**: Procedural Programming
- **OCaml**: Functional Programming  
- **Python**: Object-Oriented Programming

## Project Structure

```
.
├── README.md              # This file
├── run_all.sh            # Script to compile and run all implementations
├── c/
│   └── statistics.c      # C implementation (Procedural)
├── ocaml/
│   └── statistics.ml     # OCaml implementation (Functional)
└── python/
    └── statistics.py     # Python implementation (Object-Oriented)
```

## Features

Each implementation calculates the following statistics:

1. **Mean**: The average of all integers in the list
   - Formula: sum of all values / number of values

2. **Median**: The middle value when the list is sorted
   - For odd-length lists: the middle element
   - For even-length lists: the average of the two middle elements

3. **Mode**: The most frequently occurring integer(s)
   - Returns a single value if one mode exists
   - Returns multiple values if there are multiple modes
   - Handles cases where all values occur with equal frequency

## Requirements

### C Implementation
- **Compiler**: GCC or any C99-compatible compiler
- **Standard**: C99 or later

### OCaml Implementation
- **Compiler**: OCaml compiler (`ocamlopt`)
- **Installation**: 
  ```bash
  # macOS
  brew install ocaml
  
  # Linux (Ubuntu/Debian)
  sudo apt-get install ocaml
  ```

### Python Implementation
- **Version**: Python 3.6 or later
- **Dependencies**: None (uses only standard library)

## Usage

### Quick Start - Run All Implementations

The easiest way to run all three implementations:

```bash
cd MSCS632_Assignment7
chmod +x run_all.sh
./run_all.sh
```

This script will:
1. Compile the C and OCaml programs
2. Run each implementation with three different test datasets
3. Display results showing all calculated statistics
4. Demonstrate edge cases (even/odd sized lists, multiple modes)

### Run Individual Implementations

You can also run each language separately:

#### C (Procedural)
```bash
cd c
gcc -o statistics statistics.c -std=c99
./statistics                          # Uses default dataset
./statistics 1 2 3 4 5               # Uses custom dataset
cd ..
```

#### OCaml (Functional)
```bash
cd ocaml
ocamlopt -o statistics statistics.ml
./statistics                          # Uses default dataset
./statistics 1 2 3 4 5               # Uses custom dataset
cd ..
```

#### Python (Object-Oriented)
```bash
cd python
chmod +x statistics.py
./statistics.py                       # Uses default dataset
./statistics.py 1 2 3 4 5            # Uses custom dataset
cd ..
```

### Run Specific Language Only

```bash
./run_all.sh c       # Run only C implementation
./run_all.sh ocaml   # Run only OCaml implementation
./run_all.sh python  # Run only Python implementation
```

## Implementation Details

### C Implementation (Procedural Paradigm)

**File**: `c/statistics.c`

**Key Characteristics**:
- Single file with separate functions for each calculation
- Manual memory management (malloc/free)
- Uses arrays for data storage
- Implements bubble sort algorithm
- Direct manipulation of memory addresses
- Procedural approach with no objects or classes

**Functions**:
- `calculate_mean()`: Computes average using loop accumulation
- `calculate_median()`: Sorts data copy and finds middle value(s)
- `calculate_mode()`: Uses frequency array to find most common values
- `sort_array()`: Bubble sort implementation
- `print_statistics()`: Formatted output display

### OCaml Implementation (Functional Paradigm)

**File**: `ocaml/statistics.ml`

**Key Characteristics**:
- Immutable data structures (lists)
- Higher-order functions (map, fold, filter)
- No mutable state or variables
- Recursive processing
- Pattern matching for control flow
- Pure functional approach

**Functions**:
- `calculate_mean`: Uses `List.fold_left` for sum accumulation
- `calculate_median`: Uses `List.sort` and `List.nth` with pattern matching
- `calculate_mode`: Uses `List.fold_left` to build frequency map, `List.filter` to find modes
- `build_frequency_map`: Functional frequency counting with association lists
- All functions are pure (no side effects except I/O)

### Python Implementation (Object-Oriented Paradigm)

**File**: `python/statistics.py`

**Key Characteristics**:
- Encapsulation in `StatisticsCalculator` class
- Instance variables with data hiding
- Methods for each calculation
- Property accessors for data access
- Uses Python's built-in data structures (lists, Counter)
- OOP principles: encapsulation, data hiding, method organization

**Class Structure**:
- `__init__()`: Constructor with data initialization
- `get_data()`: Accessor method returning data copy
- `get_size()`: Accessor for dataset size
- `calculate_mean()`: Instance method for mean calculation
- `calculate_median()`: Instance method for median calculation
- `calculate_mode()`: Instance method for mode calculation
- `print_statistics()`: Display method with formatted output

## Test Cases

The `run_all.sh` script runs three comprehensive test cases for each implementation:

### Test 1: Default Dataset
```
Input: [5, 2, 8, 2, 9, 1, 5, 5, 7, 3]
Expected Results:
  Mean: 4.70
  Median: 5.00
  Mode: 5
```

### Test 2: Even-sized Dataset (Median Calculation)
```
Input: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
Expected Results:
  Mean: 5.50
  Median: 5.50
  Mode: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] (all equally frequent)
```

### Test 3: Multiple Modes
```
Input: [10, 10, 20, 20, 30, 30]
Expected Results:
  Mean: 20.00
  Median: 20.00
  Mode: [10, 20, 30]
```