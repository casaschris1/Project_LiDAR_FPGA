#include <stdio.h>
#include <stdint.h>
#include "platform.h"
#include "xtime_l.h"

#define ITERATIONS 100000
#define WINDOW_SIZE 4

#define CAUTION_THRESHOLD  200
#define WARNING_THRESHOLD  100
#define CRITICAL_THRESHOLD 50

volatile uint8_t frames[4][9] = {
    {0x59, 0x59, 250, 0, 100, 0, 0, 0, 0x10},
    {0x59, 0x59, 150, 0, 100, 0, 0, 0, 0xAC},
    {0x59, 0x59,  75, 0, 100, 0, 0, 0, 0x61},
    {0x59, 0x59,  25, 0, 100, 0, 0, 0, 0x2F}
};

volatile uint32_t result = 0;

int main()
{
    init_platform();

    XTime start, end;

    uint16_t samples[WINDOW_SIZE] = {0};
    uint32_t sum = 0;
    uint32_t index = 0;

    uint16_t distance;
    uint16_t strength;
    uint16_t filtered;
    uint8_t checksum;
    uint8_t level;
    uint32_t valid_frames = 0;

    unsigned int i, j, frame;
    double total_us;
    double average_ns;

    printf("\r\n");
    printf("====================================\r\n");
    printf("ECE 520 - ARM Software Benchmark\r\n");
    printf("====================================\r\n");
    printf("Iterations: %d\r\n", ITERATIONS);

    XTime_GetTime(&start);

    for (i = 0; i < ITERATIONS; i++)
    {
        frame = (i / 4) % 4;

        // Verify frame header
        if (frames[frame][0] != 0x59 ||
            frames[frame][1] != 0x59)
            continue;

        // Checksum verification
        checksum = 0;

        for (j = 0; j < 8; j++)
        {
            checksum += frames[frame][j];
        }

        if (checksum != frames[frame][8])
            continue;

        valid_frames++;

        // Decode distance and signal strength
        distance = frames[frame][2] |
                  (frames[frame][3] << 8);

        strength = frames[frame][4] |
                  (frames[frame][5] << 8);

        // Four-sample moving average
        sum -= samples[index];
        samples[index] = distance;
        sum += distance;

        index = (index + 1) % WINDOW_SIZE;

        filtered = sum / WINDOW_SIZE;

        // Obstacle classification
        if (filtered < CRITICAL_THRESHOLD)
            level = 3;
        else if (filtered < WARNING_THRESHOLD)
            level = 2;
        else if (filtered <= CAUTION_THRESHOLD)
            level = 1;
        else
            level = 0;

        // Prevent compiler from removing calculations
        result = distance + strength + filtered + level;
    }

    XTime_GetTime(&end);

    total_us = ((double)(end - start) * 1000000.0)
               / COUNTS_PER_SECOND;

    average_ns = (total_us * 1000.0) / ITERATIONS;

    printf("Valid frames: %u\r\n",
           (unsigned int)valid_frames);

    printf("Timer ticks: %llu\r\n",
           (unsigned long long)(end - start));

    printf("Total execution time: %.3f us\r\n",
           total_us);

    printf("Average processing time: %.3f ns\r\n",
           average_ns);

    printf("Benchmark complete.\r\n");

    cleanup_platform();

    return 0;
}
