#!/usr/bin/env python3

import sys
from typing import List, Union
from collections import Counter


class StatisticsCalculator:
    """
    A class for calculating basic statistics on a list of integers.
    Demonstrates object-oriented programming principles.
    """
    
    def __init__(self, data: List[int]):
        """
        Initialize the calculator with a list of integers.
        
        Args:
            data: A list of integers to perform calculations on
        """
        self._data = data.copy()  # Store a copy to prevent external modifications
        self._size = len(data)
    
    def get_data(self) -> List[int]:
        """Return a copy of the data."""
        return self._data.copy()
    
    def get_size(self) -> int:
        """Return the size of the dataset."""
        return self._size
    
    def calculate_mean(self) -> float:
        """
        Calculate the mean (average) of the data.
        
        Returns:
            The mean as a float, or 0.0 if the list is empty
        """
        if self._size == 0:
            return 0.0
        return sum(self._data) / self._size
    
    def calculate_median(self) -> float:
        """
        Calculate the median (middle value) of the data.
        
        Returns:
            The median as a float, or 0.0 if the list is empty
        """
        if self._size == 0:
            return 0.0
        
        sorted_data = sorted(self._data)
        
        if self._size % 2 == 0:
            # Even number of elements: average of two middle values
            mid1 = sorted_data[self._size // 2 - 1]
            mid2 = sorted_data[self._size // 2]
            return (mid1 + mid2) / 2.0
        else:
            # Odd number of elements: middle value
            return float(sorted_data[self._size // 2])
    
    def calculate_mode(self) -> Union[int, List[int]]:
        """
        Calculate the mode (most frequently occurring value(s)) of the data.
        
        Returns:
            A single integer if there's one mode, a list if multiple modes,
            or None if the list is empty
        """
        if self._size == 0:
            return None
        
        # Count frequencies using Counter
        frequency_map = Counter(self._data)
        
        # Find maximum frequency
        max_frequency = max(frequency_map.values())
        
        # Find all values with maximum frequency
        modes = sorted([value for value, count in frequency_map.items() 
                       if count == max_frequency])
        
        # Return single value or list based on number of modes
        if len(modes) == 1:
            return modes[0]
        else:
            return modes
    
    def print_statistics(self):
        """Print all statistics in a formatted manner."""
        print("Statistics Calculator (Python - Object-Oriented)")
        print("================================================")
        print()
        
        print(f"Input data: {self._data}")
        print(f"Data size: {self._size}")
        print()
        
        mean = self.calculate_mean()
        print(f"Mean: {mean:.2f}")
        
        median = self.calculate_median()
        print(f"Median: {median:.2f}")
        
        mode = self.calculate_mode()
        if mode is None:
            print("Mode: None")
        elif isinstance(mode, list):
            print(f"Mode: {mode}")
        else:
            print(f"Mode: {mode}")


def main():
    """Main function to run the statistics calculator."""
    # Default dataset
    default_data = [5, 2, 8, 2, 9, 1, 5, 5, 7, 3]
    
    # Parse command line arguments or use default
    if len(sys.argv) > 1:
        data = [int(arg) for arg in sys.argv[1:]]
    else:
        data = default_data
    
    # Create calculator instance and display statistics
    calculator = StatisticsCalculator(data)
    calculator.print_statistics()


if __name__ == "__main__":
    main()
