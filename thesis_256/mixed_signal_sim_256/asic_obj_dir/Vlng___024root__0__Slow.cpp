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
    vlSelfRef.__Vtrigprevexpr_h2883acc9__1 = (0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w));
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
    vlSelfRef.__Vtrigprevexpr_h81c881a6__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h4e342850__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h8b885a3b__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h8a12b5f1__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h3485a39a__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_hc7ec8834__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_hf5e4bc73__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h4eae4c9f__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h7d667aab__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_hc054d67b__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h725fc1a7__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h4a230ccb__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h645ec923__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h986a4823__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h906531eb__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__latch_en));
    vlSelfRef.__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en__0 
        = vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en;
    vlSelfRef.__Vtrigprevexpr_h9043a609__1 = ((IData)(vlSelfRef.clk_pwm) 
                                              & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__latch_en));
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
            VL_FATAL_MT("asic_256_cosim_wrapper.v", 9, "", "DIDNOTCONVERGE: Settle region did not converge after '--converge-limit' of 10000 tries");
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

extern const VlUnpacked<SData/*15:0*/, 32> Vlng__ConstPool__TABLE_h5f80cd2b_0;

VL_ATTR_COLD void Vlng___024root___stl_sequent__TOP__0(Vlng___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vlng___024root___stl_sequent__TOP__0\n"); );
    Vlng__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*4:0*/ __Vtableidx1;
    __Vtableidx1 = 0;
    // Body
    vlSelfRef.mode0 = (1U & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__mode_reg));
    vlSelfRef.mode1 = (1U & ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__mode_reg) 
                             >> 1U));
    __Vtableidx1 = (((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank) 
                     << 2U) | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w));
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask 
        = Vlng__ConstPool__TABLE_h5f80cd2b_0[__Vtableidx1];
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active 
        = ((0U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)) 
           | (1U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)));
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
    vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active 
        = ((2U == (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w)) 
           | (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active));
    vlSelfRef.pwm0 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm1 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm2 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm3 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm4 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm5 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm6 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm7 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm8 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm9 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                      & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm10 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm11 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm12 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm13 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm14 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en));
    vlSelfRef.pwm15 = ((IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_out_reg) 
                       & (IData)(vlSelfRef.asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en));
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
        VL_DBG_MSGS("         '" + tag + "' region trigger index 2 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'h0])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 3U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 3 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'h1])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 4U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 4 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[2].lane_active)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 5U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 5 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'h2])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 6U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 6 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'h3])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 7U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 7 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.CLK_GATE[4].lane_active)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 8U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 8 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'h4])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 9U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 9 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'h5])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000aU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 10 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'h6])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000bU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 11 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'h7])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000cU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 12 is active: @( (2'h0 == asic_256_cosim_wrapper.u_asic.mode_out_w))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000dU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 13 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'h8])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000eU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 14 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'h9])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000000fU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 15 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'ha])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000010U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 16 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'hb])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000011U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 17 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'hc])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000012U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 18 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'hd])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000013U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 19 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'he])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000014U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 20 is active: @( asic_256_cosim_wrapper.u_asic.u_ctrl.clk_taps[(asic_256_cosim_wrapper.u_asic.u_ctrl.sel_reg[4'hf])+:1])\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000015U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 21 is active: @(posedge clk_pwm)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000016U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 22 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[0].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000017U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 23 is active: @( clk_pwm)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000018U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 24 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[0].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000019U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 25 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[1].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000001aU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 26 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[1].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000001bU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 27 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[2].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000001cU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 28 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[2].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000001dU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 29 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[3].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000001eU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 30 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[3].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000001fU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 31 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[4].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000020U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 32 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[4].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000021U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 33 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[5].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000022U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 34 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[5].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000023U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 35 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[6].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000024U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 36 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[6].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000025U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 37 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[7].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000026U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 38 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[7].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000027U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 39 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[8].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000028U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 40 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[8].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000029U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 41 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[9].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000002aU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 42 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[9].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000002bU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 43 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[10].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000002cU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 44 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[10].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000002dU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 45 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[11].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000002eU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 46 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[11].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x0000002fU)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 47 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[12].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000030U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 48 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[12].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000031U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 49 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[13].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000032U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 50 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[13].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000033U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 51 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[14].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000034U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 52 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[14].pwm_inst.latch_en))\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000035U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 53 is active: @( asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[15].pwm_inst.clk_en)\n");
    }
    if ((1U & (IData)((triggers[0U] >> 0x00000036U)))) {
        VL_DBG_MSGS("         '" + tag + "' region trigger index 54 is active: @(posedge (clk_pwm & asic_256_cosim_wrapper.u_asic.u_actuators.PWM_GEN[15].pwm_inst.latch_en))\n");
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
    vlSelf->p_adc_b4_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17305188263602763210ull);
    vlSelf->p_adc_b5_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3648267947837530737ull);
    vlSelf->p_adc_b6_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6287105455955257159ull);
    vlSelf->p_adc_b7_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 14498362068205121470ull);
    vlSelf->p_adc_b8_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13696926104587465281ull);
    vlSelf->p_adc_b9_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2069621001892078182ull);
    vlSelf->p_adc_b10_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8577464751483437827ull);
    vlSelf->p_adc_b11_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4721570060420567326ull);
    vlSelf->p_adc_b4_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7880462325529799755ull);
    vlSelf->p_adc_b5_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4495968099508742983ull);
    vlSelf->p_adc_b6_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1265049734646334782ull);
    vlSelf->p_adc_b7_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1342841011576641911ull);
    vlSelf->p_adc_b8_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3727971162255523774ull);
    vlSelf->p_adc_b9_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9181501644545336273ull);
    vlSelf->p_adc_b10_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5643517234425602407ull);
    vlSelf->p_adc_b11_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5975534501004745274ull);
    vlSelf->p_adc_b4_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13173169480530010348ull);
    vlSelf->p_adc_b5_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11547269414943343913ull);
    vlSelf->p_adc_b6_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7687774170868240409ull);
    vlSelf->p_adc_b7_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15856439188180050007ull);
    vlSelf->p_adc_b8_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15491064983379359035ull);
    vlSelf->p_adc_b9_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11980643753530858762ull);
    vlSelf->p_adc_b10_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3340439907133820719ull);
    vlSelf->p_adc_b11_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3270505247162525066ull);
    vlSelf->p_adc_b4_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 14593299530902533872ull);
    vlSelf->p_adc_b5_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10779599391209775029ull);
    vlSelf->p_adc_b6_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9540742895846362395ull);
    vlSelf->p_adc_b7_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13937053521898969212ull);
    vlSelf->p_adc_b8_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 18099098241776818545ull);
    vlSelf->p_adc_b9_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5198254925495531439ull);
    vlSelf->p_adc_b10_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10607674174754952863ull);
    vlSelf->p_adc_b11_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1181808754993105172ull);
    vlSelf->p_adc_b4_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11708953162560080184ull);
    vlSelf->p_adc_b5_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4552104545279823418ull);
    vlSelf->p_adc_b6_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8667089410339933899ull);
    vlSelf->p_adc_b7_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11449415495250867740ull);
    vlSelf->p_adc_b8_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16612783986562474626ull);
    vlSelf->p_adc_b9_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8174483590206008776ull);
    vlSelf->p_adc_b10_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5402218513267882321ull);
    vlSelf->p_adc_b11_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 18299773942066477295ull);
    vlSelf->p_adc_b4_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4676360294637538283ull);
    vlSelf->p_adc_b5_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8369501241716841ull);
    vlSelf->p_adc_b6_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4135051666382463030ull);
    vlSelf->p_adc_b7_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11173247586787704093ull);
    vlSelf->p_adc_b8_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4507836565644355055ull);
    vlSelf->p_adc_b9_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 301445991675887579ull);
    vlSelf->p_adc_b10_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9650678785130201639ull);
    vlSelf->p_adc_b11_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 783107371946489901ull);
    vlSelf->p_adc_b4_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12962785767054411738ull);
    vlSelf->p_adc_b5_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 14188609931895784584ull);
    vlSelf->p_adc_b6_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6743084924780057190ull);
    vlSelf->p_adc_b7_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3674130413825541592ull);
    vlSelf->p_adc_b8_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6946593567585110914ull);
    vlSelf->p_adc_b9_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8864360511868723112ull);
    vlSelf->p_adc_b10_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2232910118277807158ull);
    vlSelf->p_adc_b11_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8528686428809203482ull);
    vlSelf->p_adc_b4_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13124474928394391800ull);
    vlSelf->p_adc_b5_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2110379267500782740ull);
    vlSelf->p_adc_b6_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2069971818807963681ull);
    vlSelf->p_adc_b7_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11439191798348866297ull);
    vlSelf->p_adc_b8_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8703791992951988335ull);
    vlSelf->p_adc_b9_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6524010411324170479ull);
    vlSelf->p_adc_b10_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13829131705555521336ull);
    vlSelf->p_adc_b11_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3127968490370750439ull);
    vlSelf->t_adc_b4_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1480648804160838587ull);
    vlSelf->t_adc_b5_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3241138759623549600ull);
    vlSelf->t_adc_b6_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5555659535431548221ull);
    vlSelf->t_adc_b7_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9005808794608146934ull);
    vlSelf->t_adc_b8_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1493634900239828132ull);
    vlSelf->t_adc_b9_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5662024962970161720ull);
    vlSelf->t_adc_b10_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4397144902542287779ull);
    vlSelf->t_adc_b11_0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16133867191867794546ull);
    vlSelf->t_adc_b4_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3936983427723306557ull);
    vlSelf->t_adc_b5_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 14451783735055737412ull);
    vlSelf->t_adc_b6_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4210661359431128653ull);
    vlSelf->t_adc_b7_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1709385177484899585ull);
    vlSelf->t_adc_b8_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1404109337433675181ull);
    vlSelf->t_adc_b9_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11443739411063250180ull);
    vlSelf->t_adc_b10_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7085399911535705490ull);
    vlSelf->t_adc_b11_1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17063944695457177559ull);
    vlSelf->t_adc_b4_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4313381596357095574ull);
    vlSelf->t_adc_b5_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 863897457482036517ull);
    vlSelf->t_adc_b6_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5204794489169448943ull);
    vlSelf->t_adc_b7_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2126204246130051318ull);
    vlSelf->t_adc_b8_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11507114403175221108ull);
    vlSelf->t_adc_b9_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2888132551700623360ull);
    vlSelf->t_adc_b10_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6619989944497650876ull);
    vlSelf->t_adc_b11_2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7585574303139684993ull);
    vlSelf->t_adc_b4_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13952830632897533943ull);
    vlSelf->t_adc_b5_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10417966296834462540ull);
    vlSelf->t_adc_b6_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13775682157718909395ull);
    vlSelf->t_adc_b7_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10255524215831464415ull);
    vlSelf->t_adc_b8_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1021898180629418438ull);
    vlSelf->t_adc_b9_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17871131918391846440ull);
    vlSelf->t_adc_b10_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 14246415150271569086ull);
    vlSelf->t_adc_b11_3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2001444216121391741ull);
    vlSelf->t_adc_b4_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4743647012179302702ull);
    vlSelf->t_adc_b5_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8814191361421128450ull);
    vlSelf->t_adc_b6_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6825487119972333437ull);
    vlSelf->t_adc_b7_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4215314996614611968ull);
    vlSelf->t_adc_b8_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11290666449589457838ull);
    vlSelf->t_adc_b9_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8608289594968636621ull);
    vlSelf->t_adc_b10_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5784634653450597431ull);
    vlSelf->t_adc_b11_4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6919566158353130941ull);
    vlSelf->t_adc_b4_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15556156740564192201ull);
    vlSelf->t_adc_b5_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8033636413086382929ull);
    vlSelf->t_adc_b6_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 532105585029895504ull);
    vlSelf->t_adc_b7_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11318021343712028967ull);
    vlSelf->t_adc_b8_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12462550051654157235ull);
    vlSelf->t_adc_b9_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11622918225109227324ull);
    vlSelf->t_adc_b10_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5765244799017966831ull);
    vlSelf->t_adc_b11_5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9946338519605594664ull);
    vlSelf->t_adc_b4_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4939590773331140580ull);
    vlSelf->t_adc_b5_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 18285413542850774558ull);
    vlSelf->t_adc_b6_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16306611858991338908ull);
    vlSelf->t_adc_b7_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5528016164382675431ull);
    vlSelf->t_adc_b8_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3979396759852396329ull);
    vlSelf->t_adc_b9_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6841149894925063883ull);
    vlSelf->t_adc_b10_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10706996108189294739ull);
    vlSelf->t_adc_b11_6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4058747819915690749ull);
    vlSelf->t_adc_b4_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 18078360974027363524ull);
    vlSelf->t_adc_b5_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6178677923812659886ull);
    vlSelf->t_adc_b6_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15632782157141626223ull);
    vlSelf->t_adc_b7_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8566216334946359739ull);
    vlSelf->t_adc_b8_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11353652196134303743ull);
    vlSelf->t_adc_b9_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6814175342090762766ull);
    vlSelf->t_adc_b10_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5267192649743912964ull);
    vlSelf->t_adc_b11_7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1649733808684108109ull);
    vlSelf->mode0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 14566987527714627907ull);
    vlSelf->mode1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12332153645667792278ull);
    vlSelf->pwm0 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4413929826187852586ull);
    vlSelf->pwm1 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5739038373461484090ull);
    vlSelf->pwm2 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 18188962871232622336ull);
    vlSelf->pwm3 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6326239262471994019ull);
    vlSelf->pwm4 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10894386602730073596ull);
    vlSelf->pwm5 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1654528233807169161ull);
    vlSelf->pwm6 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17853235582414517476ull);
    vlSelf->pwm7 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2241729122817686802ull);
    vlSelf->pwm8 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 438228372401880507ull);
    vlSelf->pwm9 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1318800944989129333ull);
    vlSelf->pwm10 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2601207252762270657ull);
    vlSelf->pwm11 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17681262713255241599ull);
    vlSelf->pwm12 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13196501948963107949ull);
    vlSelf->pwm13 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4126365443385074032ull);
    vlSelf->pwm14 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 591884711630934446ull);
    vlSelf->pwm15 = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9968492279762317089ull);
    vlSelf->asic_256_cosim_wrapper__DOT__cfg_wr = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17450313142615556687ull);
    vlSelf->asic_256_cosim_wrapper__DOT__lane_sel = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 13442724218581469912ull);
    vlSelf->asic_256_cosim_wrapper__DOT__f_sel = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 11873019423322405257ull);
    vlSelf->asic_256_cosim_wrapper__DOT__mode_wr = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7738105017047418395ull);
    vlSelf->asic_256_cosim_wrapper__DOT__mode_in = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 16708725965680372332ull);
    vlSelf->asic_256_cosim_wrapper__DOT__mode_reg = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 6288273177171828503ull);
    VL_SCOPED_RAND_RESET_W(128, vlSelf->asic_256_cosim_wrapper__DOT__digital_data, __VscopeHash, 14305163881830342037ull);
    vlSelf->asic_256_cosim_wrapper__DOT__div_cnt = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 8461681988416987365ull);
    vlSelf->asic_256_cosim_wrapper__DOT__state = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 2620863312946674836ull);
    vlSelf->asic_256_cosim_wrapper__DOT__cycle_counter = VL_SCOPED_RAND_RESET_I(16, __VscopeHash, 4244579082979617505ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__mode_out_w = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 17784108129818163242ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps = VL_SCOPED_RAND_RESET_I(16, __VscopeHash, 2819331916461266078ull);
    for (int __Vi0 = 0; __Vi0 < 16; ++__Vi0) {
        vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg[__Vi0] = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 15849337183152689709ull);
    }
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4327579951051967311ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3716374332513349556ull);
    for (int __Vi0 = 0; __Vi0 < 16; ++__Vi0) {
        vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles[__Vi0] = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 2155261387271975130ull);
    }
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6431418974479960499ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 11038726260061533857ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask = VL_SCOPED_RAND_RESET_I(16, __VscopeHash, 8185446216313279805ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 633876872073661427ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 9773294773848295333ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 3891986297518949255ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 602017309340634312ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 6599584130985351610ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 5871820877949461717ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15489102595782103148ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 14200033821258929300ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12184829732641271225ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 16658646488879581010ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 9448583569074351908ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 14588606182859775856ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 13520212880302250509ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 3827335302003978225ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 4179016841563904277ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4133679658942317166ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12889670596674562335ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15184979862990943950ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 114083886118135533ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 17065164157985263564ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 6107822334035068443ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 14627639161112307148ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 3015441664038639598ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 12259092037223554322ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4000298087774704248ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12756244985272740809ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2931784358031486319ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 12802931783091393795ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 12585304930162053980ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 15296669047198448653ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 9796975094943457782ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 6691882849913847177ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 5082744706207449733ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 894896830613947141ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6140260041581867814ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16902510692212427863ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 9883175598254572495ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 12951491359864038563ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 14398247143232395489ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 862438771041735805ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 6192515989388388742ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 14524771321507036202ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 14517085590584339719ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4334744273122807010ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15041570001209200928ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 14643452573186832100ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 14999601277293269209ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 8304909100307067169ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 365174508151094607ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 17174685411318274665ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 3009915393898941816ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13633414989929379066ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7508942316232680983ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2932771687579611257ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 7510898254128381532ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 4575902749480509294ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 11601970617210024598ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 17827529717678465542ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 16394113158307964599ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 18388277930869379263ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12050451768559503803ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11597581545595445016ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10417758633391154623ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 4134351849947637250ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 4726074110209747703ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 17412920458662096116ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 18224483334789217115ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 7764586103045161168ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 12051903002391195686ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16816979534541426913ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 9559989429061573207ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7552882258475441131ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 11114913797933244889ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 11282545402503753516ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 4670406717177429042ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 2256810482622468015ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 3446781334308776647ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 14753741188715606722ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4192774686726359080ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4874494851411796234ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15386826726434560742ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 9351133677087748443ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 18134546172523277905ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 13730170922229622544ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 7615841182695064326ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 14712450742132776697ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 6459854421960907706ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 15220648347374579557ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 4214349634931718149ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 14041408551916554468ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 14896443451013880533ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 18327965479281618341ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 16466473527560153435ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 9024806127072625748ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 9048530841964636098ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 6659601134014467117ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 3574761465048117557ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13152312108875617412ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10031296465861045592ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 16431935515626697024ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 16458047888376323809ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 16114575220893482249ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 15277967406110917717ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 17582735736937503422ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 3117285775074084021ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 2138672668139137486ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16706046205147199286ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6158942331178864452ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 15044491196896179483ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 8407606212446794490ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 7508271718435402070ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 14317006346067615929ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 13625207594209521398ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 12713553030795238060ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10417558983168714983ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13500382798365358262ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5620147656998004770ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 11889008354139556180ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 15586770595405252388ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 9596859723110149448ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 11629919309832566562ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 7783472899809168169ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 16532220471398969501ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 17924439716546288066ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8432596429727190467ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 13477920577261984797ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 18049699164968140343ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 8275681692945882790ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 13230745205352546089ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 8215335337910536553ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 4808296105711434894ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 2900224759912423306ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1524058825251119880ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11768653345423646917ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 10709774187724323065ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_duty = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 12825333105398722347ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_counter = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 1725087201294086951ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 11321313950433916839ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__duty_sync_reg = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 4648225257799719086ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__freeze_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 12020427630809457853ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__active_sync = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 15982097199303523536ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6432849526964451292ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__latch_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8877509283122384821ull);
    vlSelf->asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__pwm_out_reg = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12331971705572187091ull);
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__state = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__cycle_counter = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__Vdly__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__toggle_sync = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v0 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v1 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v1 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v2 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v3 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v3 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v4 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v5 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v5 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v6 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v7 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v7 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v8 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v9 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v9 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v10 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v11 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v11 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v12 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v13 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v13 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v14 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v15 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v15 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v16 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v17 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v17 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v18 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v19 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v19 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v20 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v21 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v21 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v22 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v23 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v23 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v24 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v25 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v25 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v26 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v27 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v27 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v28 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v29 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v29 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v30 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v31 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg__v31 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v16 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v16 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v17 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v17 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v18 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v18 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v19 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v19 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v20 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v20 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v21 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v21 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v22 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v22 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v23 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v23 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v24 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v24 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v25 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v25 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v26 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v26 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v27 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v27 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v28 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v28 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v29 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v29 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v30 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v30 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v31 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v31 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v32 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v32 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v33 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v33 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v34 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v35 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v36 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v36 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v37 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v37 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v38 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v39 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v40 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v40 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v41 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v41 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v42 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v43 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v44 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v44 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v45 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v45 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v46 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v47 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v48 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v48 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v49 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v49 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v50 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v51 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v52 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v53 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v54 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v55 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v56 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v56 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v57 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v57 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v58 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v59 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v60 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v61 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v62 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v63 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v64 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v64 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v65 = 0;
    vlSelf->__VdlySet__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v65 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v66 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v67 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v68 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v69 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v70 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v71 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v72 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v73 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v74 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v75 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v76 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v77 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v78 = 0;
    vlSelf->__VdlyVal__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v79 = 0;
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
    vlSelf->__Vtrigprevexpr_h0f55b1b2__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f5381fc__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__lane_active__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f53893d__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f53887c__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__4__KET____DOT__lane_active__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f5387bb__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f55b0ff__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f538f2e__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f53836b__0 = 0;
    vlSelf->__Vtrigprevexpr_h2883acc9__1 = 0;
    vlSelf->__Vtrigprevexpr_h0f5383ac__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f5383e2__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f53833b__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f53827e__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f5381bd__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f5382ed__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f55ae0c__0 = 0;
    vlSelf->__Vtrigprevexpr_h0f55ad4d__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__clk_pwm__0 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h81c881a6__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h4e342850__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h8b885a3b__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h8a12b5f1__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__4__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h3485a39a__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__5__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_hc7ec8834__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__6__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_hf5e4bc73__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__7__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h4eae4c9f__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__8__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h7d667aab__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__9__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_hc054d67b__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__10__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h725fc1a7__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__11__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h4a230ccb__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__12__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h645ec923__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__13__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h986a4823__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__14__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h906531eb__1 = 0;
    vlSelf->__Vtrigprevexpr___TOP__asic_256_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__15__KET____DOT__pwm_inst__DOT__clk_en__0 = 0;
    vlSelf->__Vtrigprevexpr_h9043a609__1 = 0;
    vlSelf->__VactDidInit = 0;
    for (int __Vi0 = 0; __Vi0 < 1; ++__Vi0) {
        vlSelf->__VnbaTriggered[__Vi0] = 0;
    }
}
