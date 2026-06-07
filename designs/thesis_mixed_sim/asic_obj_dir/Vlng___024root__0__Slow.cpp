// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vlng.h for the primary calling header

#include "Vlng__pch.h"

VL_ATTR_COLD void Vlng___024root___eval_static(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_static\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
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
    vlSelfRef.__Vtrigprevexpr_hbec0357f__1 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en) 
                                              & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source));
    vlSelfRef.__Vtrigprevexpr_h1dcaebf9__1 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en) 
                                              & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source));
    vlSelfRef.__Vtrigprevexpr___TOP__clk_pwm__0 = vlSelfRef.clk_pwm;
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h7a502bc0__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_hb61e8fe8__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h106d67de__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h2a3a5e19__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en));
}

VL_ATTR_COLD void Vlng___024root___eval_initial(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_initial\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

VL_ATTR_COLD void Vlng___024root___eval_final(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_final\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vlng___024root___dump_triggers__stl(const VlUnpacked<QData/*63:0*/, 1> &triggers, const std::string &tag);
#endif  // VL_DEBUG
VL_ATTR_COLD bool Vlng___024root___eval_phase__stl(Vlng___024root* vlSelf);

VL_ATTR_COLD void Vlng___024root___eval_settle(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_settle\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    IData/*31:0*/ __VstlIterCount;
    // Body
    __VstlIterCount = 0U;
    vlSelfRef.__VstlFirstIteration = 1U;
    do {
        if (VL_UNLIKELY(((0x00002710U < __VstlIterCount)))) {
#ifdef VL_DEBUG
            Vlng___024root___dump_triggers__stl(vlSelfRef.__VstlTriggered, "stl"s);
#endif
            VL_FATAL_MT("asic_cosim_wrapper.v", 3, "", "DIDNOTCONVERGE: Settle region did not converge after '--converge-limit' of 10000 tries");
        }
        __VstlIterCount = ((IData)(1U) + __VstlIterCount);
        vlSelfRef.__VstlPhaseResult = Vlng___024root___eval_phase__stl(vlSelf);
        vlSelfRef.__VstlFirstIteration = 0U;
    } while (vlSelfRef.__VstlPhaseResult);
}

VL_ATTR_COLD void Vlng___024root___eval_triggers_vec__stl(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_triggers_vec__stl\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VstlTriggered[0U] = ((0xfffffffffffffffeULL 
                                      & vlSelfRef.__VstlTriggered[0U]) 
                                     | (IData)((IData)(vlSelfRef.__VstlFirstIteration)));
}

VL_ATTR_COLD bool Vlng___024root___trigger_anySet__stl(const VlUnpacked<QData/*63:0*/, 1> &in);

#ifdef VL_DEBUG
VL_ATTR_COLD void Vlng___024root___dump_triggers__stl(const VlUnpacked<QData/*63:0*/, 1> &triggers, const std::string &tag) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___dump_triggers__stl\n"); );
    // Body
    if ((1U & (~ (IData)(Vlng___024root___trigger_anySet__stl(triggers))))) {
        VL_DBG_MSGS("         No '" + tag + "' region triggers active\n");
    }
    if ((1U & (IData)(triggers[0U]))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 0 is active: Internal 'stl' trigger - first iteration\n");
    }
}
#endif  // VL_DEBUG

VL_ATTR_COLD bool Vlng___024root___trigger_anySet__stl(const VlUnpacked<QData/*63:0*/, 1> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___trigger_anySet__stl\n"); );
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

VL_ATTR_COLD void Vlng___024root___stl_sequent__TOP__0(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___stl_sequent__TOP__0\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    SData/*15:0*/ asic_cosim_wrapper__DOT__sensor_sel;
    asic_cosim_wrapper__DOT__sensor_sel = 0;
    // Body
    vlSelfRef.mode = vlSelfRef.asic_cosim_wrapper__DOT__mode_reg;
    vlSelfRef.mode_bar = (1U & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__mode_reg)));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask 
        = (0x0000000fU & (((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank)
                            ? 0x0cU : 3U) | (- (IData)(
                                                       (1U 
                                                        & (~ (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)))))));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source 
        = (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                 >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_2)));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source 
        = (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                 >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_3)));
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
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source 
        = (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                 >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_0)));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source 
        = (1U & ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps) 
                 >> (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_1)));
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
    vlSelfRef.pwm0 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm1 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm2 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm3 = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk 
        = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en) 
           & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source));
    vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk 
        = ((IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en) 
           & (IData)(vlSelfRef.asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source));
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

VL_ATTR_COLD void Vlng___024root___eval_stl(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_stl\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1ULL & vlSelfRef.__VstlTriggered[0U])) {
        Vlng___024root___stl_sequent__TOP__0(vlSelf);
    }
}

VL_ATTR_COLD bool Vlng___024root___eval_phase__stl(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___eval_phase__stl\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ __VstlExecute;
    // Body
    Vlng___024root___eval_triggers_vec__stl(vlSelf);
#ifdef VL_DEBUG
    if (VL_UNLIKELY(vlSymsp->_vm_contextp__->debug())) {
        Vlng___024root___dump_triggers__stl(vlSelfRef.__VstlTriggered, "stl"s);
    }
#endif
    __VstlExecute = Vlng___024root___trigger_anySet__stl(vlSelfRef.__VstlTriggered);
    if (__VstlExecute) {
        Vlng___024root___eval_stl(vlSelf);
    }
    return (__VstlExecute);
}

bool Vlng___024root___trigger_anySet__ico(const VlUnpacked<QData/*63:0*/, 1> &in);

#ifdef VL_DEBUG
VL_ATTR_COLD void Vlng___024root___dump_triggers__ico(const VlUnpacked<QData/*63:0*/, 1> &triggers, const std::string &tag) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___dump_triggers__ico\n"); );
    // Body
    if ((1U & (~ (IData)(Vlng___024root___trigger_anySet__ico(triggers))))) {
        VL_DBG_MSGS("         No '" + tag + "' region triggers active\n");
    }
    if ((1U & (IData)(triggers[0U]))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 0 is active: Internal 'ico' trigger - first iteration\n");
    }
}
#endif  // VL_DEBUG

bool Vlng___024root___trigger_anySet__act(const VlUnpacked<QData/*63:0*/, 1> &in);

#ifdef VL_DEBUG
VL_ATTR_COLD void Vlng___024root___dump_triggers__act(const VlUnpacked<QData/*63:0*/, 1> &triggers, const std::string &tag) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___dump_triggers__act\n"); );
    // Body
    if ((1U & (~ (IData)(Vlng___024root___trigger_anySet__act(triggers))))) {
        VL_DBG_MSGS("         No '" + tag + "' region triggers active\n");
    }
    if ((1U & (IData)(triggers[0U]))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 0 is active: @(posedge clk)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 1U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 1 is active: @(posedge rst)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 2U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 2 is active: @( asic_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[0].clk_source)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 3U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 3 is active: @( asic_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[1].clk_source)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 4U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 4 is active: @( asic_cosim_wrapper.u_asic.mode_out_w)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 5U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 5 is active: @( asic_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[2].clk_source)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 6U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 6 is active: @( asic_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[3].clk_source)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 7U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 7 is active: @(posedge asic_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[0].gated_f_clk)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 8U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 8 is active: @(posedge asic_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[1].gated_f_clk)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 9U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 9 is active: @(posedge (asic_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[2].latch_en & asic_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[2].clk_source))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000aU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 10 is active: @(posedge (asic_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[3].latch_en & asic_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[3].clk_source))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000bU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 11 is active: @(posedge clk_pwm)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000cU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 12 is active: @( asic_cosim_wrapper.u_asic.u_actuators.PWM_GEN[0].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000dU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 13 is active: @( clk_pwm)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000eU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 14 is active: @(posedge (clk_pwm & asic_cosim_wrapper.u_asic.u_actuators.PWM_GEN[0].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000fU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 15 is active: @( asic_cosim_wrapper.u_asic.u_actuators.PWM_GEN[1].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000010U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 16 is active: @(posedge (clk_pwm & asic_cosim_wrapper.u_asic.u_actuators.PWM_GEN[1].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000011U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 17 is active: @( asic_cosim_wrapper.u_asic.u_actuators.PWM_GEN[2].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000012U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 18 is active: @(posedge (clk_pwm & asic_cosim_wrapper.u_asic.u_actuators.PWM_GEN[2].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000013U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 19 is active: @( asic_cosim_wrapper.u_asic.u_actuators.PWM_GEN[3].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000014U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 20 is active: @(posedge (clk_pwm & asic_cosim_wrapper.u_asic.u_actuators.PWM_GEN[3].pwm_inst.latch_en))\n");
    }
}
#endif  // VL_DEBUG

VL_ATTR_COLD void Vlng___024root___ctor_var_reset(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___ctor_var_reset\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->clk = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16707436170211756652ull);
    vlSelf->clk_pwm = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10797507692207270672ull);
    vlSelf->rst = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 18209466448985614591ull);
    vlSelf->p_adc_u2_b4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17075930789548710427ull);
    vlSelf->p_adc_u2_b5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1171289418049880589ull);
    vlSelf->p_adc_u2_b6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7515855745713762841ull);
    vlSelf->p_adc_u2_b7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5425298414679859516ull);
    vlSelf->p_adc_u2_b8 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9900801601497598389ull);
    vlSelf->p_adc_u2_b9 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5020329265295208520ull);
    vlSelf->p_adc_u2_b10 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15698788566117410732ull);
    vlSelf->p_adc_u2_b11 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6793030296350689109ull);
    vlSelf->p_adc_u1_b4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7236130145211408987ull);
    vlSelf->p_adc_u1_b5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6759458851663295151ull);
    vlSelf->p_adc_u1_b6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5160450413732843081ull);
    vlSelf->p_adc_u1_b7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16548392886088531542ull);
    vlSelf->p_adc_u1_b8 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8456367632447857773ull);
    vlSelf->p_adc_u1_b9 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12226095365439393657ull);
    vlSelf->p_adc_u1_b10 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17399611982476300461ull);
    vlSelf->p_adc_u1_b11 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10987235476222813999ull);
    vlSelf->t_adc_u2_b4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12737794091196950933ull);
    vlSelf->t_adc_u2_b5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8936119674063393661ull);
    vlSelf->t_adc_u2_b6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8021968011657622703ull);
    vlSelf->t_adc_u2_b7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4085402614251458302ull);
    vlSelf->t_adc_u2_b8 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12497403123609345738ull);
    vlSelf->t_adc_u2_b9 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7835423064490377864ull);
    vlSelf->t_adc_u2_b10 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9810193828519256531ull);
    vlSelf->t_adc_u2_b11 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13748307765498008197ull);
    vlSelf->t_adc_u1_b4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 235247169652099264ull);
    vlSelf->t_adc_u1_b5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4012666811221273734ull);
    vlSelf->t_adc_u1_b6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16981299420339638373ull);
    vlSelf->t_adc_u1_b7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 14946036441216351910ull);
    vlSelf->t_adc_u1_b8 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7205535775230429648ull);
    vlSelf->t_adc_u1_b9 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11872910930491829761ull);
    vlSelf->t_adc_u1_b10 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2495106077114844808ull);
    vlSelf->t_adc_u1_b11 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8428703179678134292ull);
    vlSelf->sel0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2663092770030612839ull);
    vlSelf->sel1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 613982173092132319ull);
    vlSelf->sel2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16464665631336820692ull);
    vlSelf->sel3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 18207770337035383213ull);
    vlSelf->sel4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10259819408355096111ull);
    vlSelf->sel5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6322305408908155721ull);
    vlSelf->sel6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1144585514280324319ull);
    vlSelf->sel7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11821136678438021332ull);
    vlSelf->sel8 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3624642788051213100ull);
    vlSelf->sel9 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 24197163598870613ull);
    vlSelf->sel10 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7137419930330512110ull);
    vlSelf->sel11 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13312901290210034345ull);
    vlSelf->sel12 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15356130696619506155ull);
    vlSelf->sel13 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15828164164137401665ull);
    vlSelf->sel14 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11710227697004728514ull);
    vlSelf->sel15 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17391061725513559557ull);
    vlSelf->mode = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2288075164703132177ull);
    vlSelf->mode_bar = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6106549445868454803ull);
    vlSelf->pwm0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4413929826187852586ull);
    vlSelf->pwm1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5739038373461484090ull);
    vlSelf->pwm2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 18188962871232622336ull);
    vlSelf->pwm3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6326239262471994019ull);
    vlSelf->asic_cosim_wrapper__DOT__cfg_wr = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5104110221287643256ull);
    vlSelf->asic_cosim_wrapper__DOT__lane_sel = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 18357158311342536948ull);
    vlSelf->asic_cosim_wrapper__DOT__f_sel = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 5293690503357416369ull);
    vlSelf->asic_cosim_wrapper__DOT__mode_wr = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7088260670477794039ull);
    vlSelf->asic_cosim_wrapper__DOT__mode_in = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12984904496362815639ull);
    vlSelf->asic_cosim_wrapper__DOT__digital_data = VL_SCOPED_RAND_RESET_I(32, __VscopeHash, 17354557897623768216ull);
    vlSelf->asic_cosim_wrapper__DOT__div_cnt = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 16040746822121349520ull);
    vlSelf->asic_cosim_wrapper__DOT__mode_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15793250413675836668ull);
    vlSelf->asic_cosim_wrapper__DOT__state = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 8935101451238018428ull);
    vlSelf->asic_cosim_wrapper__DOT__cycle_counter = VL_SCOPED_RAND_RESET_I(16, __VscopeHash, 5643770933434448484ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13288785993132318967ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 1379976076894474610ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_0 = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 4716090390727215400ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_1 = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 16831074033544999791ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_2 = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 17705547740369480571ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_3 = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 13758888162715748164ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15185733117456185852ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11805369533483720472ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10396333138426637194ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4952792151727648577ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10002593829094894514ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12867352380418705400ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10500072137270581487ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6224693953359982760ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 18039448263488206162ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15716642339043096266ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__sel_local = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 12212562723768581474ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__sel_local = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 16079521402507915489ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__sel_local = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 8490947377514636820ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__sel_local = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 15393666701007856321ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 3668756936433326463ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 5369512303407763437ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 17024173554451650354ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 13112896437096096488ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 13969891905121750563ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 7676321427753813115ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 16754653845542325563ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 1233445992361599199ull);
    for (int __Vi0 = 0; __Vi0 < 4; ++__Vi0) {
        vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[__Vi0] = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 11180533535687184060ull);
    }
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16566354430278634172ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12219866237823763547ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 7189927355987680656ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 17664394874380571864ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 18259427750655968646ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 460472572573738237ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 11876755950792564768ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 14545393990479457843ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 11050689997058141528ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16105718831909800893ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3092562796879015791ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4305151459793239448ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 10214287711378839929ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 15570633118777246307ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 9330034947941859224ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 17397686929208698458ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 11608202512562482910ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 12257007760735569868ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 36037226443709600ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6061552570214660971ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9133870628957065811ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 13857937855481793517ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 9314256864597112125ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 18058562583106087091ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 12676600135154202979ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 1487348056598988178ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 7054130942101902497ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8126703129523850978ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8631188755970145934ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9095536970914839946ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 358451769520843923ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 16596740863788590246ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 7279633524670186405ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 7751642206428040161ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 10304933058236202618ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 17049811175486455546ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 18047687346246960777ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12059252239788853715ull);
    vlSelf->asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17393861222131160175ull);
    vlSelf->__Vdly__asic_cosim_wrapper__DOT__state = 0;
    vlSelf->__Vdly__asic_cosim_wrapper__DOT__cycle_counter = 0;
    vlSelf->__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps = 0;
    vlSelf->__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle = 0;
    vlSelf->__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0 = 0;
    vlSelf->__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4 = 0;
    vlSelf->__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4 = 0;
    vlSelf->__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5 = 0;
    vlSelf->__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5 = 0;
    vlSelf->__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6 = 0;
    vlSelf->__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6 = 0;
    vlSelf->__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7 = 0;
    vlSelf->__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7 = 0;
    vlSelf->__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8 = 0;
    vlSelf->__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8 = 0;
    vlSelf->__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9 = 0;
    vlSelf->__VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9 = 0;
    vlSelf->__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v10 = 0;
    vlSelf->__VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v11 = 0;
    for (int __Vi0 = 0; __Vi0 < 1; ++__Vi0) {
        vlSelf->__VstlTriggered[__Vi0] = 0;
    }
    for (int __Vi0 = 0; __Vi0 < 1; ++__Vi0) {
        vlSelf->__VicoTriggered[__Vi0] = 0;
    }
    for (int __Vi0 = 0; __Vi0 < 1; ++__Vi0) {
        vlSelf->__VactTriggered[__Vi0] = 0;
    }
    vlSelf->__Vtrigprevexpr___TOP__clk__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__rst__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk__0 = 0;
    vlSelf->__Vtrigprevexpr_hbec0357f__1 = 0;
    vlSelf->__Vtrigprevexpr_h1dcaebf9__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__clk_pwm__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h7a502bc0__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_hb61e8fe8__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h106d67de__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h2a3a5e19__1 = 0;
    vlSelf->__VactDidInit = 0;
    for (int __Vi0 = 0; __Vi0 < 1; ++__Vi0) {
        vlSelf->__VnbaTriggered[__Vi0] = 0;
    }
}
