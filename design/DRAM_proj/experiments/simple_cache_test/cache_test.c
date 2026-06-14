#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define ARRAY_SIZE (1u << 18)
#define OUTER_ITERS 16
#define DEFAULT_STRIDE 16

static int data_array[ARRAY_SIZE];

static void init_array(void)
{
    for (size_t i = 0; i < ARRAY_SIZE; ++i) {
        data_array[i] = (int)(i & 0xFF);
    }
}

static int64_t run_sequential(void)
{
    int64_t sum = 0;

    for (int rep = 0; rep < OUTER_ITERS; ++rep) {
        for (size_t i = 0; i < ARRAY_SIZE; ++i) {
            data_array[i] += rep;
            sum += data_array[i];
        }
    }

    return sum;
}

static int64_t run_strided(size_t stride)
{
    int64_t sum = 0;

    for (int rep = 0; rep < OUTER_ITERS; ++rep) {
        for (size_t offset = 0; offset < stride; ++offset) {
            for (size_t i = offset; i < ARRAY_SIZE; i += stride) {
                data_array[i] += rep;
                sum += data_array[i];
            }
        }
    }

    return sum;
}

static size_t parse_stride(const char *arg)
{
    char *endptr = NULL;
    unsigned long value = strtoul(arg, &endptr, 10);

    if (endptr == arg || *endptr != '\0' || value == 0 || value > ARRAY_SIZE) {
        fprintf(stderr, "Invalid stride: %s\n", arg);
        exit(1);
    }

    return (size_t)value;
}

int main(int argc, char **argv)
{
    int64_t sum;
    size_t stride = DEFAULT_STRIDE;

    init_array();

    if (argc < 2 || strcmp(argv[1], "seq") == 0) {
        sum = run_sequential();
        printf("mode=seq array=%u outer_iters=%d sum=%lld\n",
               ARRAY_SIZE,
               OUTER_ITERS,
               (long long)sum);
        return 0;
    }

    if (strcmp(argv[1], "stride") == 0) {
        if (argc >= 3) {
            stride = parse_stride(argv[2]);
        }

        sum = run_strided(stride);
        printf("mode=stride stride=%zu array=%u outer_iters=%d sum=%lld\n",
               stride,
               ARRAY_SIZE,
               OUTER_ITERS,
               (long long)sum);
        return 0;
    }

    fprintf(stderr, "Usage: %s [seq | stride <step>]\n", argv[0]);
    return 1;
}
