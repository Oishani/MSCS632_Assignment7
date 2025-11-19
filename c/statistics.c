#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// Function prototypes
double calculate_mean(int *data, int size);
double calculate_median(int *data, int size);
void calculate_mode(int *data, int size, int **modes, int *mode_count);
void sort_array(int *data, int size);
void print_statistics(int *data, int size);

// Calculate mean (average)
double calculate_mean(int *data, int size) {
    if (size == 0) return 0.0;
    
    long long sum = 0;
    for (int i = 0; i < size; i++) {
        sum += data[i];
    }
    return (double)sum / size;
}

// Calculate median (middle value when sorted)
double calculate_median(int *data, int size) {
    if (size == 0) return 0.0;
    
    // Create a copy to avoid modifying original
    int *sorted = (int *)malloc(size * sizeof(int));
    memcpy(sorted, data, size * sizeof(int));
    
    sort_array(sorted, size);
    
    double median;
    if (size % 2 == 0) {
        median = (sorted[size/2 - 1] + sorted[size/2]) / 2.0;
    } else {
        median = sorted[size/2];
    }
    
    free(sorted);
    return median;
}

// Calculate mode (most frequently occurring value(s))
void calculate_mode(int *data, int size, int **modes, int *mode_count) {
    if (size == 0) {
        *modes = NULL;
        *mode_count = 0;
        return;
    }
    
    // Find min and max to determine range
    int min = data[0], max = data[0];
    for (int i = 1; i < size; i++) {
        if (data[i] < min) min = data[i];
        if (data[i] > max) max = data[i];
    }
    
    // Create frequency array
    int range = max - min + 1;
    int *freq = (int *)calloc(range, sizeof(int));
    
    // Count frequencies
    for (int i = 0; i < size; i++) {
        freq[data[i] - min]++;
    }
    
    // Find maximum frequency
    int max_freq = 0;
    for (int i = 0; i < range; i++) {
        if (freq[i] > max_freq) {
            max_freq = freq[i];
        }
    }
    
    // Count how many values have max frequency
    int count = 0;
    for (int i = 0; i < range; i++) {
        if (freq[i] == max_freq) {
            count++;
        }
    }
    
    // Allocate and fill modes array
    *modes = (int *)malloc(count * sizeof(int));
    *mode_count = count;
    
    int idx = 0;
    for (int i = 0; i < range; i++) {
        if (freq[i] == max_freq) {
            (*modes)[idx++] = i + min;
        }
    }
    
    free(freq);
}

// Simple bubble sort
void sort_array(int *data, int size) {
    for (int i = 0; i < size - 1; i++) {
        for (int j = 0; j < size - i - 1; j++) {
            if (data[j] > data[j + 1]) {
                int temp = data[j];
                data[j] = data[j + 1];
                data[j + 1] = temp;
            }
        }
    }
}

// Print all statistics
void print_statistics(int *data, int size) {
    printf("Statistics Calculator (C - Procedural)\n");
    printf("========================================\n\n");
    
    printf("Input data: [");
    for (int i = 0; i < size; i++) {
        printf("%d", data[i]);
        if (i < size - 1) printf(", ");
    }
    printf("]\n");
    printf("Data size: %d\n\n", size);
    
    // Calculate and display mean
    double mean = calculate_mean(data, size);
    printf("Mean: %.2f\n", mean);
    
    // Calculate and display median
    double median = calculate_median(data, size);
    printf("Median: %.2f\n", median);
    
    // Calculate and display mode
    int *modes;
    int mode_count;
    calculate_mode(data, size, &modes, &mode_count);
    
    printf("Mode: ");
    if (mode_count == 0) {
        printf("None\n");
    } else if (mode_count == 1) {
        printf("%d\n", modes[0]);
    } else {
        printf("[");
        for (int i = 0; i < mode_count; i++) {
            printf("%d", modes[i]);
            if (i < mode_count - 1) printf(", ");
        }
        printf("]\n");
    }
    
    free(modes);
}

int main(int argc, char *argv[]) {
    // Default dataset
    int default_data[] = {5, 2, 8, 2, 9, 1, 5, 5, 7, 3};
    int size = sizeof(default_data) / sizeof(default_data[0]);
    
    int *data = default_data;
    
    // If command line arguments provided, use them
    if (argc > 1) {
        size = argc - 1;
        data = (int *)malloc(size * sizeof(int));
        for (int i = 0; i < size; i++) {
            data[i] = atoi(argv[i + 1]);
        }
    }
    
    print_statistics(data, size);
    
    if (argc > 1) {
        free(data);
    }
    
    return 0;
}
