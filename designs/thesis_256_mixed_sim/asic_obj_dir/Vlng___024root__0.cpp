// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vlng.h for the primary calling header

#include "Vlng__pch.h"

void Vlng___024root___eval_triggers_vec__ico(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_triggers_vec__ico\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VicoTriggered[0U] = ((0xfffffffffffffffeULL 
                                      & vlSelfRef.__VicoTriggered[0U]) 
                                     | (IData)((IData)(vlSelfRef.__VicoFirstIteration)));
}

bool Vlng___024root___trigger_anySet__ico(const VlUnpacked<QData/*63:0*/, 1> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___trigger_anySet__ico\n"); );
    // Locals
    IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        if (in[n]) {
            return (1U);
        }
        n = ((IData)(1U) + n);
    } while ((1U > n));
    return (0U);
}

void Vlng___024root___ico_sequent__TOP__0(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___ico_sequent__TOP__0\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
        = (((((((((IData)(vlSelfRef.p_adc_b11_3) << 3U) 
                 | ((IData)(vlSelfRef.p_adc_b10_3) 
                    << 2U)) | (((IData)(vlSelfRef.p_adc_b9_3) 
                                << 1U) | (IData)(vlSelfRef.p_adc_b8_3))) 
               << 0x0000000cU) | (((((IData)(vlSelfRef.p_adc_b7_3) 
                                     << 3U) | ((IData)(vlSelfRef.p_adc_b6_3) 
                                               << 2U)) 
                                   | (((IData)(vlSelfRef.p_adc_b5_3) 
                                       << 1U) | (IData)(vlSelfRef.p_adc_b4_3))) 
                                  << 8U)) | ((((((IData)(vlSelfRef.p_adc_b11_2) 
                                                 << 3U) 
                                                | ((IData)(vlSelfRef.p_adc_b10_2) 
                                                   << 2U)) 
                                               | (((IData)(vlSelfRef.p_adc_b9_2) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.p_adc_b8_2))) 
                                              << 4U) 
                                             | ((((IData)(vlSelfRef.p_adc_b7_2) 
                                                  << 3U) 
                                                 | ((IData)(vlSelfRef.p_adc_b6_2) 
                                                    << 2U)) 
                                                | (((IData)(vlSelfRef.p_adc_b5_2) 
                                                    << 1U) 
                                                   | (IData)(vlSelfRef.p_adc_b4_2))))) 
            << 0x00000010U) | (((((((IData)(vlSelfRef.p_adc_b11_1) 
                                    << 3U) | ((IData)(vlSelfRef.p_adc_b10_1) 
                                              << 2U)) 
                                  | (((IData)(vlSelfRef.p_adc_b9_1) 
                                      << 1U) | (IData)(vlSelfRef.p_adc_b8_1))) 
                                 << 0x0000000cU) | 
                                (((((IData)(vlSelfRef.p_adc_b7_1) 
                                    << 3U) | ((IData)(vlSelfRef.p_adc_b6_1) 
                                              << 2U)) 
                                  | (((IData)(vlSelfRef.p_adc_b5_1) 
                                      << 1U) | (IData)(vlSelfRef.p_adc_b4_1))) 
                                 << 8U)) | ((((((IData)(vlSelfRef.p_adc_b11_0) 
                                                << 3U) 
                                               | ((IData)(vlSelfRef.p_adc_b10_0) 
                                                  << 2U)) 
                                              | (((IData)(vlSelfRef.p_adc_b9_0) 
                                                  << 1U) 
                                                 | (IData)(vlSelfRef.p_adc_b8_0))) 
                                             << 4U) 
                                            | ((((IData)(vlSelfRef.p_adc_b7_0) 
                                                 << 3U) 
                                                | ((IData)(vlSelfRef.p_adc_b6_0) 
                                                   << 2U)) 
                                               | (((IData)(vlSelfRef.p_adc_b5_0) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.p_adc_b4_0))))));
    vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U] 
        = (((((((((IData)(vlSelfRef.p_adc_b11_7) << 3U) 
                 | ((IData)(vlSelfRef.p_adc_b10_7) 
                    << 2U)) | (((IData)(vlSelfRef.p_adc_b9_7) 
                                << 1U) | (IData)(vlSelfRef.p_adc_b8_7))) 
               << 0x0000000cU) | (((((IData)(vlSelfRef.p_adc_b7_7) 
                                     << 3U) | ((IData)(vlSelfRef.p_adc_b6_7) 
                                               << 2U)) 
                                   | (((IData)(vlSelfRef.p_adc_b5_7) 
                                       << 1U) | (IData)(vlSelfRef.p_adc_b4_7))) 
                                  << 8U)) | ((((((IData)(vlSelfRef.p_adc_b11_6) 
                                                 << 3U) 
                                                | ((IData)(vlSelfRef.p_adc_b10_6) 
                                                   << 2U)) 
                                               | (((IData)(vlSelfRef.p_adc_b9_6) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.p_adc_b8_6))) 
                                              << 4U) 
                                             | ((((IData)(vlSelfRef.p_adc_b7_6) 
                                                  << 3U) 
                                                 | ((IData)(vlSelfRef.p_adc_b6_6) 
                                                    << 2U)) 
                                                | (((IData)(vlSelfRef.p_adc_b5_6) 
                                                    << 1U) 
                                                   | (IData)(vlSelfRef.p_adc_b4_6))))) 
            << 0x00000010U) | (((((((IData)(vlSelfRef.p_adc_b11_5) 
                                    << 3U) | ((IData)(vlSelfRef.p_adc_b10_5) 
                                              << 2U)) 
                                  | (((IData)(vlSelfRef.p_adc_b9_5) 
                                      << 1U) | (IData)(vlSelfRef.p_adc_b8_5))) 
                                 << 0x0000000cU) | 
                                (((((IData)(vlSelfRef.p_adc_b7_5) 
                                    << 3U) | ((IData)(vlSelfRef.p_adc_b6_5) 
                                              << 2U)) 
                                  | (((IData)(vlSelfRef.p_adc_b5_5) 
                                      << 1U) | (IData)(vlSelfRef.p_adc_b4_5))) 
                                 << 8U)) | ((((((IData)(vlSelfRef.p_adc_b11_4) 
                                                << 3U) 
                                               | ((IData)(vlSelfRef.p_adc_b10_4) 
                                                  << 2U)) 
                                              | (((IData)(vlSelfRef.p_adc_b9_4) 
                                                  << 1U) 
                                                 | (IData)(vlSelfRef.p_adc_b8_4))) 
                                             << 4U) 
                                            | ((((IData)(vlSelfRef.p_adc_b7_4) 
                                                 << 3U) 
                                                | ((IData)(vlSelfRef.p_adc_b6_4) 
                                                   << 2U)) 
                                               | (((IData)(vlSelfRef.p_adc_b5_4) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.p_adc_b4_4))))));
    vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[2U] 
        = (((((((((IData)(vlSelfRef.t_adc_b11_3) << 3U) 
                 | ((IData)(vlSelfRef.t_adc_b10_3) 
                    << 2U)) | (((IData)(vlSelfRef.t_adc_b9_3) 
                                << 1U) | (IData)(vlSelfRef.t_adc_b8_3))) 
               << 0x0000000cU) | (((((IData)(vlSelfRef.t_adc_b7_3) 
                                     << 3U) | ((IData)(vlSelfRef.t_adc_b6_3) 
                                               << 2U)) 
                                   | (((IData)(vlSelfRef.t_adc_b5_3) 
                                       << 1U) | (IData)(vlSelfRef.t_adc_b4_3))) 
                                  << 8U)) | ((((((IData)(vlSelfRef.t_adc_b11_2) 
                                                 << 3U) 
                                                | ((IData)(vlSelfRef.t_adc_b10_2) 
                                                   << 2U)) 
                                               | (((IData)(vlSelfRef.t_adc_b9_2) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.t_adc_b8_2))) 
                                              << 4U) 
                                             | ((((IData)(vlSelfRef.t_adc_b7_2) 
                                                  << 3U) 
                                                 | ((IData)(vlSelfRef.t_adc_b6_2) 
                                                    << 2U)) 
                                                | (((IData)(vlSelfRef.t_adc_b5_2) 
                                                    << 1U) 
                                                   | (IData)(vlSelfRef.t_adc_b4_2))))) 
            << 0x00000010U) | (((((((IData)(vlSelfRef.t_adc_b11_1) 
                                    << 3U) | ((IData)(vlSelfRef.t_adc_b10_1) 
                                              << 2U)) 
                                  | (((IData)(vlSelfRef.t_adc_b9_1) 
                                      << 1U) | (IData)(vlSelfRef.t_adc_b8_1))) 
                                 << 0x0000000cU) | 
                                (((((IData)(vlSelfRef.t_adc_b7_1) 
                                    << 3U) | ((IData)(vlSelfRef.t_adc_b6_1) 
                                              << 2U)) 
                                  | (((IData)(vlSelfRef.t_adc_b5_1) 
                                      << 1U) | (IData)(vlSelfRef.t_adc_b4_1))) 
                                 << 8U)) | ((((((IData)(vlSelfRef.t_adc_b11_0) 
                                                << 3U) 
                                               | ((IData)(vlSelfRef.t_adc_b10_0) 
                                                  << 2U)) 
                                              | (((IData)(vlSelfRef.t_adc_b9_0) 
                                                  << 1U) 
                                                 | (IData)(vlSelfRef.t_adc_b8_0))) 
                                             << 4U) 
                                            | ((((IData)(vlSelfRef.t_adc_b7_0) 
                                                 << 3U) 
                                                | ((IData)(vlSelfRef.t_adc_b6_0) 
                                                   << 2U)) 
                                               | (((IData)(vlSelfRef.t_adc_b5_0) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.t_adc_b4_0))))));
    vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[3U] 
        = (((((((((IData)(vlSelfRef.t_adc_b11_7) << 3U) 
                 | ((IData)(vlSelfRef.t_adc_b10_7) 
                    << 2U)) | (((IData)(vlSelfRef.t_adc_b9_7) 
                                << 1U) | (IData)(vlSelfRef.t_adc_b8_7))) 
               << 0x0000000cU) | (((((IData)(vlSelfRef.t_adc_b7_7) 
                                     << 3U) | ((IData)(vlSelfRef.t_adc_b6_7) 
                                               << 2U)) 
                                   | (((IData)(vlSelfRef.t_adc_b5_7) 
                                       << 1U) | (IData)(vlSelfRef.t_adc_b4_7))) 
                                  << 8U)) | ((((((IData)(vlSelfRef.t_adc_b11_6) 
                                                 << 3U) 
                                                | ((IData)(vlSelfRef.t_adc_b10_6) 
                                                   << 2U)) 
                                               | (((IData)(vlSelfRef.t_adc_b9_6) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.t_adc_b8_6))) 
                                              << 4U) 
                                             | ((((IData)(vlSelfRef.t_adc_b7_6) 
                                                  << 3U) 
                                                 | ((IData)(vlSelfRef.t_adc_b6_6) 
                                                    << 2U)) 
                                                | (((IData)(vlSelfRef.t_adc_b5_6) 
                                                    << 1U) 
                                                   | (IData)(vlSelfRef.t_adc_b4_6))))) 
            << 0x00000010U) | (((((((IData)(vlSelfRef.t_adc_b11_5) 
                                    << 3U) | ((IData)(vlSelfRef.t_adc_b10_5) 
                                              << 2U)) 
                                  | (((IData)(vlSelfRef.t_adc_b9_5) 
                                      << 1U) | (IData)(vlSelfRef.t_adc_b8_5))) 
                                 << 0x0000000cU) | 
                                (((((IData)(vlSelfRef.t_adc_b7_5) 
                                    << 3U) | ((IData)(vlSelfRef.t_adc_b6_5) 
                                              << 2U)) 
                                  | (((IData)(vlSelfRef.t_adc_b5_5) 
                                      << 1U) | (IData)(vlSelfRef.t_adc_b4_5))) 
                                 << 8U)) | ((((((IData)(vlSelfRef.t_adc_b11_4) 
                                                << 3U) 
                                               | ((IData)(vlSelfRef.t_adc_b10_4) 
                                                  << 2U)) 
                                              | (((IData)(vlSelfRef.t_adc_b9_4) 
                                                  << 1U) 
                                                 | (IData)(vlSelfRef.t_adc_b8_4))) 
                                             << 4U) 
                                            | ((((IData)(vlSelfRef.t_adc_b7_4) 
                                                 << 3U) 
                                                | ((IData)(vlSelfRef.t_adc_b6_4) 
                                                   << 2U)) 
                                               | (((IData)(vlSelfRef.t_adc_b5_4) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.t_adc_b4_4))))));
}

void Vlng___024root___eval_ico(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_ico\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1ULL & vlSelfRef.__VicoTriggered[0U])) {
        Vlng___024root___ico_sequent__TOP__0(vlSelf);
    }
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vlng___024root___dump_triggers__ico(const VlUnpacked<QData/*63:0*/, 1> &triggers, const std::string &tag);
#endif  // VL_DEBUG

bool Vlng___024root___eval_phase__ico(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_phase__ico\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ __VicoExecute;
    // Body
    Vlng___024root___eval_triggers_vec__ico(vlSelf);
#ifdef VL_DEBUG
    if (VL_UNLIKELY(vlSymsp->_vm_contextp__->debug())) {
        Vlng___024root___dump_triggers__ico(vlSelfRef.__VicoTriggered, "ico"s);
    }
#endif
    __VicoExecute = Vlng___024root___trigger_anySet__ico(vlSelfRef.__VicoTriggered);
    if (__VicoExecute) {
        Vlng___024root___eval_ico(vlSelf);
    }
    return (__VicoExecute);
}

void Vlng___024root___eval_triggers_vec__act(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_triggers_vec__act\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ __Vtrigprevexpr_h2883acc9__0;
    __Vtrigprevexpr_h2883acc9__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h81c881a6__0;
    __Vtrigprevexpr_h81c881a6__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h4e342850__0;
    __Vtrigprevexpr_h4e342850__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h8b885a3b__0;
    __Vtrigprevexpr_h8b885a3b__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h8a12b5f1__0;
    __Vtrigprevexpr_h8a12b5f1__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h3485a39a__0;
    __Vtrigprevexpr_h3485a39a__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_hc7ec8834__0;
    __Vtrigprevexpr_hc7ec8834__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_hf5e4bc73__0;
    __Vtrigprevexpr_hf5e4bc73__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h4eae4c9f__0;
    __Vtrigprevexpr_h4eae4c9f__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h7d667aab__0;
    __Vtrigprevexpr_h7d667aab__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_hc054d67b__0;
    __Vtrigprevexpr_hc054d67b__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h725fc1a7__0;
    __Vtrigprevexpr_h725fc1a7__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h4a230ccb__0;
    __Vtrigprevexpr_h4a230ccb__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h645ec923__0;
    __Vtrigprevexpr_h645ec923__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h986a4823__0;
    __Vtrigprevexpr_h986a4823__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h906531eb__0;
    __Vtrigprevexpr_h906531eb__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h9043a609__0;
    __Vtrigprevexpr_h9043a609__0 = 0;
    // Body
    __Vtrigprevexpr_h2883acc9__0 = (0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w));
    __Vtrigprevexpr_h81c881a6__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h4e342850__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h8b885a3b__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h8a12b5f1__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h3485a39a__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_hc7ec8834__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_hf5e4bc73__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h4eae4c9f__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h7d667aab__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_hc054d67b__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h725fc1a7__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h4a230ccb__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h645ec923__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h986a4823__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h906531eb__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h9043a609__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__VactTriggered[0U] = (((QData)((IData)(
                                                      (((((((IData)(__Vtrigprevexpr_h9043a609__0) 
                                                            & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h9043a609__1))) 
                                                           << 6U) 
                                                          | ((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en) 
                                                               != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                              << 5U) 
                                                             | (((IData)(__Vtrigprevexpr_h906531eb__0) 
                                                                 & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h906531eb__1))) 
                                                                << 4U))) 
                                                         | (((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en) 
                                                               != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                              << 3U) 
                                                             | (((IData)(__Vtrigprevexpr_h986a4823__0) 
                                                                 & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h986a4823__1))) 
                                                                << 2U)) 
                                                            | ((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                 != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                << 1U) 
                                                               | ((IData)(__Vtrigprevexpr_h645ec923__0) 
                                                                  & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h645ec923__1)))))) 
                                                        << 0x00000010U) 
                                                       | ((((((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                               << 3U) 
                                                              | (((IData)(__Vtrigprevexpr_h4a230ccb__0) 
                                                                  & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h4a230ccb__1))) 
                                                                 << 2U)) 
                                                             | ((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                  != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                 << 1U) 
                                                                | ((IData)(__Vtrigprevexpr_h725fc1a7__0) 
                                                                   & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h725fc1a7__1))))) 
                                                            << 0x0000000cU) 
                                                           | ((((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                  != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                 << 3U) 
                                                                | (((IData)(__Vtrigprevexpr_hc054d67b__0) 
                                                                    & (~ (IData)(vlSelfRef.__Vtrigprevexpr_hc054d67b__1))) 
                                                                   << 2U)) 
                                                               | ((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                    != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                   << 1U) 
                                                                  | ((IData)(__Vtrigprevexpr_h7d667aab__0) 
                                                                     & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h7d667aab__1))))) 
                                                              << 8U)) 
                                                          | (((((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                  != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                 << 3U) 
                                                                | (((IData)(__Vtrigprevexpr_h4eae4c9f__0) 
                                                                    & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h4eae4c9f__1))) 
                                                                   << 2U)) 
                                                               | ((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                    != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                   << 1U) 
                                                                  | ((IData)(__Vtrigprevexpr_hf5e4bc73__0) 
                                                                     & (~ (IData)(vlSelfRef.__Vtrigprevexpr_hf5e4bc73__1))))) 
                                                              << 4U) 
                                                             | (((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                   != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                  << 3U) 
                                                                 | (((IData)(__Vtrigprevexpr_hc7ec8834__0) 
                                                                     & (~ (IData)(vlSelfRef.__Vtrigprevexpr_hc7ec8834__1))) 
                                                                    << 2U)) 
                                                                | ((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                     != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                    << 1U) 
                                                                   | ((IData)(__Vtrigprevexpr_h3485a39a__0) 
                                                                      & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h3485a39a__1)))))))))) 
                                      << 0x00000020U) 
                                     | (QData)((IData)(
                                                       ((((((((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                               << 3U) 
                                                              | (((IData)(__Vtrigprevexpr_h8a12b5f1__0) 
                                                                  & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h8a12b5f1__1))) 
                                                                 << 2U)) 
                                                             | ((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                  != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                 << 1U) 
                                                                | ((IData)(__Vtrigprevexpr_h8b885a3b__0) 
                                                                   & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h8b885a3b__1))))) 
                                                            << 0x0000000cU) 
                                                           | ((((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                  != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                 << 3U) 
                                                                | (((IData)(__Vtrigprevexpr_h4e342850__0) 
                                                                    & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h4e342850__1))) 
                                                                   << 2U)) 
                                                               | ((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                    != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                   << 1U) 
                                                                  | ((IData)(__Vtrigprevexpr_h81c881a6__0) 
                                                                     & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h81c881a6__1))))) 
                                                              << 8U)) 
                                                          | (((((((IData)(vlSelfRef.clk_pwm) 
                                                                  != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__clk_pwm__0)) 
                                                                 << 3U) 
                                                                | (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                    != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                                   << 2U)) 
                                                               | ((((IData)(vlSelfRef.clk_pwm) 
                                                                    & (~ (IData)(vlSelfRef.__Vtrigprevexpr___TOP__clk_pwm__0))) 
                                                                   << 1U) 
                                                                  | ((1U 
                                                                      & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                         >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[15U])) 
                                                                     != (IData)(vlSelfRef.__Vtrigprevexpr_h0f55ad4d__0)))) 
                                                              << 4U) 
                                                             | (((((1U 
                                                                    & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                       >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[14U])) 
                                                                   != (IData)(vlSelfRef.__Vtrigprevexpr_h0f55ae0c__0)) 
                                                                  << 3U) 
                                                                 | (((1U 
                                                                      & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                         >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[13U])) 
                                                                     != (IData)(vlSelfRef.__Vtrigprevexpr_h0f5382ed__0)) 
                                                                    << 2U)) 
                                                                | ((((1U 
                                                                      & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                         >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[12U])) 
                                                                     != (IData)(vlSelfRef.__Vtrigprevexpr_h0f5381bd__0)) 
                                                                    << 1U) 
                                                                   | ((1U 
                                                                       & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                          >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[11U])) 
                                                                      != (IData)(vlSelfRef.__Vtrigprevexpr_h0f53827e__0)))))) 
                                                         << 0x00000010U) 
                                                        | ((((((((1U 
                                                                  & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                     >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[10U])) 
                                                                 != (IData)(vlSelfRef.__Vtrigprevexpr_h0f53833b__0)) 
                                                                << 3U) 
                                                               | (((1U 
                                                                    & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                       >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[9U])) 
                                                                   != (IData)(vlSelfRef.__Vtrigprevexpr_h0f5383e2__0)) 
                                                                  << 2U)) 
                                                              | ((((1U 
                                                                    & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                       >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[8U])) 
                                                                   != (IData)(vlSelfRef.__Vtrigprevexpr_h0f5383ac__0)) 
                                                                  << 1U) 
                                                                 | ((IData)(__Vtrigprevexpr_h2883acc9__0) 
                                                                    != (IData)(vlSelfRef.__Vtrigprevexpr_h2883acc9__1)))) 
                                                             << 0x0000000cU) 
                                                            | ((((((1U 
                                                                    & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                       >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[7U])) 
                                                                   != (IData)(vlSelfRef.__Vtrigprevexpr_h0f53836b__0)) 
                                                                  << 3U) 
                                                                 | (((1U 
                                                                      & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                         >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[6U])) 
                                                                     != (IData)(vlSelfRef.__Vtrigprevexpr_h0f538f2e__0)) 
                                                                    << 2U)) 
                                                                | ((((1U 
                                                                      & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                         >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[5U])) 
                                                                     != (IData)(vlSelfRef.__Vtrigprevexpr_h0f55b0ff__0)) 
                                                                    << 1U) 
                                                                   | ((1U 
                                                                       & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                          >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[4U])) 
                                                                      != (IData)(vlSelfRef.__Vtrigprevexpr_h0f5387bb__0)))) 
                                                               << 8U)) 
                                                           | (((((((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active) 
                                                                   != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active__0)) 
                                                                  << 3U) 
                                                                 | (((1U 
                                                                      & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                         >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[3U])) 
                                                                     != (IData)(vlSelfRef.__Vtrigprevexpr_h0f53887c__0)) 
                                                                    << 2U)) 
                                                                | ((((1U 
                                                                      & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                         >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[2U])) 
                                                                     != (IData)(vlSelfRef.__Vtrigprevexpr_h0f53893d__0)) 
                                                                    << 1U) 
                                                                   | ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active) 
                                                                      != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active__0)))) 
                                                               << 4U) 
                                                              | (((((1U 
                                                                     & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                        >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[1U])) 
                                                                    != (IData)(vlSelfRef.__Vtrigprevexpr_h0f5381fc__0)) 
                                                                   << 3U) 
                                                                  | (((1U 
                                                                       & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                                                          >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[0U])) 
                                                                      != (IData)(vlSelfRef.__Vtrigprevexpr_h0f55b1b2__0)) 
                                                                     << 2U)) 
                                                                 | ((((IData)(vlSelfRef.rst) 
                                                                      & (~ (IData)(vlSelfRef.__Vtrigprevexpr___TOP__rst__0))) 
                                                                     << 1U) 
                                                                    | ((IData)(vlSelfRef.clk) 
                                                                       & (~ (IData)(vlSelfRef.__Vtrigprevexpr___TOP__clk__0)))))))))));
    vlSelfRef.__Vtrigprevexpr___TOP__clk__0 = vlSelfRef.clk;
    vlSelfRef.__Vtrigprevexpr___TOP__rst__0 = vlSelfRef.rst;
    vlSelfRef.__Vtrigprevexpr_h0f55b1b2__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[0U]));
    vlSelfRef.__Vtrigprevexpr_h0f5381fc__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[1U]));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active;
    vlSelfRef.__Vtrigprevexpr_h0f53893d__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[2U]));
    vlSelfRef.__Vtrigprevexpr_h0f53887c__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[3U]));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active;
    vlSelfRef.__Vtrigprevexpr_h0f5387bb__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[4U]));
    vlSelfRef.__Vtrigprevexpr_h0f55b0ff__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[5U]));
    vlSelfRef.__Vtrigprevexpr_h0f538f2e__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[6U]));
    vlSelfRef.__Vtrigprevexpr_h0f53836b__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[7U]));
    vlSelfRef.__Vtrigprevexpr_h2883acc9__1 = __Vtrigprevexpr_h2883acc9__0;
    vlSelfRef.__Vtrigprevexpr_h0f5383ac__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[8U]));
    vlSelfRef.__Vtrigprevexpr_h0f5383e2__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[9U]));
    vlSelfRef.__Vtrigprevexpr_h0f53833b__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[10U]));
    vlSelfRef.__Vtrigprevexpr_h0f53827e__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[11U]));
    vlSelfRef.__Vtrigprevexpr_h0f5381bd__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[12U]));
    vlSelfRef.__Vtrigprevexpr_h0f5382ed__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[13U]));
    vlSelfRef.__Vtrigprevexpr_h0f55ae0c__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[14U]));
    vlSelfRef.__Vtrigprevexpr_h0f55ad4d__0 = (1U & 
                                              ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                                               >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[15U]));
    vlSelfRef.__Vtrigprevexpr___TOP__clk_pwm__0 = vlSelfRef.clk_pwm;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h81c881a6__1 = __Vtrigprevexpr_h81c881a6__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h4e342850__1 = __Vtrigprevexpr_h4e342850__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h8b885a3b__1 = __Vtrigprevexpr_h8b885a3b__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h8a12b5f1__1 = __Vtrigprevexpr_h8a12b5f1__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h3485a39a__1 = __Vtrigprevexpr_h3485a39a__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_hc7ec8834__1 = __Vtrigprevexpr_hc7ec8834__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_hf5e4bc73__1 = __Vtrigprevexpr_hf5e4bc73__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h4eae4c9f__1 = __Vtrigprevexpr_h4eae4c9f__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h7d667aab__1 = __Vtrigprevexpr_h7d667aab__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_hc054d67b__1 = __Vtrigprevexpr_hc054d67b__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h725fc1a7__1 = __Vtrigprevexpr_h725fc1a7__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h4a230ccb__1 = __Vtrigprevexpr_h4a230ccb__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h645ec923__1 = __Vtrigprevexpr_h645ec923__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h986a4823__1 = __Vtrigprevexpr_h986a4823__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h906531eb__1 = __Vtrigprevexpr_h906531eb__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h9043a609__1 = __Vtrigprevexpr_h9043a609__0;
    if (VL_UNLIKELY(((1U & (~ (IData)(vlSelfRef.__VactDidInit)))))) {
        vlSelfRef.__VactDidInit = 1U;
        vlSelfRef.__VactTriggered[0U] = (4ULL | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (8ULL | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000000010ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000000020ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000000040ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000000080ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000000100ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000000200ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000000400ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000000800ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000001000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000002000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000004000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000008000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000010000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000020000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000040000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000080000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000100000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000400000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000800000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000002000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000008000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000020000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000080000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000200000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000800000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000002000000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000008000000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000020000000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000080000000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000200000000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000800000000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0002000000000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0008000000000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0020000000000000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
    }
}

bool Vlng___024root___trigger_anySet__act(const VlUnpacked<QData/*63:0*/, 1> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___trigger_anySet__act\n"); );
    // Locals
    IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        if (in[n]) {
            return (1U);
        }
        n = ((IData)(1U) + n);
    } while ((1U > n));
    return (0U);
}

void Vlng___024root___nba_sequent__TOP__0(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__0\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*3:0*/ __Vdly__asic_256_cosim_wrapper__DOT__div_cnt;
    __Vdly__asic_256_cosim_wrapper__DOT__div_cnt = 0;
    CData/*2:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__div_cnt = vlSelfRef.asic_256_cosim_wrapper__DOT__div_cnt;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__state;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__cycle_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__cycle_counter;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v0 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v1 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v2 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v3 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v4 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v5 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v6 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v7 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v8 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v9 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v10 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v11 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v12 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v13 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v14 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v15 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v16 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v17 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v18 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v19 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v20 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v21 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v22 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v23 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v24 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v25 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v26 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v27 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v28 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v29 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v30 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v31 = 0U;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v16 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v17 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v18 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v19 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v20 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v21 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v22 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v23 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v24 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v25 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v26 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v27 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v28 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v29 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v30 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v31 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v32 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v33 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v36 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v37 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v40 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v41 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v44 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v45 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v48 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v49 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v56 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v57 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v64 = 0U;
    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v65 = 0U;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__div_cnt = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps = 0U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v0 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v2 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v4 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v6 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v8 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v10 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v12 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v14 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v16 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v18 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v20 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v22 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v24 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v26 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v28 = 1U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v30 = 1U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0 = 1U;
    } else {
        __Vdly__asic_256_cosim_wrapper__DOT__div_cnt 
            = (0x0000000fU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__div_cnt)));
        if ((7U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__div_cnt))) {
            vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle 
                = (1U & (~ (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle)));
            if ((2U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w))) {
                if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w))) {
                    if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v16 
                            = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v16 = 1U;
                        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 1U;
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v17 
                            = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                              >> 8U));
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v17 = 1U;
                    } else if ((1U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v18 
                            = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v18 = 1U;
                        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 2U;
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v19 
                            = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                              >> 8U));
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v19 = 1U;
                    } else if ((2U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v20 
                            = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v20 = 1U;
                        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 3U;
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v21 
                            = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                              >> 8U));
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v21 = 1U;
                    } else if ((3U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v22 
                            = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v22 = 1U;
                        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 4U;
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v23 
                            = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                              >> 8U));
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v23 = 1U;
                    } else if ((4U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v24 
                            = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v24 = 1U;
                        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 5U;
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v25 
                            = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                              >> 8U));
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v25 = 1U;
                    } else if ((5U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v26 
                            = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v26 = 1U;
                        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 6U;
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v27 
                            = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                              >> 8U));
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v27 = 1U;
                    } else if ((6U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v28 
                            = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v28 = 1U;
                        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 7U;
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v29 
                            = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                              >> 8U));
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v29 = 1U;
                    } else {
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v30 
                            = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v30 = 1U;
                        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
                        vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v31 
                            = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                              >> 8U));
                        vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v31 = 1U;
                    }
                } else if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v32 
                        = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v32 = 1U;
                    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 1U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v33 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 8U));
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v33 = 1U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v34 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 0x00000010U));
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v35 
                        = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                           >> 0x00000018U);
                } else if ((1U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v36 
                        = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v36 = 1U;
                    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 2U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v37 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 8U));
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v37 = 1U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v38 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 0x00000010U));
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v39 
                        = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                           >> 0x00000018U);
                } else if ((2U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v40 
                        = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v40 = 1U;
                    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 3U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v41 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 8U));
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v41 = 1U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v42 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 0x00000010U));
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v43 
                        = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                           >> 0x00000018U);
                } else {
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v44 
                        = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v44 = 1U;
                    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v45 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 8U));
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v45 = 1U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v46 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 0x00000010U));
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v47 
                        = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                           >> 0x00000018U);
                }
            } else if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w))) {
                if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank))) {
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v48 
                        = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v48 = 1U;
                    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 1U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v49 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 8U));
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v49 = 1U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v50 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 0x00000010U));
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v51 
                        = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                           >> 0x00000018U);
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v52 
                        = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U]);
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v53 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U] 
                                          >> 8U));
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v54 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U] 
                                          >> 0x00000010U));
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v55 
                        = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U] 
                           >> 0x00000018U);
                } else {
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v56 
                        = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v56 = 1U;
                    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v57 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 8U));
                    vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v57 = 1U;
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v58 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                          >> 0x00000010U));
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v59 
                        = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                           >> 0x00000018U);
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v60 
                        = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U]);
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v61 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U] 
                                          >> 8U));
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v62 
                        = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U] 
                                          >> 0x00000010U));
                    vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v63 
                        = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U] 
                           >> 0x00000018U);
                }
            } else {
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v64 
                    = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U]);
                vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v64 = 1U;
                __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v65 
                    = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                      >> 8U));
                vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v65 = 1U;
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v66 
                    = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                                      >> 0x00000010U));
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v67 
                    = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[0U] 
                       >> 0x00000018U);
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v68 
                    = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U]);
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v69 
                    = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U] 
                                      >> 8U));
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v70 
                    = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U] 
                                      >> 0x00000010U));
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v71 
                    = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[1U] 
                       >> 0x00000018U);
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v72 
                    = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[2U]);
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v73 
                    = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[2U] 
                                      >> 8U));
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v74 
                    = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[2U] 
                                      >> 0x00000010U));
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v75 
                    = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[2U] 
                       >> 0x00000018U);
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v76 
                    = (0x000000ffU & vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[3U]);
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v77 
                    = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[3U] 
                                      >> 8U));
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v78 
                    = (0x000000ffU & (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[3U] 
                                      >> 0x00000010U));
                vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v79 
                    = (vlSelfRef.asic_256_cosim_wrapper__DOT__digital_data[3U] 
                       >> 0x00000018U);
            }
        }
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps 
            = (0x0000ffffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps)));
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v1 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v1 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (1U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v3 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v3 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (2U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v5 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v5 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (3U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v7 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v7 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (4U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v9 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v9 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (5U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v11 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v11 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (6U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v13 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v13 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (7U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v15 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v15 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (8U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v17 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v17 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (9U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v19 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v19 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (0x0aU == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v21 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v21 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (0x0bU == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v23 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v23 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (0x0cU == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v25 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v25 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (0x0dU == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v27 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v27 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (0x0eU == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v29 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v29 = 1U;
        }
        if (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr) 
             & (0x0fU == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel)))) {
            vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v31 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel;
            vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v31 = 1U;
        }
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__div_cnt 
        = __Vdly__asic_256_cosim_wrapper__DOT__div_cnt;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank;
}

void Vlng___024root___nba_sequent__TOP__1(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__1\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync;
    if (vlSelfRef.rst) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__active_sync = 0U;
    } else {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 1U)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 2U)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 3U)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 4U)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 5U)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 6U)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 7U)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 8U)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 9U)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 0x0000000aU)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 0x0000000bU)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 0x0000000cU)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 0x0000000dU)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 0x0000000eU)));
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 0x0000000fU)));
    }
}

void Vlng___024root___nba_sequent__TOP__2(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__2\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__3(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__3\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__4(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__4\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__5(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__5\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__6(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__6\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__7(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__7\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__8(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__8\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__9(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__9\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__10(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__10\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__11(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__11\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__12(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__12\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__13(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__13\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__14(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__14\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__15(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__15\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__16(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__16\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__17(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__17\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__18(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__18\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__19(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__19\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__20(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__20\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__21(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__21\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__22(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__22\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__23(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__23\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__24(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__24\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__25(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__25\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__26(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__26\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__27(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__27\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__28(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__28\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__29(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__29\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__30(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__30\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__31(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__31\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__32(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__32\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__33(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__33\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__34(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__34\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en;
    asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en = 0;
    // Body
    if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                  >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[0U])))) {
        asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en = 1U;
    }
}

void Vlng___024root___nba_sequent__TOP__35(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__35\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en;
    asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en = 0;
    // Body
    if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                  >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[1U])))) {
        asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en = 1U;
    }
}

void Vlng___024root___nba_sequent__TOP__36(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__36\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en;
    asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en = 0;
    // Body
    if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                  >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[2U])))) {
        asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active;
    }
}

void Vlng___024root___nba_sequent__TOP__37(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__37\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en;
    asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en = 0;
    // Body
    if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                  >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[3U])))) {
        asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active;
    }
}

void Vlng___024root___nba_sequent__TOP__38(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__38\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__latch_en;
    asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__latch_en = 0;
    // Body
    if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                  >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[4U])))) {
        asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active;
    }
}

void Vlng___024root___nba_sequent__TOP__39(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__39\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__5__KET____DOT__latch_en;
    asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__5__KET____DOT__latch_en = 0;
    // Body
    if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                  >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[5U])))) {
        asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__5__KET____DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active;
    }
}

void Vlng___024root___nba_sequent__TOP__40(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__40\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__6__KET____DOT__latch_en;
    asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__6__KET____DOT__latch_en = 0;
    // Body
    if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                  >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[6U])))) {
        asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__6__KET____DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active;
    }
}

void Vlng___024root___nba_sequent__TOP__41(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__41\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__7__KET____DOT__latch_en;
    asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__7__KET____DOT__latch_en = 0;
    // Body
    if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                  >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[7U])))) {
        asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__7__KET____DOT__latch_en 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active;
    }
}

void Vlng___024root___nba_sequent__TOP__42(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__42\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

void Vlng___024root___nba_sequent__TOP__43(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__43\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

void Vlng___024root___nba_sequent__TOP__44(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__44\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

void Vlng___024root___nba_sequent__TOP__45(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__45\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

void Vlng___024root___nba_sequent__TOP__46(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__46\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

void Vlng___024root___nba_sequent__TOP__47(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__47\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

void Vlng___024root___nba_sequent__TOP__48(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__48\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

void Vlng___024root___nba_sequent__TOP__49(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__49\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

extern const VlUnpacked<SData/*15:0*/, 32> Vlng__ConstPool__TABLE_h5f80cd2b_0;

void Vlng___024root___nba_sequent__TOP__50(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__50\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*4:0*/ __Vtableidx1;
    __Vtableidx1 = 0;
    // Body
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps;
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v0) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[0U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v1) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[0U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v1;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v2) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[1U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v3) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[1U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v3;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v4) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[2U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v5) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[2U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v5;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v6) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[3U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v7) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[3U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v7;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v8) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[4U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v9) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[4U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v9;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v10) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[5U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v11) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[5U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v11;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v12) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[6U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v13) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[6U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v13;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v14) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[7U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v15) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[7U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v15;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v16) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[8U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v17) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[8U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v17;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v18) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[9U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v19) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[9U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v19;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v20) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[10U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v21) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[10U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v21;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v22) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[11U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v23) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[11U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v23;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v24) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[12U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v25) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[12U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v25;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v26) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[13U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v27) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[13U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v27;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v28) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[14U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v29) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[14U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v29;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v30) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[15U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v31) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[15U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v31;
    }
    if (vlSelfRef.rst) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0U;
        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__cycle_counter = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__mode_wr = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__mode_in = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__mode_reg = 0U;
    } else {
        if (vlSelfRef.asic_256_cosim_wrapper__DOT__mode_wr) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__mode_in;
        }
        if ((0x00000080U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
            vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x1dU;
        } else if ((0x00000040U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
            vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x1dU;
        } else if ((0x00000020U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
            vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x1dU;
        } else if ((0x00000010U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
            if ((8U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                if ((4U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                    if ((2U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x1dU;
                    } else if ((1U & (~ (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state)))) {
                        vlSelfRef.asic_256_cosim_wrapper__DOT__mode_wr = 0U;
                        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x1dU;
                    }
                } else if ((2U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                    if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                        vlSelfRef.asic_256_cosim_wrapper__DOT__mode_wr = 1U;
                        vlSelfRef.asic_256_cosim_wrapper__DOT__mode_in = 3U;
                        vlSelfRef.asic_256_cosim_wrapper__DOT__mode_reg = 3U;
                        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x1cU;
                    } else if ((0x004eU <= (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cycle_counter))) {
                        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x1bU;
                    } else {
                        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__cycle_counter 
                            = (0x0000ffffU & ((IData)(1U) 
                                              + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cycle_counter)));
                    }
                } else if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_wr = 0U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x1aU;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__cycle_counter = 0U;
                } else {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_wr = 1U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_in = 2U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_reg = 2U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x19U;
                }
            } else if ((4U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                if ((2U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                    if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                        if ((0x004eU <= (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cycle_counter))) {
                            vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x18U;
                        } else {
                            vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__cycle_counter 
                                = (0x0000ffffU & ((IData)(1U) 
                                                  + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cycle_counter)));
                        }
                    } else {
                        vlSelfRef.asic_256_cosim_wrapper__DOT__mode_wr = 0U;
                        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x17U;
                        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__cycle_counter = 0U;
                    }
                } else if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_wr = 1U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_in = 1U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_reg = 1U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x16U;
                } else if ((0x004eU <= (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cycle_counter))) {
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x15U;
                } else {
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__cycle_counter 
                        = (0x0000ffffU & ((IData)(1U) 
                                          + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__cycle_counter)));
                }
            } else if ((2U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_wr = 0U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x14U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__cycle_counter = 0U;
                } else {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_wr = 1U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_in = 0U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__mode_reg = 0U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x13U;
                }
            } else if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 0U;
                vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x12U;
            } else {
                vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 0x0fU;
                vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x11U;
            }
        } else if ((8U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
            if ((4U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                if ((2U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                    if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                        vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                        vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 0x0eU;
                        vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x10U;
                    } else {
                        vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                        vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 0x0dU;
                        vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                        vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x0fU;
                    }
                } else if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 0x0cU;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x0eU;
                } else {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 0x0bU;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x0dU;
                }
            } else if ((2U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 0x0aU;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x0cU;
                } else {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 9U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x0bU;
                }
            } else if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 8U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 0x0aU;
            } else {
                vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 7U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 9U;
            }
        } else if ((4U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
            if ((2U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 6U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 8U;
                } else {
                    vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 5U;
                    vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                    vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 7U;
                }
            } else if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 4U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 6U;
            } else {
                vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 3U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 5U;
            }
        } else if ((2U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
            if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
                vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 2U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 4U;
            } else {
                vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 1U;
                vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
                vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 3U;
            }
        } else if ((1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__state))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__cfg_wr = 1U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__lane_sel = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__f_sel = 3U;
            vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 2U;
        } else {
            vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state = 1U;
        }
    }
    __Vtableidx1 = (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank) 
                     << 2U) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask 
        = Vlng__ConstPool__TABLE_h5f80cd2b_0[__Vtableidx1];
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active 
        = ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)) 
           | (1U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active 
        = ((2U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)) 
           | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active));
    vlSelfRef.asic_256_cosim_wrapper__DOT__state = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__state;
    vlSelfRef.asic_256_cosim_wrapper__DOT__cycle_counter 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__cycle_counter;
    vlSelfRef.mode0 = (1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__mode_reg));
    vlSelfRef.mode1 = (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__mode_reg) 
                             >> 1U));
}

void Vlng___024root___nba_sequent__TOP__51(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__51\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    if (vlSelfRef.rst) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
    } else {
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[4U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[5U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[6U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[7U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[8U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[9U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[10U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[11U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[12U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[13U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[14U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[15U];
        }
    }
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync;
}

void Vlng___024root___nba_comb__TOP__8(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__8\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm0 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__9(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__9\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm1 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__10(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__10\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm2 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__11(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__11\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm3 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__12(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__12\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm4 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__13(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__13\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm5 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__14(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__14\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm6 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__15(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__15\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm7 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__16(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__16\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm8 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__17(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__17\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm9 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__18(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__18\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm10 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__19(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__19\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm11 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__20(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__20\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm12 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__21(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__21\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm13 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__22(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__22\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm14 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__23(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__23\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm15 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_sequent__TOP__52(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__52\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[4U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[5U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[6U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[7U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[8U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[9U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[10U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[11U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[12U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[13U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[14U] = 0U;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[15U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v16) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v16;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v17) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v17;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v18) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v18;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v19) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v19;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v20) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[4U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v20;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v21) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[5U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v21;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v22) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[6U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v22;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v23) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[7U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v23;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v24) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[8U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v24;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v25) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[9U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v25;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v26) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[10U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v26;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v27) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[11U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v27;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v28) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[12U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v28;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v29) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[13U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v29;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v30) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[14U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v30;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v31) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[15U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v31;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v32) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v32;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v33) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v33;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v34;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v35;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v36) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[4U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v36;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v37) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[5U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v37;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[6U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v38;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[7U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v39;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v40) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[8U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v40;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v41) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[9U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v41;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[10U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v42;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[11U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v43;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v44) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[12U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v44;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v45) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[13U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v45;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[14U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v46;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[15U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v47;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v48) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v48;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v49) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v49;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v50;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v51;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[4U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v52;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[5U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v53;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[6U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v54;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[7U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v55;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v56) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[8U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v56;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v57) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[9U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v57;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[10U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v58;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[11U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v59;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[12U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v60;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[13U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v61;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[14U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v62;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[15U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v63;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v64) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v64;
    }
    if (vlSelfRef.__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v65) {
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v65;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v66;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v67;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[4U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v68;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[5U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v69;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[6U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v70;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[7U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v71;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[8U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v72;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[9U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v73;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[10U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v74;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[11U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v75;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[12U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v76;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[13U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v77;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[14U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v78;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[15U] 
            = vlSelfRef.__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v79;
    }
}

void Vlng___024root___eval_nba(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_nba\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*0:0*/ __Vinline__nba_sequent__TOP__34_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en;
    __Vinline__nba_sequent__TOP__34_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en = 0;
    CData/*0:0*/ __Vinline__nba_sequent__TOP__35_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en;
    __Vinline__nba_sequent__TOP__35_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en = 0;
    CData/*0:0*/ __Vinline__nba_sequent__TOP__36_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en;
    __Vinline__nba_sequent__TOP__36_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en = 0;
    CData/*0:0*/ __Vinline__nba_sequent__TOP__37_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en;
    __Vinline__nba_sequent__TOP__37_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en = 0;
    CData/*0:0*/ __Vinline__nba_sequent__TOP__38_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__latch_en;
    __Vinline__nba_sequent__TOP__38_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__latch_en = 0;
    CData/*0:0*/ __Vinline__nba_sequent__TOP__39_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__5__KET____DOT__latch_en;
    __Vinline__nba_sequent__TOP__39_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__5__KET____DOT__latch_en = 0;
    CData/*0:0*/ __Vinline__nba_sequent__TOP__40_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__6__KET____DOT__latch_en;
    __Vinline__nba_sequent__TOP__40_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__6__KET____DOT__latch_en = 0;
    CData/*0:0*/ __Vinline__nba_sequent__TOP__41_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__7__KET____DOT__latch_en;
    __Vinline__nba_sequent__TOP__41_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__7__KET____DOT__latch_en = 0;
    // Body
    if ((3ULL & vlSelfRef.__VnbaTriggered[0U])) {
        Vlng___024root___nba_sequent__TOP__0(vlSelf);
    }
    if ((0x0000000000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        Vlng___024root___nba_sequent__TOP__1(vlSelf);
    }
    if ((0x0000000001000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__2___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000000004000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__3___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000000010000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__4___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000000040000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__5___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000000100000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__6___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000000400000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__7___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000001000000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__8___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000004000000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__9___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000010000000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__10___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000040000000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__11___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000100000000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__12___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000400000000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__13___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0001000000000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__14___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0004000000000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__15___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0010000000000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__16___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0040000000000002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__17___Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000000000c00000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000000002800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000000008800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000000020800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000000080800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000000200800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000000800800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000002000800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000008000800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000020000800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000080000800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000200000800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000800000800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0002000000800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0008000000800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0020000000800000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((4ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                      >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[0U])))) {
            __Vinline__nba_sequent__TOP__34_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en = 1U;
        }
    }
    if ((8ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                      >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[1U])))) {
            __Vinline__nba_sequent__TOP__35_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en = 1U;
        }
    }
    if ((0x0000000000000030ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                      >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[2U])))) {
            __Vinline__nba_sequent__TOP__36_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active;
        }
    }
    if ((0x0000000000000050ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                      >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[3U])))) {
            __Vinline__nba_sequent__TOP__37_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active;
        }
    }
    if ((0x0000000000000180ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                      >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[4U])))) {
            __Vinline__nba_sequent__TOP__38_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active;
        }
    }
    if ((0x0000000000000280ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                      >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[5U])))) {
            __Vinline__nba_sequent__TOP__39_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__5__KET____DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active;
        }
    }
    if ((0x0000000000000480ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                      >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[6U])))) {
            __Vinline__nba_sequent__TOP__40_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__6__KET____DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active;
        }
    }
    if ((0x0000000000000880ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                      >> vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[7U])))) {
            __Vinline__nba_sequent__TOP__41_asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__7__KET____DOT__latch_en 
                = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active;
        }
    }
    if ((3ULL & vlSelfRef.__VnbaTriggered[0U])) {
        Vlng___024root___nba_sequent__TOP__50(vlSelf);
    }
    if ((0x0000000000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        Vlng___024root___nba_sequent__TOP__51(vlSelf);
    }
    if ((0x0000000001200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm0 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000000004200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm1 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000000010200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm2 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000000040200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm3 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000000100200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm4 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000000400200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm5 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000001000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm6 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000004000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm7 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000010000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm8 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000040000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm9 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000100000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm10 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                           & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000400000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm11 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                           & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0001000000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm12 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                           & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0004000000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm13 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                           & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0010000000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm14 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                           & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0040000000200002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm15 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                           & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((3ULL & vlSelfRef.__VnbaTriggered[0U])) {
        Vlng___024root___nba_sequent__TOP__52(vlSelf);
    }
}

void Vlng___024root___trigger_orInto__act_vec_vec(VlUnpacked<QData/*63:0*/, 1> &out, const VlUnpacked<QData/*63:0*/, 1> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___trigger_orInto__act_vec_vec\n"); );
    // Locals
    IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        out[n] = (out[n] | in[n]);
        n = ((IData)(1U) + n);
    } while ((0U >= n));
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vlng___024root___dump_triggers__act(const VlUnpacked<QData/*63:0*/, 1> &triggers, const std::string &tag);
#endif  // VL_DEBUG

bool Vlng___024root___eval_phase__act(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_phase__act\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    Vlng___024root___eval_triggers_vec__act(vlSelf);
#ifdef VL_DEBUG
    if (VL_UNLIKELY(vlSymsp->_vm_contextp__->debug())) {
        Vlng___024root___dump_triggers__act(vlSelfRef.__VactTriggered, "act"s);
    }
#endif
    Vlng___024root___trigger_orInto__act_vec_vec(vlSelfRef.__VnbaTriggered, vlSelfRef.__VactTriggered);
    return (0U);
}

void Vlng___024root___trigger_clear__act(VlUnpacked<QData/*63:0*/, 1> &out) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___trigger_clear__act\n"); );
    // Locals
    IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        out[n] = 0ULL;
        n = ((IData)(1U) + n);
    } while ((1U > n));
}

bool Vlng___024root___eval_phase__nba(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_phase__nba\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ __VnbaExecute;
    // Body
    __VnbaExecute = Vlng___024root___trigger_anySet__act(vlSelfRef.__VnbaTriggered);
    if (__VnbaExecute) {
        Vlng___024root___eval_nba(vlSelf);
        Vlng___024root___trigger_clear__act(vlSelfRef.__VnbaTriggered);
    }
    return (__VnbaExecute);
}

void Vlng___024root___eval(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    IData/*31:0*/ __VicoIterCount;
    IData/*31:0*/ __VnbaIterCount;
    // Body
    __VicoIterCount = 0U;
    vlSelfRef.__VicoFirstIteration = 1U;
    do {
        if (VL_UNLIKELY(((0x00002710U < __VicoIterCount)))) {
#ifdef VL_DEBUG
            Vlng___024root___dump_triggers__ico(vlSelfRef.__VicoTriggered, "ico"s);
#endif
            VL_FATAL_MT("asic_256_cosim_wrapper.v", 9, "", "DIDNOTCONVERGE: Input combinational region did not converge after '--converge-limit' of 10000 tries");
        }
        __VicoIterCount = ((IData)(1U) + __VicoIterCount);
        vlSelfRef.__VicoPhaseResult = Vlng___024root___eval_phase__ico(vlSelf);
        vlSelfRef.__VicoFirstIteration = 0U;
    } while (vlSelfRef.__VicoPhaseResult);
    __VnbaIterCount = 0U;
    do {
        if (VL_UNLIKELY(((0x00002710U < __VnbaIterCount)))) {
#ifdef VL_DEBUG
            Vlng___024root___dump_triggers__act(vlSelfRef.__VnbaTriggered, "nba"s);
#endif
            VL_FATAL_MT("asic_256_cosim_wrapper.v", 9, "", "DIDNOTCONVERGE: NBA region did not converge after '--converge-limit' of 10000 tries");
        }
        __VnbaIterCount = ((IData)(1U) + __VnbaIterCount);
        vlSelfRef.__VactIterCount = 0U;
        do {
            if (VL_UNLIKELY(((0x00002710U < vlSelfRef.__VactIterCount)))) {
#ifdef VL_DEBUG
                Vlng___024root___dump_triggers__act(vlSelfRef.__VactTriggered, "act"s);
#endif
                VL_FATAL_MT("asic_256_cosim_wrapper.v", 9, "", "DIDNOTCONVERGE: Active region did not converge after '--converge-limit' of 10000 tries");
            }
            vlSelfRef.__VactIterCount = ((IData)(1U) 
                                         + vlSelfRef.__VactIterCount);
            vlSelfRef.__VactPhaseResult = Vlng___024root___eval_phase__act(vlSelf);
        } while (vlSelfRef.__VactPhaseResult);
        vlSelfRef.__VnbaPhaseResult = Vlng___024root___eval_phase__nba(vlSelf);
    } while (vlSelfRef.__VnbaPhaseResult);
}

#ifdef VL_DEBUG
void Vlng___024root___eval_debug_assertions(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_debug_assertions\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if (VL_UNLIKELY(((vlSelfRef.clk & 0xfeU)))) {
        Verilated::overWidthError("clk");
    }
    if (VL_UNLIKELY(((vlSelfRef.clk_pwm & 0xfeU)))) {
        Verilated::overWidthError("clk_pwm");
    }
    if (VL_UNLIKELY(((vlSelfRef.rst & 0xfeU)))) {
        Verilated::overWidthError("rst");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b4_0 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b4_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b5_0 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b5_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b6_0 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b6_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b7_0 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b7_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b8_0 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b8_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b9_0 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b9_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b10_0 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b10_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b11_0 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b11_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b4_1 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b4_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b5_1 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b5_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b6_1 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b6_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b7_1 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b7_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b8_1 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b8_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b9_1 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b9_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b10_1 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b10_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b11_1 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b11_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b4_2 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b4_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b5_2 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b5_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b6_2 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b6_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b7_2 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b7_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b8_2 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b8_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b9_2 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b9_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b10_2 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b10_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b11_2 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b11_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b4_3 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b4_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b5_3 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b5_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b6_3 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b6_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b7_3 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b7_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b8_3 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b8_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b9_3 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b9_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b10_3 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b10_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b11_3 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b11_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b4_4 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b4_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b5_4 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b5_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b6_4 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b6_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b7_4 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b7_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b8_4 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b8_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b9_4 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b9_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b10_4 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b10_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b11_4 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b11_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b4_5 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b4_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b5_5 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b5_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b6_5 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b6_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b7_5 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b7_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b8_5 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b8_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b9_5 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b9_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b10_5 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b10_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b11_5 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b11_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b4_6 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b4_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b5_6 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b5_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b6_6 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b6_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b7_6 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b7_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b8_6 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b8_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b9_6 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b9_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b10_6 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b10_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b11_6 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b11_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b4_7 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b4_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b5_7 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b5_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b6_7 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b6_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b7_7 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b7_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b8_7 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b8_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b9_7 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b9_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b10_7 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b10_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_b11_7 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_b11_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b4_0 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b4_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b5_0 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b5_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b6_0 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b6_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b7_0 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b7_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b8_0 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b8_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b9_0 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b9_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b10_0 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b10_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b11_0 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b11_0");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b4_1 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b4_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b5_1 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b5_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b6_1 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b6_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b7_1 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b7_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b8_1 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b8_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b9_1 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b9_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b10_1 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b10_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b11_1 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b11_1");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b4_2 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b4_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b5_2 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b5_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b6_2 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b6_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b7_2 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b7_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b8_2 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b8_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b9_2 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b9_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b10_2 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b10_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b11_2 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b11_2");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b4_3 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b4_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b5_3 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b5_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b6_3 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b6_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b7_3 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b7_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b8_3 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b8_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b9_3 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b9_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b10_3 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b10_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b11_3 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b11_3");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b4_4 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b4_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b5_4 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b5_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b6_4 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b6_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b7_4 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b7_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b8_4 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b8_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b9_4 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b9_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b10_4 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b10_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b11_4 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b11_4");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b4_5 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b4_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b5_5 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b5_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b6_5 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b6_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b7_5 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b7_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b8_5 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b8_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b9_5 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b9_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b10_5 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b10_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b11_5 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b11_5");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b4_6 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b4_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b5_6 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b5_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b6_6 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b6_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b7_6 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b7_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b8_6 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b8_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b9_6 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b9_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b10_6 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b10_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b11_6 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b11_6");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b4_7 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b4_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b5_7 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b5_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b6_7 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b6_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b7_7 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b7_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b8_7 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b8_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b9_7 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b9_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b10_7 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b10_7");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_b11_7 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_b11_7");
    }
}
#endif  // VL_DEBUG
