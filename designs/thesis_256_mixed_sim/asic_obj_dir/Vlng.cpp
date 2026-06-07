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
    , p_adc_b4_0{vlSymsp->TOP.p_adc_b4_0}
    , p_adc_b5_0{vlSymsp->TOP.p_adc_b5_0}
    , p_adc_b6_0{vlSymsp->TOP.p_adc_b6_0}
    , p_adc_b7_0{vlSymsp->TOP.p_adc_b7_0}
    , p_adc_b8_0{vlSymsp->TOP.p_adc_b8_0}
    , p_adc_b9_0{vlSymsp->TOP.p_adc_b9_0}
    , p_adc_b10_0{vlSymsp->TOP.p_adc_b10_0}
    , p_adc_b11_0{vlSymsp->TOP.p_adc_b11_0}
    , p_adc_b4_1{vlSymsp->TOP.p_adc_b4_1}
    , p_adc_b5_1{vlSymsp->TOP.p_adc_b5_1}
    , p_adc_b6_1{vlSymsp->TOP.p_adc_b6_1}
    , p_adc_b7_1{vlSymsp->TOP.p_adc_b7_1}
    , p_adc_b8_1{vlSymsp->TOP.p_adc_b8_1}
    , p_adc_b9_1{vlSymsp->TOP.p_adc_b9_1}
    , p_adc_b10_1{vlSymsp->TOP.p_adc_b10_1}
    , p_adc_b11_1{vlSymsp->TOP.p_adc_b11_1}
    , p_adc_b4_2{vlSymsp->TOP.p_adc_b4_2}
    , p_adc_b5_2{vlSymsp->TOP.p_adc_b5_2}
    , p_adc_b6_2{vlSymsp->TOP.p_adc_b6_2}
    , p_adc_b7_2{vlSymsp->TOP.p_adc_b7_2}
    , p_adc_b8_2{vlSymsp->TOP.p_adc_b8_2}
    , p_adc_b9_2{vlSymsp->TOP.p_adc_b9_2}
    , p_adc_b10_2{vlSymsp->TOP.p_adc_b10_2}
    , p_adc_b11_2{vlSymsp->TOP.p_adc_b11_2}
    , p_adc_b4_3{vlSymsp->TOP.p_adc_b4_3}
    , p_adc_b5_3{vlSymsp->TOP.p_adc_b5_3}
    , p_adc_b6_3{vlSymsp->TOP.p_adc_b6_3}
    , p_adc_b7_3{vlSymsp->TOP.p_adc_b7_3}
    , p_adc_b8_3{vlSymsp->TOP.p_adc_b8_3}
    , p_adc_b9_3{vlSymsp->TOP.p_adc_b9_3}
    , p_adc_b10_3{vlSymsp->TOP.p_adc_b10_3}
    , p_adc_b11_3{vlSymsp->TOP.p_adc_b11_3}
    , p_adc_b4_4{vlSymsp->TOP.p_adc_b4_4}
    , p_adc_b5_4{vlSymsp->TOP.p_adc_b5_4}
    , p_adc_b6_4{vlSymsp->TOP.p_adc_b6_4}
    , p_adc_b7_4{vlSymsp->TOP.p_adc_b7_4}
    , p_adc_b8_4{vlSymsp->TOP.p_adc_b8_4}
    , p_adc_b9_4{vlSymsp->TOP.p_adc_b9_4}
    , p_adc_b10_4{vlSymsp->TOP.p_adc_b10_4}
    , p_adc_b11_4{vlSymsp->TOP.p_adc_b11_4}
    , p_adc_b4_5{vlSymsp->TOP.p_adc_b4_5}
    , p_adc_b5_5{vlSymsp->TOP.p_adc_b5_5}
    , p_adc_b6_5{vlSymsp->TOP.p_adc_b6_5}
    , p_adc_b7_5{vlSymsp->TOP.p_adc_b7_5}
    , p_adc_b8_5{vlSymsp->TOP.p_adc_b8_5}
    , p_adc_b9_5{vlSymsp->TOP.p_adc_b9_5}
    , p_adc_b10_5{vlSymsp->TOP.p_adc_b10_5}
    , p_adc_b11_5{vlSymsp->TOP.p_adc_b11_5}
    , p_adc_b4_6{vlSymsp->TOP.p_adc_b4_6}
    , p_adc_b5_6{vlSymsp->TOP.p_adc_b5_6}
    , p_adc_b6_6{vlSymsp->TOP.p_adc_b6_6}
    , p_adc_b7_6{vlSymsp->TOP.p_adc_b7_6}
    , p_adc_b8_6{vlSymsp->TOP.p_adc_b8_6}
    , p_adc_b9_6{vlSymsp->TOP.p_adc_b9_6}
    , p_adc_b10_6{vlSymsp->TOP.p_adc_b10_6}
    , p_adc_b11_6{vlSymsp->TOP.p_adc_b11_6}
    , p_adc_b4_7{vlSymsp->TOP.p_adc_b4_7}
    , p_adc_b5_7{vlSymsp->TOP.p_adc_b5_7}
    , p_adc_b6_7{vlSymsp->TOP.p_adc_b6_7}
    , p_adc_b7_7{vlSymsp->TOP.p_adc_b7_7}
    , p_adc_b8_7{vlSymsp->TOP.p_adc_b8_7}
    , p_adc_b9_7{vlSymsp->TOP.p_adc_b9_7}
    , p_adc_b10_7{vlSymsp->TOP.p_adc_b10_7}
    , p_adc_b11_7{vlSymsp->TOP.p_adc_b11_7}
    , t_adc_b4_0{vlSymsp->TOP.t_adc_b4_0}
    , t_adc_b5_0{vlSymsp->TOP.t_adc_b5_0}
    , t_adc_b6_0{vlSymsp->TOP.t_adc_b6_0}
    , t_adc_b7_0{vlSymsp->TOP.t_adc_b7_0}
    , t_adc_b8_0{vlSymsp->TOP.t_adc_b8_0}
    , t_adc_b9_0{vlSymsp->TOP.t_adc_b9_0}
    , t_adc_b10_0{vlSymsp->TOP.t_adc_b10_0}
    , t_adc_b11_0{vlSymsp->TOP.t_adc_b11_0}
    , t_adc_b4_1{vlSymsp->TOP.t_adc_b4_1}
    , t_adc_b5_1{vlSymsp->TOP.t_adc_b5_1}
    , t_adc_b6_1{vlSymsp->TOP.t_adc_b6_1}
    , t_adc_b7_1{vlSymsp->TOP.t_adc_b7_1}
    , t_adc_b8_1{vlSymsp->TOP.t_adc_b8_1}
    , t_adc_b9_1{vlSymsp->TOP.t_adc_b9_1}
    , t_adc_b10_1{vlSymsp->TOP.t_adc_b10_1}
    , t_adc_b11_1{vlSymsp->TOP.t_adc_b11_1}
    , t_adc_b4_2{vlSymsp->TOP.t_adc_b4_2}
    , t_adc_b5_2{vlSymsp->TOP.t_adc_b5_2}
    , t_adc_b6_2{vlSymsp->TOP.t_adc_b6_2}
    , t_adc_b7_2{vlSymsp->TOP.t_adc_b7_2}
    , t_adc_b8_2{vlSymsp->TOP.t_adc_b8_2}
    , t_adc_b9_2{vlSymsp->TOP.t_adc_b9_2}
    , t_adc_b10_2{vlSymsp->TOP.t_adc_b10_2}
    , t_adc_b11_2{vlSymsp->TOP.t_adc_b11_2}
    , t_adc_b4_3{vlSymsp->TOP.t_adc_b4_3}
    , t_adc_b5_3{vlSymsp->TOP.t_adc_b5_3}
    , t_adc_b6_3{vlSymsp->TOP.t_adc_b6_3}
    , t_adc_b7_3{vlSymsp->TOP.t_adc_b7_3}
    , t_adc_b8_3{vlSymsp->TOP.t_adc_b8_3}
    , t_adc_b9_3{vlSymsp->TOP.t_adc_b9_3}
    , t_adc_b10_3{vlSymsp->TOP.t_adc_b10_3}
    , t_adc_b11_3{vlSymsp->TOP.t_adc_b11_3}
    , t_adc_b4_4{vlSymsp->TOP.t_adc_b4_4}
    , t_adc_b5_4{vlSymsp->TOP.t_adc_b5_4}
    , t_adc_b6_4{vlSymsp->TOP.t_adc_b6_4}
    , t_adc_b7_4{vlSymsp->TOP.t_adc_b7_4}
    , t_adc_b8_4{vlSymsp->TOP.t_adc_b8_4}
    , t_adc_b9_4{vlSymsp->TOP.t_adc_b9_4}
    , t_adc_b10_4{vlSymsp->TOP.t_adc_b10_4}
    , t_adc_b11_4{vlSymsp->TOP.t_adc_b11_4}
    , t_adc_b4_5{vlSymsp->TOP.t_adc_b4_5}
    , t_adc_b5_5{vlSymsp->TOP.t_adc_b5_5}
    , t_adc_b6_5{vlSymsp->TOP.t_adc_b6_5}
    , t_adc_b7_5{vlSymsp->TOP.t_adc_b7_5}
    , t_adc_b8_5{vlSymsp->TOP.t_adc_b8_5}
    , t_adc_b9_5{vlSymsp->TOP.t_adc_b9_5}
    , t_adc_b10_5{vlSymsp->TOP.t_adc_b10_5}
    , t_adc_b11_5{vlSymsp->TOP.t_adc_b11_5}
    , t_adc_b4_6{vlSymsp->TOP.t_adc_b4_6}
    , t_adc_b5_6{vlSymsp->TOP.t_adc_b5_6}
    , t_adc_b6_6{vlSymsp->TOP.t_adc_b6_6}
    , t_adc_b7_6{vlSymsp->TOP.t_adc_b7_6}
    , t_adc_b8_6{vlSymsp->TOP.t_adc_b8_6}
    , t_adc_b9_6{vlSymsp->TOP.t_adc_b9_6}
    , t_adc_b10_6{vlSymsp->TOP.t_adc_b10_6}
    , t_adc_b11_6{vlSymsp->TOP.t_adc_b11_6}
    , t_adc_b4_7{vlSymsp->TOP.t_adc_b4_7}
    , t_adc_b5_7{vlSymsp->TOP.t_adc_b5_7}
    , t_adc_b6_7{vlSymsp->TOP.t_adc_b6_7}
    , t_adc_b7_7{vlSymsp->TOP.t_adc_b7_7}
    , t_adc_b8_7{vlSymsp->TOP.t_adc_b8_7}
    , t_adc_b9_7{vlSymsp->TOP.t_adc_b9_7}
    , t_adc_b10_7{vlSymsp->TOP.t_adc_b10_7}
    , t_adc_b11_7{vlSymsp->TOP.t_adc_b11_7}
    , mode0{vlSymsp->TOP.mode0}
    , mode1{vlSymsp->TOP.mode1}
    , pwm0{vlSymsp->TOP.pwm0}
    , pwm1{vlSymsp->TOP.pwm1}
    , pwm2{vlSymsp->TOP.pwm2}
    , pwm3{vlSymsp->TOP.pwm3}
    , pwm4{vlSymsp->TOP.pwm4}
    , pwm5{vlSymsp->TOP.pwm5}
    , pwm6{vlSymsp->TOP.pwm6}
    , pwm7{vlSymsp->TOP.pwm7}
    , pwm8{vlSymsp->TOP.pwm8}
    , pwm9{vlSymsp->TOP.pwm9}
    , pwm10{vlSymsp->TOP.pwm10}
    , pwm11{vlSymsp->TOP.pwm11}
    , pwm12{vlSymsp->TOP.pwm12}
    , pwm13{vlSymsp->TOP.pwm13}
    , pwm14{vlSymsp->TOP.pwm14}
    , pwm15{vlSymsp->TOP.pwm15}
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
