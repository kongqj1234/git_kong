/* THIS FILE IS AUTO GENERATED.  PLEASE DO NOT EDIT.
 *
 * This header file provides macros for the offsets of various structure
 * members.  These offset macros are primarily intended to be used in
 * assembly code.
 */

#ifndef __GEN_OFFSETS_H__
#define __GEN_OFFSETS_H__

#define ___kernel_t_current_OFFSET 0x8
#define ___kernel_t_threads_OFFSET 0x11c
#define ___kernel_t_nested_OFFSET 0x0
#define ___kernel_t_irq_stack_OFFSET 0x4
#define ___kernel_t_ready_q_OFFSET 0x14
#define ___kernel_t_arch_OFFSET 0x120
#define ___ready_q_t_cache_OFFSET 0x0
#define ___thread_base_t_user_options_OFFSET 0x8
#define ___thread_base_t_thread_state_OFFSET 0x9
#define ___thread_base_t_prio_OFFSET 0xa
#define ___thread_base_t_sched_locked_OFFSET 0xb
#define ___thread_base_t_preempt_OFFSET 0xa
#define ___thread_base_t_swap_data_OFFSET 0xc
#define ___thread_t_base_OFFSET 0x0
#define ___thread_t_caller_saved_OFFSET 0x28
#define ___thread_t_callee_saved_OFFSET 0x44
#define ___thread_t_arch_OFFSET 0xa4
#define ___thread_stack_info_t_start_OFFSET 0x0
#define ___thread_stack_info_t_size_OFFSET 0x4
#define ___thread_t_stack_info_OFFSET 0x88
#define ___thread_t_next_thread_OFFSET 0x80
#define K_THREAD_SIZEOF 0xb0
#define ___thread_arch_t_basepri_OFFSET 0x0
#define ___thread_arch_t_swap_return_value_OFFSET 0x4
#define ___caller_saved_t_r0_OFFSET 0x0
#define ___caller_saved_t_r1_OFFSET 0x4
#define ___caller_saved_t_r2_OFFSET 0x8
#define ___caller_saved_t_r3_OFFSET 0xc
#define ___caller_saved_t_r12_OFFSET 0x10
#define ___caller_saved_t_r13_OFFSET 0x14
#define ___caller_saved_t_lr_OFFSET 0x18
#define ___caller_saved_t_SIZEOF 0x1c
#define ___callee_saved_t_r4_OFFSET 0x0
#define ___callee_saved_t_r5_OFFSET 0x4
#define ___callee_saved_t_r6_OFFSET 0x8
#define ___callee_saved_t_r7_OFFSET 0xc
#define ___callee_saved_t_r8_OFFSET 0x10
#define ___callee_saved_t_r9_OFFSET 0x14
#define ___callee_saved_t_r10_OFFSET 0x18
#define ___callee_saved_t_r11_OFFSET 0x1c
#define ___callee_saved_t_sp_OFFSET 0x20
#define ___callee_saved_t_pc_OFFSET 0x24
#define ___callee_saved_t_psr_OFFSET 0x28
#define ___callee_saved_t_is_irq_OFFSET 0x2c
#define ___callee_saved_t_SIZEOF 0x30
#define _K_THREAD_NO_FLOAT_SIZEOF 0xb0

#endif /* __GEN_OFFSETS_H__ */
