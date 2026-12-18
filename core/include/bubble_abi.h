#ifndef BUBBLE_ABI_H
#define BUBBLE_ABI_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef enum {
    BUBBLE_OK = 0,
    BUBBLE_ERR_POLICY = -1,
    BUBBLE_ERR_MEMORY = -2,
    BUBBLE_ERR_CONTAINED = -3
} bubble_status_t;

int core_init(void);
int memory_guard_init(void);
int syscall_gate(uint64_t syscall_id, uint64_t *args);
int policy_check(uint64_t rule_id, uint64_t context);
int event_emit(uint64_t event_code, uint64_t payload);
void contain_fault(uint64_t reason_code);

#ifdef __cplusplus
}
#endif

#endif /* BUBBLE_ABI_H */
