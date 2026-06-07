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
    vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
        = (((((((((IData)(vlSelfRef.t_adc_u1_b11) << 3U) 
                 | ((IData)(vlSelfRef.t_adc_u1_b10) 
                    << 2U)) | (((IData)(vlSelfRef.t_adc_u1_b9) 
                                << 1U) | (IData)(vlSelfRef.t_adc_u1_b8))) 
               << 0x0000000cU) | (((((IData)(vlSelfRef.t_adc_u1_b7) 
                                     << 3U) | ((IData)(vlSelfRef.t_adc_u1_b6) 
                                               << 2U)) 
                                   | (((IData)(vlSelfRef.t_adc_u1_b5) 
                                       << 1U) | (IData)(vlSelfRef.t_adc_u1_b4))) 
                                  << 8U)) | ((((((IData)(vlSelfRef.t_adc_u2_b11) 
                                                 << 3U) 
                                                | ((IData)(vlSelfRef.t_adc_u2_b10) 
                                                   << 2U)) 
                                               | (((IData)(vlSelfRef.t_adc_u2_b9) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.t_adc_u2_b8))) 
                                              << 4U) 
                                             | ((((IData)(vlSelfRef.t_adc_u2_b7) 
                                                  << 3U) 
                                                 | ((IData)(vlSelfRef.t_adc_u2_b6) 
                                                    << 2U)) 
                                                | (((IData)(vlSelfRef.t_adc_u2_b5) 
                                                    << 1U) 
                                                   | (IData)(vlSelfRef.t_adc_u2_b4))))) 
            << 0x00000010U) | (((((((IData)(vlSelfRef.p_adc_u1_b11) 
                                    << 3U) | ((IData)(vlSelfRef.p_adc_u1_b10) 
                                              << 2U)) 
                                  | (((IData)(vlSelfRef.p_adc_u1_b9) 
                                      << 1U) | (IData)(vlSelfRef.p_adc_u1_b8))) 
                                 << 0x0000000cU) | 
                                (((((IData)(vlSelfRef.p_adc_u1_b7) 
                                    << 3U) | ((IData)(vlSelfRef.p_adc_u1_b6) 
                                              << 2U)) 
                                  | (((IData)(vlSelfRef.p_adc_u1_b5) 
                                      << 1U) | (IData)(vlSelfRef.p_adc_u1_b4))) 
                                 << 8U)) | ((((((IData)(vlSelfRef.p_adc_u2_b11) 
                                                << 3U) 
                                               | ((IData)(vlSelfRef.p_adc_u2_b10) 
                                                  << 2U)) 
                                              | (((IData)(vlSelfRef.p_adc_u2_b9) 
                                                  << 1U) 
                                                 | (IData)(vlSelfRef.p_adc_u2_b8))) 
                                             << 4U) 
                                            | ((((IData)(vlSelfRef.p_adc_u2_b7) 
                                                 << 3U) 
                                                | ((IData)(vlSelfRef.p_adc_u2_b6) 
                                                   << 2U)) 
                                               | (((IData)(vlSelfRef.p_adc_u2_b5) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.p_adc_u2_b4))))));
}

void Vlng___024root___eval_ico(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_ico\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1ULL & vlSelfRef.__VicoTriggered[0U])) {
        vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
            = (((((((((IData)(vlSelfRef.t_adc_u1_b11) 
                      << 3U) | ((IData)(vlSelfRef.t_adc_u1_b10) 
                                << 2U)) | (((IData)(vlSelfRef.t_adc_u1_b9) 
                                            << 1U) 
                                           | (IData)(vlSelfRef.t_adc_u1_b8))) 
                   << 0x0000000cU) | (((((IData)(vlSelfRef.t_adc_u1_b7) 
                                         << 3U) | ((IData)(vlSelfRef.t_adc_u1_b6) 
                                                   << 2U)) 
                                       | (((IData)(vlSelfRef.t_adc_u1_b5) 
                                           << 1U) | (IData)(vlSelfRef.t_adc_u1_b4))) 
                                      << 8U)) | (((
                                                   (((IData)(vlSelfRef.t_adc_u2_b11) 
                                                     << 3U) 
                                                    | ((IData)(vlSelfRef.t_adc_u2_b10) 
                                                       << 2U)) 
                                                   | (((IData)(vlSelfRef.t_adc_u2_b9) 
                                                       << 1U) 
                                                      | (IData)(vlSelfRef.t_adc_u2_b8))) 
                                                  << 4U) 
                                                 | ((((IData)(vlSelfRef.t_adc_u2_b7) 
                                                      << 3U) 
                                                     | ((IData)(vlSelfRef.t_adc_u2_b6) 
                                                        << 2U)) 
                                                    | (((IData)(vlSelfRef.t_adc_u2_b5) 
                                                        << 1U) 
                                                       | (IData)(vlSelfRef.t_adc_u2_b4))))) 
                << 0x00000010U) | (((((((IData)(vlSelfRef.p_adc_u1_b11) 
                                        << 3U) | ((IData)(vlSelfRef.p_adc_u1_b10) 
                                                  << 2U)) 
                                      | (((IData)(vlSelfRef.p_adc_u1_b9) 
                                          << 1U) | (IData)(vlSelfRef.p_adc_u1_b8))) 
                                     << 0x0000000cU) 
                                    | (((((IData)(vlSelfRef.p_adc_u1_b7) 
                                          << 3U) | 
                                         ((IData)(vlSelfRef.p_adc_u1_b6) 
                                          << 2U)) | 
                                        (((IData)(vlSelfRef.p_adc_u1_b5) 
                                          << 1U) | (IData)(vlSelfRef.p_adc_u1_b4))) 
                                       << 8U)) | ((
                                                   ((((IData)(vlSelfRef.p_adc_u2_b11) 
                                                      << 3U) 
                                                     | ((IData)(vlSelfRef.p_adc_u2_b10) 
                                                        << 2U)) 
                                                    | (((IData)(vlSelfRef.p_adc_u2_b9) 
                                                        << 1U) 
                                                       | (IData)(vlSelfRef.p_adc_u2_b8))) 
                                                   << 4U) 
                                                  | ((((IData)(vlSelfRef.p_adc_u2_b7) 
                                                       << 3U) 
                                                      | ((IData)(vlSelfRef.p_adc_u2_b6) 
                                                         << 2U)) 
                                                     | (((IData)(vlSelfRef.p_adc_u2_b5) 
                                                         << 1U) 
                                                        | (IData)(vlSelfRef.p_adc_u2_b4))))));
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
    CData/*0:0*/ __Vtrigprevexpr_hbec0357f__0;
    __Vtrigprevexpr_hbec0357f__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h1dcaebf9__0;
    __Vtrigprevexpr_h1dcaebf9__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h7a502bc0__0;
    __Vtrigprevexpr_h7a502bc0__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_hb61e8fe8__0;
    __Vtrigprevexpr_hb61e8fe8__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h106d67de__0;
    __Vtrigprevexpr_h106d67de__0 = 0;
    CData/*0:0*/ __Vtrigprevexpr_h2a3a5e19__0;
    __Vtrigprevexpr_h2a3a5e19__0 = 0;
    // Body
    __Vtrigprevexpr_hbec0357f__0 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en) 
                                    & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source));
    __Vtrigprevexpr_h1dcaebf9__0 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en) 
                                    & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source));
    __Vtrigprevexpr_h7a502bc0__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_hb61e8fe8__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h106d67de__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en));
    __Vtrigprevexpr_h2a3a5e19__0 = ((IData)(vlSelfRef.clk_pwm) 
                                    & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__VactTriggered[0U] = (QData)((IData)(
                                                    (((((IData)(__Vtrigprevexpr_h2a3a5e19__0) 
                                                        & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h2a3a5e19__1))) 
                                                       << 0x00000014U) 
                                                      | ((((((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en) 
                                                             != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                            << 3U) 
                                                           | (((IData)(__Vtrigprevexpr_h106d67de__0) 
                                                               & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h106d67de__1))) 
                                                              << 2U)) 
                                                          | ((((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en) 
                                                               != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                              << 1U) 
                                                             | ((IData)(__Vtrigprevexpr_hb61e8fe8__0) 
                                                                & (~ (IData)(vlSelfRef.__Vtrigprevexpr_hb61e8fe8__1))))) 
                                                         << 0x00000010U)) 
                                                     | ((((((((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en) 
                                                              != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en__0)) 
                                                             << 3U) 
                                                            | (((IData)(__Vtrigprevexpr_h7a502bc0__0) 
                                                                & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h7a502bc0__1))) 
                                                               << 2U)) 
                                                           | ((((IData)(vlSelfRef.clk_pwm) 
                                                                != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__clk_pwm__0)) 
                                                               << 1U) 
                                                              | ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en) 
                                                                 != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en__0)))) 
                                                          << 0x0000000cU) 
                                                         | ((((((IData)(vlSelfRef.clk_pwm) 
                                                                & (~ (IData)(vlSelfRef.__Vtrigprevexpr___TOP__clk_pwm__0))) 
                                                               << 3U) 
                                                              | (((IData)(__Vtrigprevexpr_h1dcaebf9__0) 
                                                                  & (~ (IData)(vlSelfRef.__Vtrigprevexpr_h1dcaebf9__1))) 
                                                                 << 2U)) 
                                                             | ((((IData)(__Vtrigprevexpr_hbec0357f__0) 
                                                                  & (~ (IData)(vlSelfRef.__Vtrigprevexpr_hbec0357f__1))) 
                                                                 << 1U) 
                                                                | ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk) 
                                                                   & (~ (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk__0))))) 
                                                            << 8U)) 
                                                        | (((((((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk) 
                                                                & (~ (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk__0))) 
                                                               << 3U) 
                                                              | (((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source) 
                                                                  != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source__0)) 
                                                                 << 2U)) 
                                                             | ((((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source) 
                                                                  != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source__0)) 
                                                                 << 1U) 
                                                                | ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w) 
                                                                   != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w__0)))) 
                                                            << 4U) 
                                                           | (((((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source) 
                                                                 != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source__0)) 
                                                                << 3U) 
                                                               | (((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source) 
                                                                   != (IData)(vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source__0)) 
                                                                  << 2U)) 
                                                              | ((((IData)(vlSelfRef.rst) 
                                                                   & (~ (IData)(vlSelfRef.__Vtrigprevexpr___TOP__rst__0))) 
                                                                  << 1U) 
                                                                 | ((IData)(vlSelfRef.clk) 
                                                                    & (~ (IData)(vlSelfRef.__Vtrigprevexpr___TOP__clk__0))))))))));
    vlSelfRef.__Vtrigprevexpr___TOP__clk__0 = vlSelfRef.clk;
    vlSelfRef.__Vtrigprevexpr___TOP__rst__0 = vlSelfRef.rst;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk;
    vlSelfRef.__Vtrigprevexpr_hbec0357f__1 = __Vtrigprevexpr_hbec0357f__0;
    vlSelfRef.__Vtrigprevexpr_h1dcaebf9__1 = __Vtrigprevexpr_h1dcaebf9__0;
    vlSelfRef.__Vtrigprevexpr___TOP__clk_pwm__0 = vlSelfRef.clk_pwm;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h7a502bc0__1 = __Vtrigprevexpr_h7a502bc0__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_hb61e8fe8__1 = __Vtrigprevexpr_hb61e8fe8__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h106d67de__1 = __Vtrigprevexpr_h106d67de__0;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h2a3a5e19__1 = __Vtrigprevexpr_h2a3a5e19__0;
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
        vlSelfRef.__VactTriggered[0U] = (0x0000000000001000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000002000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000008000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000020000ULL 
                                         | vlSelfRef.__VactTriggered[0U]);
        vlSelfRef.__VactTriggered[0U] = (0x0000000000080000ULL 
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
    CData/*3:0*/ __Vdly__asic_cosim_wrapper__DOT__div_cnt;
    __Vdly__asic_cosim_wrapper__DOT__div_cnt = 0;
    CData/*0:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0;
    // Body
    __Vdly__asic_cosim_wrapper__DOT__div_cnt = vlSelfRef.asic_cosim_wrapper__DOT__div_cnt;
    vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle;
    vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state 
        = vlSelfRef.asic_cosim_wrapper__DOT__state;
    vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__cycle_counter 
        = vlSelfRef.asic_cosim_wrapper__DOT__cycle_counter;
    vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank;
    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0 = 0U;
    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4 = 0U;
    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5 = 0U;
    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6 = 0U;
    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7 = 0U;
    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8 = 0U;
    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9 = 0U;
    if (vlSelfRef.rst) {
        __Vdly__asic_cosim_wrapper__DOT__div_cnt = 0U;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle = 0U;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps = 0U;
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0 = 1U;
    } else {
        __Vdly__asic_cosim_wrapper__DOT__div_cnt = 
            (0x0000000fU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__div_cnt)));
        if ((7U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__div_cnt))) {
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle 
                = (1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle)));
            if (vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w) {
                if (vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank) {
                    vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4 
                        = (0x000000ffU & (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                                          >> 8U));
                    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4 = 1U;
                    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
                    vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5 
                        = (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                           >> 0x18U);
                    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5 = 1U;
                } else {
                    vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6 
                        = (0x000000ffU & vlSelfRef.asic_cosim_wrapper__DOT__digital_data);
                    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6 = 1U;
                    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 1U;
                    vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7 
                        = (0x000000ffU & (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                                          >> 0x10U));
                    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7 = 1U;
                }
            } else {
                vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8 
                    = (0x000000ffU & vlSelfRef.asic_cosim_wrapper__DOT__digital_data);
                vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8 = 1U;
                __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
                vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9 
                    = (0x000000ffU & (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                                      >> 8U));
                vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9 = 1U;
                vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v10 
                    = (0x000000ffU & (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                                      >> 0x10U));
                vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v11 
                    = (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                       >> 0x18U);
            }
        }
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps 
            = (0x0000000fU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps)));
    }
    vlSelfRef.asic_cosim_wrapper__DOT__div_cnt = __Vdly__asic_cosim_wrapper__DOT__div_cnt;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank;
}

void Vlng___024root___nba_sequent__TOP__1(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__1\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync;
    if (vlSelfRef.rst) {
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync = 0U;
    } else {
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync 
            = ((6U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync) 
                      << 1U)) | (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync 
            = (2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync) 
                     << 1U));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask)));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 1U)));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 2U)));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync 
            = ((2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync) 
                      << 1U)) | (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                       >> 3U)));
    }
}

void Vlng___024root___nba_sequent__TOP__2(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__2\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__3(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__3\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__4(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__4\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__5(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__5\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    // Body
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
    if (vlSelfRef.rst) {
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
    } else {
        if ((0U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter))) {
            __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg 
            = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter) 
               < (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty));
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
            = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter)));
    }
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
}

void Vlng___024root___nba_sequent__TOP__6(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__6\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*1:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt = 0;
    CData/*2:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt = 0;
    // Body
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt;
    if (vlSelfRef.rst) {
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt = 0U;
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__sel_local = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local = 0U;
    } else {
        if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)))) {
            __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt 
                = ((3U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt))
                    ? 0U : (3U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt))));
        }
        if (vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w) {
            __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt 
                = ((7U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt))
                    ? 0U : (7U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt))));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__sel_local = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local 
                = (0x000000ffU & ((IData)(1U) << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt)));
        } else {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__sel_local 
                = (0x0000000fU & ((IData)(1U) << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt)));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local = 0U;
        }
    }
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt;
}

void Vlng___024root___nba_sequent__TOP__7(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__7\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*1:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt = 0;
    CData/*2:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt = 0;
    // Body
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt;
    if (vlSelfRef.rst) {
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt = 0U;
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__sel_local = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local = 0U;
    } else {
        if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)))) {
            __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt 
                = ((3U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt))
                    ? 0U : (3U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt))));
        }
        if (vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w) {
            __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt 
                = ((7U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt))
                    ? 0U : (7U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt))));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__sel_local = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local 
                = (0x000000ffU & ((IData)(1U) << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt)));
        } else {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__sel_local 
                = (0x0000000fU & ((IData)(1U) << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt)));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local = 0U;
        }
    }
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt;
}

void Vlng___024root___nba_sequent__TOP__8(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__8\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*1:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt = 0;
    // Body
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt;
    if (vlSelfRef.rst) {
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__sel_local = 0U;
    } else {
        if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)))) {
            __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt 
                = ((3U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt))
                    ? 0U : (3U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt))));
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__sel_local 
            = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)
                ? 0U : (0x0000000fU & ((IData)(1U) 
                                       << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt))));
    }
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt;
}

void Vlng___024root___nba_sequent__TOP__9(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__9\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*1:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt;
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt = 0;
    // Body
    __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt;
    if (vlSelfRef.rst) {
        __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__sel_local = 0U;
    } else {
        if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)))) {
            __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt 
                = ((3U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt))
                    ? 0U : (3U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt))));
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__sel_local 
            = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)
                ? 0U : (0x0000000fU & ((IData)(1U) 
                                       << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt))));
    }
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt 
        = __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt;
}

void Vlng___024root___nba_sequent__TOP__10(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__10\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source)))) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en = 1U;
    }
}

void Vlng___024root___nba_sequent__TOP__11(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__11\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source)))) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en = 1U;
    }
}

void Vlng___024root___nba_sequent__TOP__12(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__12\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__13(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__13\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__14(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__14\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__15(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__15\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en;
    }
}

void Vlng___024root___nba_sequent__TOP__16(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__16\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                  >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_2))))) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en 
            = (1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)));
    }
}

void Vlng___024root___nba_sequent__TOP__17(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__17\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                  >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_3))))) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en 
            = (1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)));
    }
}

extern const VlUnpacked<CData/*4:0*/, 256> Vlng__ConstPool__TABLE_h0a864da6_0;
extern const VlUnpacked<CData/*1:0*/, 256> Vlng__ConstPool__TABLE_h1690fcb8_0;
extern const VlUnpacked<CData/*1:0*/, 256> Vlng__ConstPool__TABLE_h7cc08c9e_0;
extern const VlUnpacked<CData/*1:0*/, 256> Vlng__ConstPool__TABLE_h3c4cb206_0;
extern const VlUnpacked<CData/*1:0*/, 256> Vlng__ConstPool__TABLE_hfe8f0e6d_0;
extern const VlUnpacked<CData/*0:0*/, 256> Vlng__ConstPool__TABLE_h6da97a5c_0;

void Vlng___024root___nba_sequent__TOP__18(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__18\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vtableidx1;
    __Vtableidx1 = 0;
    // Body
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle 
        = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps 
        = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps;
    __Vtableidx1 = ((((IData)(vlSelfRef.asic_cosim_wrapper__DOT__mode_in) 
                      << 7U) | (((IData)(vlSelfRef.asic_cosim_wrapper__DOT__mode_wr) 
                                 << 6U) | ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__f_sel) 
                                           << 4U))) 
                    | (((IData)(vlSelfRef.asic_cosim_wrapper__DOT__lane_sel) 
                        << 2U) | (((IData)(vlSelfRef.asic_cosim_wrapper__DOT__cfg_wr) 
                                   << 1U) | (IData)(vlSelfRef.rst))));
    if ((1U & Vlng__ConstPool__TABLE_h0a864da6_0[__Vtableidx1])) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_0 
            = Vlng__ConstPool__TABLE_h1690fcb8_0[__Vtableidx1];
    }
    if ((2U & Vlng__ConstPool__TABLE_h0a864da6_0[__Vtableidx1])) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_1 
            = Vlng__ConstPool__TABLE_h7cc08c9e_0[__Vtableidx1];
    }
    if ((4U & Vlng__ConstPool__TABLE_h0a864da6_0[__Vtableidx1])) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_2 
            = Vlng__ConstPool__TABLE_h3c4cb206_0[__Vtableidx1];
    }
    if ((8U & Vlng__ConstPool__TABLE_h0a864da6_0[__Vtableidx1])) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_3 
            = Vlng__ConstPool__TABLE_hfe8f0e6d_0[__Vtableidx1];
    }
    if ((0x10U & Vlng__ConstPool__TABLE_h0a864da6_0
         [__Vtableidx1])) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w 
            = Vlng__ConstPool__TABLE_h6da97a5c_0[__Vtableidx1];
    }
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source 
        = (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                 >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_2)));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source 
        = (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                 >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_3)));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source 
        = (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                 >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_0)));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source 
        = (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                 >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_1)));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask 
        = (0x0000000fU & (((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank)
                            ? 0x0cU : 3U) | (- (IData)(
                                                       (1U 
                                                        & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)))))));
    if (vlSelfRef.rst) {
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 0U;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__cycle_counter = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__cfg_wr = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__lane_sel = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__f_sel = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__mode_wr = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__mode_in = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__mode_reg = 0U;
    } else if ((8U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
        if ((4U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 0x0bU;
        } else if ((2U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
            if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state)))) {
                vlSelfRef.asic_cosim_wrapper__DOT__mode_wr = 0U;
                vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 0x0bU;
            }
        } else if ((1U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
            vlSelfRef.asic_cosim_wrapper__DOT__mode_wr = 1U;
            vlSelfRef.asic_cosim_wrapper__DOT__mode_in = 1U;
            vlSelfRef.asic_cosim_wrapper__DOT__mode_reg = 1U;
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 0x0aU;
        } else if ((0x004eU <= (IData)(vlSelfRef.asic_cosim_wrapper__DOT__cycle_counter))) {
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 9U;
        } else {
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__cycle_counter 
                = (0x0000ffffU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__cycle_counter)));
        }
    } else if ((4U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
        if ((2U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
            if ((1U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
                vlSelfRef.asic_cosim_wrapper__DOT__mode_wr = 0U;
                vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 8U;
                vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__cycle_counter = 0U;
            } else {
                vlSelfRef.asic_cosim_wrapper__DOT__mode_wr = 1U;
                vlSelfRef.asic_cosim_wrapper__DOT__mode_in = 0U;
                vlSelfRef.asic_cosim_wrapper__DOT__mode_reg = 0U;
                vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 7U;
            }
        } else if ((1U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
            vlSelfRef.asic_cosim_wrapper__DOT__cfg_wr = 0U;
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 6U;
        } else {
            vlSelfRef.asic_cosim_wrapper__DOT__cfg_wr = 1U;
            vlSelfRef.asic_cosim_wrapper__DOT__lane_sel = 3U;
            vlSelfRef.asic_cosim_wrapper__DOT__f_sel = 3U;
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 5U;
        }
    } else if ((2U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
        if ((1U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
            vlSelfRef.asic_cosim_wrapper__DOT__cfg_wr = 1U;
            vlSelfRef.asic_cosim_wrapper__DOT__lane_sel = 2U;
            vlSelfRef.asic_cosim_wrapper__DOT__f_sel = 3U;
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 4U;
        } else {
            vlSelfRef.asic_cosim_wrapper__DOT__cfg_wr = 1U;
            vlSelfRef.asic_cosim_wrapper__DOT__lane_sel = 1U;
            vlSelfRef.asic_cosim_wrapper__DOT__f_sel = 3U;
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 3U;
        }
    } else if ((1U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__state))) {
        vlSelfRef.asic_cosim_wrapper__DOT__cfg_wr = 1U;
        vlSelfRef.asic_cosim_wrapper__DOT__lane_sel = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__f_sel = 3U;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 2U;
    } else {
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state = 1U;
    }
    vlSelfRef.asic_cosim_wrapper__DOT__state = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state;
    vlSelfRef.asic_cosim_wrapper__DOT__cycle_counter 
        = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__cycle_counter;
    vlSelfRef.mode = vlSelfRef.asic_cosim_wrapper__DOT__mode_reg;
    vlSelfRef.mode_bar = (1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__mode_reg)));
}

void Vlng___024root___nba_sequent__TOP__19(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__19\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en 
        = (IData)(((~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync) 
                       >> 1U)) & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync) 
                                  >> 1U)));
    if (vlSelfRef.rst) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
    } else {
        if (((1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U];
        }
        if (((1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync) 
                    >> 2U)) != (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                      >> 1U)))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U];
        }
    }
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync;
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync 
        = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync;
}

void Vlng___024root___nba_comb__TOP__0(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__0\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    SData/*15:0*/ asic_cosim_wrapper__DOT__sensor_sel;
    asic_cosim_wrapper__DOT__sensor_sel = 0;
    // Body
    asic_cosim_wrapper__DOT__sensor_sel = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)
                                            ? (((((
                                                   ((2U 
                                                     & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local) 
                                                        >> 6U)) 
                                                    | (1U 
                                                       & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local) 
                                                          >> 5U))) 
                                                   << 6U) 
                                                  | (((2U 
                                                       & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local) 
                                                          >> 2U)) 
                                                      | (1U 
                                                         & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local) 
                                                            >> 1U))) 
                                                     << 4U)) 
                                                 | ((((2U 
                                                       & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local) 
                                                          >> 6U)) 
                                                      | (1U 
                                                         & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local) 
                                                            >> 5U))) 
                                                     << 2U) 
                                                    | ((2U 
                                                        & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local) 
                                                           >> 2U)) 
                                                       | (1U 
                                                          & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local) 
                                                             >> 1U))))) 
                                                << 8U) 
                                               | (((((2U 
                                                      & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local) 
                                                         >> 5U)) 
                                                     | (1U 
                                                        & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local) 
                                                           >> 4U))) 
                                                    << 6U) 
                                                   | (((2U 
                                                        & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local) 
                                                           >> 1U)) 
                                                       | (1U 
                                                          & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local))) 
                                                      << 4U)) 
                                                  | ((((2U 
                                                        & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local) 
                                                           >> 5U)) 
                                                       | (1U 
                                                          & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local) 
                                                             >> 4U))) 
                                                      << 2U) 
                                                     | ((2U 
                                                         & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local) 
                                                            >> 1U)) 
                                                        | (1U 
                                                           & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local))))))
                                            : ((((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__sel_local) 
                                                 << 0x0000000cU) 
                                                | ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__sel_local) 
                                                   << 8U)) 
                                               | (((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__sel_local) 
                                                   << 4U) 
                                                  | (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__sel_local))));
    vlSelfRef.sel0 = (1U & (IData)(asic_cosim_wrapper__DOT__sensor_sel));
    vlSelfRef.sel1 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                            >> 1U));
    vlSelfRef.sel2 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                            >> 2U));
    vlSelfRef.sel3 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                            >> 3U));
    vlSelfRef.sel4 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                            >> 4U));
    vlSelfRef.sel5 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                            >> 5U));
    vlSelfRef.sel6 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                            >> 6U));
    vlSelfRef.sel7 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                            >> 7U));
    vlSelfRef.sel8 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                            >> 8U));
    vlSelfRef.sel9 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                            >> 9U));
    vlSelfRef.sel10 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                             >> 0x0000000aU));
    vlSelfRef.sel11 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                             >> 0x0000000bU));
    vlSelfRef.sel12 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                             >> 0x0000000cU));
    vlSelfRef.sel13 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                             >> 0x0000000dU));
    vlSelfRef.sel14 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                             >> 0x0000000eU));
    vlSelfRef.sel15 = (1U & ((IData)(asic_cosim_wrapper__DOT__sensor_sel) 
                             >> 0x0000000fU));
}

void Vlng___024root___nba_comb__TOP__1(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__1\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk 
        = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en) 
           & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source));
}

void Vlng___024root___nba_comb__TOP__2(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__2\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk 
        = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en) 
           & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source));
}

void Vlng___024root___nba_comb__TOP__3(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__3\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm0 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__4(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__4\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm1 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__5(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__5\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm2 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_comb__TOP__6(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_comb__TOP__6\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.pwm3 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en));
}

void Vlng___024root___nba_sequent__TOP__20(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___nba_sequent__TOP__20\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] = 0U;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] = 0U;
    }
    if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] 
            = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4;
    }
    if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] 
            = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5;
    }
    if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] 
            = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6;
    }
    if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] 
            = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7;
    }
    if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] 
            = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8;
    }
    if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] 
            = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] 
            = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v10;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] 
            = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v11;
    }
}

void Vlng___024root___eval_nba(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_nba\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*3:0*/ __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__div_cnt;
    __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__div_cnt = 0;
    CData/*0:0*/ __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank;
    __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
    __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty = 0;
    CData/*7:0*/ __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
    __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter = 0;
    CData/*1:0*/ __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt;
    __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt = 0;
    CData/*2:0*/ __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt;
    __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt = 0;
    CData/*1:0*/ __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt;
    __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt = 0;
    CData/*2:0*/ __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt;
    __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt = 0;
    CData/*1:0*/ __Vinline__nba_sequent__TOP__8___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt;
    __Vinline__nba_sequent__TOP__8___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt = 0;
    CData/*1:0*/ __Vinline__nba_sequent__TOP__9___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt;
    __Vinline__nba_sequent__TOP__9___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt = 0;
    // Body
    if ((3ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__div_cnt 
            = vlSelfRef.asic_cosim_wrapper__DOT__div_cnt;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__state 
            = vlSelfRef.asic_cosim_wrapper__DOT__state;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__cycle_counter 
            = vlSelfRef.asic_cosim_wrapper__DOT__cycle_counter;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps;
        __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank;
        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0 = 0U;
        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4 = 0U;
        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5 = 0U;
        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6 = 0U;
        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7 = 0U;
        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8 = 0U;
        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9 = 0U;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__div_cnt = 0U;
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle = 0U;
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps = 0U;
            __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
            vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0 = 1U;
        } else {
            __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__div_cnt 
                = (0x0000000fU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__div_cnt)));
            if ((7U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__div_cnt))) {
                vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle 
                    = (1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle)));
                if (vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w) {
                    if (vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank) {
                        vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4 
                            = (0x000000ffU & (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                                              >> 8U));
                        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4 = 1U;
                        __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
                        vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5 
                            = (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                               >> 0x18U);
                        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5 = 1U;
                    } else {
                        vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6 
                            = (0x000000ffU & vlSelfRef.asic_cosim_wrapper__DOT__digital_data);
                        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6 = 1U;
                        __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 1U;
                        vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7 
                            = (0x000000ffU & (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                                              >> 0x10U));
                        vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7 = 1U;
                    }
                } else {
                    vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8 
                        = (0x000000ffU & vlSelfRef.asic_cosim_wrapper__DOT__digital_data);
                    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8 = 1U;
                    __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = 0U;
                    vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9 
                        = (0x000000ffU & (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                                          >> 8U));
                    vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9 = 1U;
                    vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v10 
                        = (0x000000ffU & (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                                          >> 0x10U));
                    vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v11 
                        = (vlSelfRef.asic_cosim_wrapper__DOT__digital_data 
                           >> 0x18U);
                }
            }
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps 
                = (0x0000000fU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps)));
        }
        vlSelfRef.asic_cosim_wrapper__DOT__div_cnt 
            = __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__div_cnt;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank 
            = __Vinline__nba_sequent__TOP__0___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank;
    }
    if ((0x0000000000000802ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync;
        vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync;
        if (vlSelfRef.rst) {
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync = 0U;
        } else {
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync 
                = ((6U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync) 
                          << 1U)) | (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync 
                = ((6U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync) 
                          << 1U)) | (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync 
                = ((6U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync) 
                          << 1U)) | (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
            vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync 
                = ((6U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync) 
                          << 1U)) | (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync 
                = (2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync) 
                         << 1U));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync 
                = (2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync) 
                         << 1U));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync 
                = (2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync) 
                         << 1U));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync 
                = (2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync) 
                         << 1U));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync 
                = ((2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync) 
                          << 1U)) | (1U & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask)));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync 
                = ((2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync) 
                          << 1U)) | (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                           >> 1U)));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync 
                = ((2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync) 
                          << 1U)) | (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                           >> 2U)));
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync 
                = ((2U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync) 
                          << 1U)) | (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask) 
                                           >> 3U)));
        }
    }
    if ((0x0000000000004002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__2___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000000000010002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__3___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000000000040002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__4___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000000000100002ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
        __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty = 0U;
            __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg = 0U;
        } else {
            if ((0U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter))) {
                __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
                    = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg;
            }
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg 
                = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter) 
                   < (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty));
            __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
                = (0x000000ffU & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter)));
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty 
            = __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter 
            = __Vinline__nba_sequent__TOP__5___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
    }
    if ((0x0000000000000082ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt;
        __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt = 0U;
            __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__sel_local = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local = 0U;
        } else {
            if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)))) {
                __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt 
                    = ((3U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt))
                        ? 0U : (3U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt))));
            }
            if (vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w) {
                __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt 
                    = ((7U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt))
                        ? 0U : (7U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt))));
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__sel_local = 0U;
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local 
                    = (0x000000ffU & ((IData)(1U) << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt)));
            } else {
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__sel_local 
                    = (0x0000000fU & ((IData)(1U) << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt)));
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local = 0U;
            }
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt 
            = __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt 
            = __Vinline__nba_sequent__TOP__6___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt;
    }
    if ((0x0000000000000102ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt;
        __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt = 0U;
            __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__sel_local = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local = 0U;
        } else {
            if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)))) {
                __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt 
                    = ((3U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt))
                        ? 0U : (3U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt))));
            }
            if (vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w) {
                __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt 
                    = ((7U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt))
                        ? 0U : (7U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt))));
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__sel_local = 0U;
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local 
                    = (0x000000ffU & ((IData)(1U) << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt)));
            } else {
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__sel_local 
                    = (0x0000000fU & ((IData)(1U) << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt)));
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local = 0U;
            }
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt 
            = __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt 
            = __Vinline__nba_sequent__TOP__7___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt;
    }
    if ((0x0000000000000202ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__8___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__8___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__sel_local = 0U;
        } else {
            if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)))) {
                __Vinline__nba_sequent__TOP__8___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt 
                    = ((3U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt))
                        ? 0U : (3U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt))));
            }
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__sel_local 
                = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)
                    ? 0U : (0x0000000fU & ((IData)(1U) 
                                           << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt))));
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt 
            = __Vinline__nba_sequent__TOP__8___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt;
    }
    if ((0x0000000000000402ULL & vlSelfRef.__VnbaTriggered[0U])) {
        __Vinline__nba_sequent__TOP__9___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt 
            = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt;
        if (vlSelfRef.rst) {
            __Vinline__nba_sequent__TOP__9___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__sel_local = 0U;
        } else {
            if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)))) {
                __Vinline__nba_sequent__TOP__9___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt 
                    = ((3U == (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt))
                        ? 0U : (3U & ((IData)(1U) + (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt))));
            }
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__sel_local 
                = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)
                    ? 0U : (0x0000000fU & ((IData)(1U) 
                                           << (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt))));
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt 
            = __Vinline__nba_sequent__TOP__9___Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt;
    }
    if ((4ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source)))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en = 1U;
        }
    }
    if ((8ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source)))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en = 1U;
        }
    }
    if ((0x0000000000003000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x000000000000a000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000000000022000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000000000082000ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ (IData)(vlSelfRef.clk_pwm)))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en 
                = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en;
        }
    }
    if ((0x0000000000000030ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                      >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_2))))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en 
                = (1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)));
        }
    }
    if ((0x0000000000000050ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if ((1U & (~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                      >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_3))))) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en 
                = (1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)));
        }
    }
    if ((3ULL & vlSelfRef.__VnbaTriggered[0U])) {
        Vlng___024root___nba_sequent__TOP__18(vlSelf);
    }
    if ((0x0000000000000802ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en 
            = (IData)(((~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync) 
                           >> 1U)) & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync) 
                                      >> 1U)));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en 
            = (IData)(((~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync) 
                           >> 1U)) & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync) 
                                      >> 1U)));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en 
            = (IData)(((~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync) 
                           >> 1U)) & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync) 
                                      >> 1U)));
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en 
            = (IData)(((~ ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync) 
                           >> 1U)) & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync) 
                                      >> 1U)));
        if (vlSelfRef.rst) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg = 0U;
        } else {
            if (((1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync) 
                        >> 2U)) != (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                          >> 1U)))) {
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                    = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U];
            }
            if (((1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync) 
                        >> 2U)) != (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                          >> 1U)))) {
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                    = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U];
            }
            if (((1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync) 
                        >> 2U)) != (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                          >> 1U)))) {
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                    = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U];
            }
            if (((1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync) 
                        >> 2U)) != (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync) 
                                          >> 1U)))) {
                vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg 
                    = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U];
            }
        }
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync 
            = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync 
            = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync 
            = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync;
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync 
            = vlSelfRef.__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync;
    }
    if ((0x0000000000000783ULL & vlSelfRef.__VnbaTriggered[0U])) {
        Vlng___024root___nba_comb__TOP__0(vlSelf);
    }
    if ((7ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk 
            = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en) 
               & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source));
    }
    if ((0x000000000000000bULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk 
            = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en) 
               & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source));
    }
    if ((0x0000000000004802ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm0 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000000000010802ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm1 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000000000040802ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm2 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((0x0000000000100802ULL & vlSelfRef.__VnbaTriggered[0U])) {
        vlSelfRef.pwm3 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                          & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en));
    }
    if ((3ULL & vlSelfRef.__VnbaTriggered[0U])) {
        if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] = 0U;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] = 0U;
        }
        if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] 
                = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4;
        }
        if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] 
                = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5;
        }
        if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] 
                = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6;
        }
        if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] 
                = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7;
        }
        if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[0U] 
                = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8;
        }
        if (vlSelfRef.__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9) {
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[1U] 
                = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[2U] 
                = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v10;
            vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[3U] 
                = vlSelfRef.__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v11;
        }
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
            VL_FATAL_MT("asic_cosim_wrapper.v", 3, "", "DIDNOTCONVERGE: Input combinational region did not converge after '--converge-limit' of 10000 tries");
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
            VL_FATAL_MT("asic_cosim_wrapper.v", 3, "", "DIDNOTCONVERGE: NBA region did not converge after '--converge-limit' of 10000 tries");
        }
        __VnbaIterCount = ((IData)(1U) + __VnbaIterCount);
        vlSelfRef.__VactIterCount = 0U;
        do {
            if (VL_UNLIKELY(((0x00002710U < vlSelfRef.__VactIterCount)))) {
#ifdef VL_DEBUG
                Vlng___024root___dump_triggers__act(vlSelfRef.__VactTriggered, "act"s);
#endif
                VL_FATAL_MT("asic_cosim_wrapper.v", 3, "", "DIDNOTCONVERGE: Active region did not converge after '--converge-limit' of 10000 tries");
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
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u2_b4 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u2_b4");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u2_b5 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u2_b5");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u2_b6 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u2_b6");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u2_b7 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u2_b7");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u2_b8 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u2_b8");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u2_b9 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u2_b9");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u2_b10 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u2_b10");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u2_b11 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u2_b11");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u1_b4 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u1_b4");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u1_b5 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u1_b5");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u1_b6 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u1_b6");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u1_b7 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u1_b7");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u1_b8 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u1_b8");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u1_b9 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u1_b9");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u1_b10 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u1_b10");
    }
    if (VL_UNLIKELY(((vlSelfRef.p_adc_u1_b11 & 0xfeU)))) {
        Verilated::overWidthError("p_adc_u1_b11");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u2_b4 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u2_b4");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u2_b5 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u2_b5");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u2_b6 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u2_b6");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u2_b7 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u2_b7");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u2_b8 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u2_b8");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u2_b9 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u2_b9");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u2_b10 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u2_b10");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u2_b11 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u2_b11");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u1_b4 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u1_b4");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u1_b5 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u1_b5");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u1_b6 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u1_b6");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u1_b7 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u1_b7");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u1_b8 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u1_b8");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u1_b9 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u1_b9");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u1_b10 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u1_b10");
    }
    if (VL_UNLIKELY(((vlSelfRef.t_adc_u1_b11 & 0xfeU)))) {
        Verilated::overWidthError("t_adc_u1_b11");
    }
}
#endif  // VL_DEBUG
