// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vlng.h for the primary calling header

#ifndef VERILATED_VLNG___024ROOT_H_
#define VERILATED_VLNG___024ROOT_H_  // guard

#include "verilated.h"


class Vlng__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vlng___024root final {
  public:

    // DESIGN SPECIFIC STATE
    // Anonymous structures to workaround compiler member-count bugs
    struct {
        VL_IN8(clk,0,0);
        VL_IN8(clk_pwm,0,0);
        VL_IN8(rst,0,0);
        VL_IN8(p_adc_u2_b4,0,0);
        VL_IN8(p_adc_u2_b5,0,0);
        VL_IN8(p_adc_u2_b6,0,0);
        VL_IN8(p_adc_u2_b7,0,0);
        VL_IN8(p_adc_u2_b8,0,0);
        VL_IN8(p_adc_u2_b9,0,0);
        VL_IN8(p_adc_u2_b10,0,0);
        VL_IN8(p_adc_u2_b11,0,0);
        VL_IN8(p_adc_u1_b4,0,0);
        VL_IN8(p_adc_u1_b5,0,0);
        VL_IN8(p_adc_u1_b6,0,0);
        VL_IN8(p_adc_u1_b7,0,0);
        VL_IN8(p_adc_u1_b8,0,0);
        VL_IN8(p_adc_u1_b9,0,0);
        VL_IN8(p_adc_u1_b10,0,0);
        VL_IN8(p_adc_u1_b11,0,0);
        VL_IN8(t_adc_u2_b4,0,0);
        VL_IN8(t_adc_u2_b5,0,0);
        VL_IN8(t_adc_u2_b6,0,0);
        VL_IN8(t_adc_u2_b7,0,0);
        VL_IN8(t_adc_u2_b8,0,0);
        VL_IN8(t_adc_u2_b9,0,0);
        VL_IN8(t_adc_u2_b10,0,0);
        VL_IN8(t_adc_u2_b11,0,0);
        VL_IN8(t_adc_u1_b4,0,0);
        VL_IN8(t_adc_u1_b5,0,0);
        VL_IN8(t_adc_u1_b6,0,0);
        VL_IN8(t_adc_u1_b7,0,0);
        VL_IN8(t_adc_u1_b8,0,0);
        VL_IN8(t_adc_u1_b9,0,0);
        VL_IN8(t_adc_u1_b10,0,0);
        VL_IN8(t_adc_u1_b11,0,0);
        VL_OUT8(sel0,0,0);
        VL_OUT8(sel1,0,0);
        VL_OUT8(sel2,0,0);
        VL_OUT8(sel3,0,0);
        VL_OUT8(sel4,0,0);
        VL_OUT8(sel5,0,0);
        VL_OUT8(sel6,0,0);
        VL_OUT8(sel7,0,0);
        VL_OUT8(sel8,0,0);
        VL_OUT8(sel9,0,0);
        VL_OUT8(sel10,0,0);
        VL_OUT8(sel11,0,0);
        VL_OUT8(sel12,0,0);
        VL_OUT8(sel13,0,0);
        VL_OUT8(sel14,0,0);
        VL_OUT8(sel15,0,0);
        VL_OUT8(mode,0,0);
        VL_OUT8(mode_bar,0,0);
        VL_OUT8(pwm0,0,0);
        VL_OUT8(pwm1,0,0);
        VL_OUT8(pwm2,0,0);
        VL_OUT8(pwm3,0,0);
        CData/*0:0*/ asic_cosim_wrapper__DOT__cfg_wr;
        CData/*1:0*/ asic_cosim_wrapper__DOT__lane_sel;
        CData/*1:0*/ asic_cosim_wrapper__DOT__f_sel;
        CData/*0:0*/ asic_cosim_wrapper__DOT__mode_wr;
        CData/*0:0*/ asic_cosim_wrapper__DOT__mode_in;
        CData/*3:0*/ asic_cosim_wrapper__DOT__div_cnt;
        CData/*0:0*/ asic_cosim_wrapper__DOT__mode_reg;
    };
    struct {
        CData/*3:0*/ asic_cosim_wrapper__DOT__state;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w;
        CData/*3:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_0;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_1;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_2;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__sel_reg_3;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__latch_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__latch_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__latch_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__latch_en;
        CData/*3:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__sel_local;
        CData/*3:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__sel_local;
        CData/*3:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__sel_local;
        CData/*3:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__sel_local;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__sel_local;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__sel_local;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__0__KET____DOT__U0__DOT__cnt;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__1__KET____DOT__U0__DOT__cnt;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__2__KET____DOT__U0__DOT__cnt;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G0__BRA__3__KET____DOT__U0__DOT__cnt;
        CData/*2:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__0__KET____DOT__U1__DOT__cnt;
        CData/*2:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_sensor__DOT__G1__BRA__1__KET____DOT__U1__DOT__cnt;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__bank;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle;
        CData/*3:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_active_mask;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_duty;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_counter;
        CData/*2:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__freeze_sync;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__active_sync;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__latch_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__pwm_out_reg;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_duty;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_counter;
        CData/*2:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__freeze_sync;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__active_sync;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__latch_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__pwm_out_reg;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_duty;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_counter;
        CData/*2:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__freeze_sync;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__active_sync;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__latch_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__pwm_out_reg;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_duty;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_counter;
        CData/*2:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync;
        CData/*7:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__duty_sync_reg;
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__freeze_sync;
    };
    struct {
        CData/*1:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__active_sync;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__latch_en;
        CData/*0:0*/ asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__pwm_out_reg;
        CData/*3:0*/ __Vdly__asic_cosim_wrapper__DOT__state;
        CData/*3:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__clk_taps;
        CData/*0:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__duty_update_toggle;
        CData/*2:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__toggle_sync;
        CData/*2:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__toggle_sync;
        CData/*2:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__toggle_sync;
        CData/*2:0*/ __Vdly__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__toggle_sync;
        CData/*0:0*/ __VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v0;
        CData/*7:0*/ __VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4;
        CData/*0:0*/ __VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v4;
        CData/*7:0*/ __VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5;
        CData/*0:0*/ __VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v5;
        CData/*7:0*/ __VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6;
        CData/*0:0*/ __VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v6;
        CData/*7:0*/ __VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7;
        CData/*0:0*/ __VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v7;
        CData/*7:0*/ __VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8;
        CData/*0:0*/ __VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v8;
        CData/*7:0*/ __VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9;
        CData/*0:0*/ __VdlySet__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v9;
        CData/*7:0*/ __VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v10;
        CData/*7:0*/ __VdlyVal__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles__v11;
        CData/*0:0*/ __VstlFirstIteration;
        CData/*0:0*/ __VstlPhaseResult;
        CData/*0:0*/ __VicoFirstIteration;
        CData/*0:0*/ __VicoPhaseResult;
        CData/*0:0*/ __Vtrigprevexpr___TOP__clk__0;
        CData/*0:0*/ __Vtrigprevexpr___TOP__rst__0;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__clk_source__0;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__clk_source__0;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__mode_out_w__0;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__2__KET____DOT__clk_source__0;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__3__KET____DOT__clk_source__0;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__0__KET____DOT__gated_f_clk__0;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_ctrl__DOT__CLK_GATE__BRA__1__KET____DOT__gated_f_clk__0;
        CData/*0:0*/ __Vtrigprevexpr_hbec0357f__1;
        CData/*0:0*/ __Vtrigprevexpr_h1dcaebf9__1;
        CData/*0:0*/ __Vtrigprevexpr___TOP__clk_pwm__0;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__0__KET____DOT__pwm_inst__DOT__clk_en__0;
        CData/*0:0*/ __Vtrigprevexpr_h7a502bc0__1;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__1__KET____DOT__pwm_inst__DOT__clk_en__0;
        CData/*0:0*/ __Vtrigprevexpr_hb61e8fe8__1;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__2__KET____DOT__pwm_inst__DOT__clk_en__0;
        CData/*0:0*/ __Vtrigprevexpr_h106d67de__1;
        CData/*0:0*/ __Vtrigprevexpr___TOP__asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__PWM_GEN__BRA__3__KET____DOT__pwm_inst__DOT__clk_en__0;
        CData/*0:0*/ __Vtrigprevexpr_h2a3a5e19__1;
        CData/*0:0*/ __VactDidInit;
        CData/*0:0*/ __VactPhaseResult;
        CData/*0:0*/ __VnbaPhaseResult;
        SData/*15:0*/ asic_cosim_wrapper__DOT__cycle_counter;
        SData/*15:0*/ __Vdly__asic_cosim_wrapper__DOT__cycle_counter;
        IData/*31:0*/ asic_cosim_wrapper__DOT__digital_data;
        IData/*31:0*/ __VactIterCount;
        VlUnpacked<CData/*7:0*/, 4> asic_cosim_wrapper__DOT__u_asic__DOT__u_actuators__DOT__actuator_duty_cycles;
        VlUnpacked<QData/*63:0*/, 1> __VstlTriggered;
        VlUnpacked<QData/*63:0*/, 1> __VicoTriggered;
        VlUnpacked<QData/*63:0*/, 1> __VactTriggered;
        VlUnpacked<QData/*63:0*/, 1> __VnbaTriggered;
    };

    // INTERNAL VARIABLES
    Vlng__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Vlng___024root(Vlng__Syms* symsp, const char* namep);
    ~Vlng___024root();
    VL_UNCOPYABLE(Vlng___024root);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
