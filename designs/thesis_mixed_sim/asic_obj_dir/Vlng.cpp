// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Model implementation (design independent parts)

#include "Vlng__pch.h"

//============================================================
// Constructors

Vlng::Vlng(VerilatedContext* _vcontextp__, const char* _vcname__)
    : VerilatedModel{*_vcontextp__}
    , vlSymsp{new Vlng__Syms(contextp(), _vcname__, this)}
    , clk{vlSymsp->TOP.clk}
    , clk_pwm{vlSymsp->TOP.clk_pwm}
    , rst{vlSymsp->TOP.rst}
    , p_adc_u2_b4{vlSymsp->TOP.p_adc_u2_b4}
    , p_adc_u2_b5{vlSymsp->TOP.p_adc_u2_b5}
    , p_adc_u2_b6{vlSymsp->TOP.p_adc_u2_b6}
    , p_adc_u2_b7{vlSymsp->TOP.p_adc_u2_b7}
    , p_adc_u2_b8{vlSymsp->TOP.p_adc_u2_b8}
    , p_adc_u2_b9{vlSymsp->TOP.p_adc_u2_b9}
    , p_adc_u2_b10{vlSymsp->TOP.p_adc_u2_b10}
    , p_adc_u2_b11{vlSymsp->TOP.p_adc_u2_b11}
    , p_adc_u1_b4{vlSymsp->TOP.p_adc_u1_b4}
    , p_adc_u1_b5{vlSymsp->TOP.p_adc_u1_b5}
    , p_adc_u1_b6{vlSymsp->TOP.p_adc_u1_b6}
    , p_adc_u1_b7{vlSymsp->TOP.p_adc_u1_b7}
    , p_adc_u1_b8{vlSymsp->TOP.p_adc_u1_b8}
    , p_adc_u1_b9{vlSymsp->TOP.p_adc_u1_b9}
    , p_adc_u1_b10{vlSymsp->TOP.p_adc_u1_b10}
    , p_adc_u1_b11{vlSymsp->TOP.p_adc_u1_b11}
    , t_adc_u2_b4{vlSymsp->TOP.t_adc_u2_b4}
    , t_adc_u2_b5{vlSymsp->TOP.t_adc_u2_b5}
    , t_adc_u2_b6{vlSymsp->TOP.t_adc_u2_b6}
    , t_adc_u2_b7{vlSymsp->TOP.t_adc_u2_b7}
    , t_adc_u2_b8{vlSymsp->TOP.t_adc_u2_b8}
    , t_adc_u2_b9{vlSymsp->TOP.t_adc_u2_b9}
    , t_adc_u2_b10{vlSymsp->TOP.t_adc_u2_b10}
    , t_adc_u2_b11{vlSymsp->TOP.t_adc_u2_b11}
    , t_adc_u1_b4{vlSymsp->TOP.t_adc_u1_b4}
    , t_adc_u1_b5{vlSymsp->TOP.t_adc_u1_b5}
    , t_adc_u1_b6{vlSymsp->TOP.t_adc_u1_b6}
    , t_adc_u1_b7{vlSymsp->TOP.t_adc_u1_b7}
    , t_adc_u1_b8{vlSymsp->TOP.t_adc_u1_b8}
    , t_adc_u1_b9{vlSymsp->TOP.t_adc_u1_b9}
    , t_adc_u1_b10{vlSymsp->TOP.t_adc_u1_b10}
    , t_adc_u1_b11{vlSymsp->TOP.t_adc_u1_b11}
    , sel0{vlSymsp->TOP.sel0}
    , sel1{vlSymsp->TOP.sel1}
    , sel2{vlSymsp->TOP.sel2}
    , sel3{vlSymsp->TOP.sel3}
    , sel4{vlSymsp->TOP.sel4}
    , sel5{vlSymsp->TOP.sel5}
    , sel6{vlSymsp->TOP.sel6}
    , sel7{vlSymsp->TOP.sel7}
    , sel8{vlSymsp->TOP.sel8}
    , sel9{vlSymsp->TOP.sel9}
    , sel10{vlSymsp->TOP.sel10}
    , sel11{vlSymsp->TOP.sel11}
    , sel12{vlSymsp->TOP.sel12}
    , sel13{vlSymsp->TOP.sel13}
    , sel14{vlSymsp->TOP.sel14}
    , sel15{vlSymsp->TOP.sel15}
    , mode{vlSymsp->TOP.mode}
    , mode_bar{vlSymsp->TOP.mode_bar}
    , pwm0{vlSymsp->TOP.pwm0}
    , pwm1{vlSymsp->TOP.pwm1}
    , pwm2{vlSymsp->TOP.pwm2}
    , pwm3{vlSymsp->TOP.pwm3}
    , rootp{&(vlSymsp->TOP)}
{
    // Register model with the context
    contextp()->addModel(this);
}

Vlng::Vlng(const char* _vcname__)
    : Vlng(Verilated::threadContextp(), _vcname__)
{
}

//============================================================
// Destructor

Vlng::~Vlng() {
    delete vlSymsp;
}

//============================================================
// Evaluation function

#ifdef VL_DEBUG
void Vlng___024root___eval_debug_assertions(Vlng___024root* vlSelf);
#endif  // VL_DEBUG
void Vlng___024root___eval_static(Vlng___024root* vlSelf);
void Vlng___024root___eval_initial(Vlng___024root* vlSelf);
void Vlng___024root___eval_settle(Vlng___024root* vlSelf);
void Vlng___024root___eval(Vlng___024root* vlSelf);

void Vlng::eval_step() {
    VL_DEBUG_IF(VL_DBG_MSGF("+++++TOP Evaluate Vlng::eval_step\n"); );
#ifdef VL_DEBUG
    // Debug assertions
    Vlng___024root___eval_debug_assertions(&(vlSymsp->TOP));
#endif  // VL_DEBUG
    vlSymsp->__Vm_deleter.deleteAll();
    if (VL_UNLIKELY(!vlSymsp->__Vm_didInit)) {
        VL_DEBUG_IF(VL_DBG_MSGF("+ Initial\n"););
        Vlng___024root___eval_static(&(vlSymsp->TOP));
        Vlng___024root___eval_initial(&(vlSymsp->TOP));
        Vlng___024root___eval_settle(&(vlSymsp->TOP));
        vlSymsp->__Vm_didInit = true;
    }
    VL_DEBUG_IF(VL_DBG_MSGF("+ Eval\n"););
    Vlng___024root___eval(&(vlSymsp->TOP));
    // Evaluate cleanup
    Verilated::endOfEval(vlSymsp->__Vm_evalMsgQp);
}

//============================================================
// Events and timing
bool Vlng::eventsPending() { return false; }

uint64_t Vlng::nextTimeSlot() {
    VL_FATAL_MT(__FILE__, __LINE__, "", "No delays in the design");
    return 0;
}

//============================================================
// Utilities

const char* Vlng::name() const {
    return vlSymsp->name();
}

//============================================================
// Invoke final blocks

void Vlng___024root___eval_final(Vlng___024root* vlSelf);

VL_ATTR_COLD void Vlng::final() {
    contextp()->executingFinal(true);
    Vlng___024root___eval_final(&(vlSymsp->TOP));
    contextp()->executingFinal(false);
}

//============================================================
// Implementations of abstract methods from VerilatedModel

const char* Vlng::hierName() const { return vlSymsp->name(); }
const char* Vlng::modelName() const { return "Vlng"; }
unsigned Vlng::threads() const { return 1; }
void Vlng::prepareClone() const { contextp()->prepareClone(); }
void Vlng::atClone() const {
    contextp()->threadPoolpOnClone();
}
