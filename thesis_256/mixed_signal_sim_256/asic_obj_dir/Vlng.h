// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Primary model header
//
// This header should be included by all source files instantiating the design.
// The class here is then constructed to instantiate the design.
// See the Verilator manual for examples.

#ifndef VERILATED_VLNG_H_
#define VERILATED_VLNG_H_  // guard

#include "verilated.h"

class Vlng__Syms;
class Vlng___024root;

// This class is the main interface to the Verilated model
class alignas(VL_CACHE_LINE_BYTES) Vlng VL_NOT_FINAL : public VerilatedModel {
  private:
    // Symbol table holding complete model state (owned by this class)
    Vlng__Syms* const vlSymsp;

  public:

    // CONSTEXPR CAPABILITIES
    // Verilated with --trace?
    static constexpr bool traceCapable = false;

    // PORTS
    // The application code writes and reads these signals to
    // propagate new values into/out from the Verilated model.
    VL_IN8(&clk,0,0);
    VL_IN8(&clk_pwm,0,0);
    VL_IN8(&rst,0,0);
    VL_IN8(&p_adc_b4_0,0,0);
    VL_IN8(&p_adc_b5_0,0,0);
    VL_IN8(&p_adc_b6_0,0,0);
    VL_IN8(&p_adc_b7_0,0,0);
    VL_IN8(&p_adc_b8_0,0,0);
    VL_IN8(&p_adc_b9_0,0,0);
    VL_IN8(&p_adc_b10_0,0,0);
    VL_IN8(&p_adc_b11_0,0,0);
    VL_IN8(&p_adc_b4_1,0,0);
    VL_IN8(&p_adc_b5_1,0,0);
    VL_IN8(&p_adc_b6_1,0,0);
    VL_IN8(&p_adc_b7_1,0,0);
    VL_IN8(&p_adc_b8_1,0,0);
    VL_IN8(&p_adc_b9_1,0,0);
    VL_IN8(&p_adc_b10_1,0,0);
    VL_IN8(&p_adc_b11_1,0,0);
    VL_IN8(&p_adc_b4_2,0,0);
    VL_IN8(&p_adc_b5_2,0,0);
    VL_IN8(&p_adc_b6_2,0,0);
    VL_IN8(&p_adc_b7_2,0,0);
    VL_IN8(&p_adc_b8_2,0,0);
    VL_IN8(&p_adc_b9_2,0,0);
    VL_IN8(&p_adc_b10_2,0,0);
    VL_IN8(&p_adc_b11_2,0,0);
    VL_IN8(&p_adc_b4_3,0,0);
    VL_IN8(&p_adc_b5_3,0,0);
    VL_IN8(&p_adc_b6_3,0,0);
    VL_IN8(&p_adc_b7_3,0,0);
    VL_IN8(&p_adc_b8_3,0,0);
    VL_IN8(&p_adc_b9_3,0,0);
    VL_IN8(&p_adc_b10_3,0,0);
    VL_IN8(&p_adc_b11_3,0,0);
    VL_IN8(&p_adc_b4_4,0,0);
    VL_IN8(&p_adc_b5_4,0,0);
    VL_IN8(&p_adc_b6_4,0,0);
    VL_IN8(&p_adc_b7_4,0,0);
    VL_IN8(&p_adc_b8_4,0,0);
    VL_IN8(&p_adc_b9_4,0,0);
    VL_IN8(&p_adc_b10_4,0,0);
    VL_IN8(&p_adc_b11_4,0,0);
    VL_IN8(&p_adc_b4_5,0,0);
    VL_IN8(&p_adc_b5_5,0,0);
    VL_IN8(&p_adc_b6_5,0,0);
    VL_IN8(&p_adc_b7_5,0,0);
    VL_IN8(&p_adc_b8_5,0,0);
    VL_IN8(&p_adc_b9_5,0,0);
    VL_IN8(&p_adc_b10_5,0,0);
    VL_IN8(&p_adc_b11_5,0,0);
    VL_IN8(&p_adc_b4_6,0,0);
    VL_IN8(&p_adc_b5_6,0,0);
    VL_IN8(&p_adc_b6_6,0,0);
    VL_IN8(&p_adc_b7_6,0,0);
    VL_IN8(&p_adc_b8_6,0,0);
    VL_IN8(&p_adc_b9_6,0,0);
    VL_IN8(&p_adc_b10_6,0,0);
    VL_IN8(&p_adc_b11_6,0,0);
    VL_IN8(&p_adc_b4_7,0,0);
    VL_IN8(&p_adc_b5_7,0,0);
    VL_IN8(&p_adc_b6_7,0,0);
    VL_IN8(&p_adc_b7_7,0,0);
    VL_IN8(&p_adc_b8_7,0,0);
    VL_IN8(&p_adc_b9_7,0,0);
    VL_IN8(&p_adc_b10_7,0,0);
    VL_IN8(&p_adc_b11_7,0,0);
    VL_IN8(&t_adc_b4_0,0,0);
    VL_IN8(&t_adc_b5_0,0,0);
    VL_IN8(&t_adc_b6_0,0,0);
    VL_IN8(&t_adc_b7_0,0,0);
    VL_IN8(&t_adc_b8_0,0,0);
    VL_IN8(&t_adc_b9_0,0,0);
    VL_IN8(&t_adc_b10_0,0,0);
    VL_IN8(&t_adc_b11_0,0,0);
    VL_IN8(&t_adc_b4_1,0,0);
    VL_IN8(&t_adc_b5_1,0,0);
    VL_IN8(&t_adc_b6_1,0,0);
    VL_IN8(&t_adc_b7_1,0,0);
    VL_IN8(&t_adc_b8_1,0,0);
    VL_IN8(&t_adc_b9_1,0,0);
    VL_IN8(&t_adc_b10_1,0,0);
    VL_IN8(&t_adc_b11_1,0,0);
    VL_IN8(&t_adc_b4_2,0,0);
    VL_IN8(&t_adc_b5_2,0,0);
    VL_IN8(&t_adc_b6_2,0,0);
    VL_IN8(&t_adc_b7_2,0,0);
    VL_IN8(&t_adc_b8_2,0,0);
    VL_IN8(&t_adc_b9_2,0,0);
    VL_IN8(&t_adc_b10_2,0,0);
    VL_IN8(&t_adc_b11_2,0,0);
    VL_IN8(&t_adc_b4_3,0,0);
    VL_IN8(&t_adc_b5_3,0,0);
    VL_IN8(&t_adc_b6_3,0,0);
    VL_IN8(&t_adc_b7_3,0,0);
    VL_IN8(&t_adc_b8_3,0,0);
    VL_IN8(&t_adc_b9_3,0,0);
    VL_IN8(&t_adc_b10_3,0,0);
    VL_IN8(&t_adc_b11_3,0,0);
    VL_IN8(&t_adc_b4_4,0,0);
    VL_IN8(&t_adc_b5_4,0,0);
    VL_IN8(&t_adc_b6_4,0,0);
    VL_IN8(&t_adc_b7_4,0,0);
    VL_IN8(&t_adc_b8_4,0,0);
    VL_IN8(&t_adc_b9_4,0,0);
    VL_IN8(&t_adc_b10_4,0,0);
    VL_IN8(&t_adc_b11_4,0,0);
    VL_IN8(&t_adc_b4_5,0,0);
    VL_IN8(&t_adc_b5_5,0,0);
    VL_IN8(&t_adc_b6_5,0,0);
    VL_IN8(&t_adc_b7_5,0,0);
    VL_IN8(&t_adc_b8_5,0,0);
    VL_IN8(&t_adc_b9_5,0,0);
    VL_IN8(&t_adc_b10_5,0,0);
    VL_IN8(&t_adc_b11_5,0,0);
    VL_IN8(&t_adc_b4_6,0,0);
    VL_IN8(&t_adc_b5_6,0,0);
    VL_IN8(&t_adc_b6_6,0,0);
    VL_IN8(&t_adc_b7_6,0,0);
    VL_IN8(&t_adc_b8_6,0,0);
    VL_IN8(&t_adc_b9_6,0,0);
    VL_IN8(&t_adc_b10_6,0,0);
    VL_IN8(&t_adc_b11_6,0,0);
    VL_IN8(&t_adc_b4_7,0,0);
    VL_IN8(&t_adc_b5_7,0,0);
    VL_IN8(&t_adc_b6_7,0,0);
    VL_IN8(&t_adc_b7_7,0,0);
    VL_IN8(&t_adc_b8_7,0,0);
    VL_IN8(&t_adc_b9_7,0,0);
    VL_IN8(&t_adc_b10_7,0,0);
    VL_IN8(&t_adc_b11_7,0,0);
    VL_OUT8(&mode0,0,0);
    VL_OUT8(&mode1,0,0);
    VL_OUT8(&pwm0,0,0);
    VL_OUT8(&pwm1,0,0);
    VL_OUT8(&pwm2,0,0);
    VL_OUT8(&pwm3,0,0);
    VL_OUT8(&pwm4,0,0);
    VL_OUT8(&pwm5,0,0);
    VL_OUT8(&pwm6,0,0);
    VL_OUT8(&pwm7,0,0);
    VL_OUT8(&pwm8,0,0);
    VL_OUT8(&pwm9,0,0);
    VL_OUT8(&pwm10,0,0);
    VL_OUT8(&pwm11,0,0);
    VL_OUT8(&pwm12,0,0);
    VL_OUT8(&pwm13,0,0);
    VL_OUT8(&pwm14,0,0);
    VL_OUT8(&pwm15,0,0);

    // CELLS
    // Public to allow access to /* verilator public */ items.
    // Otherwise the application code can consider these internals.

    // Root instance pointer to allow access to model internals,
    // including inlined /* verilator public_flat_* */ items.
    Vlng___024root* const rootp;

    // CONSTRUCTORS
    /// Construct the model; called by application code
    /// If contextp is null, then the model will use the default global context
    /// If name is "", then makes a wrapper with a
    /// single model invisible with respect to DPI scope names.
    explicit Vlng(VerilatedContext* contextp, const char* name = "TOP");
    explicit Vlng(const char* name = "TOP");
    /// Destroy the model; called (often implicitly) by application code
    virtual ~Vlng();
  private:
    VL_UNCOPYABLE(Vlng);  ///< Copying not allowed

  public:
    // API METHODS
    /// Evaluate the model.  Application must call when inputs change.
    void eval() { eval_step(); }
    /// Evaluate when calling multiple units/models per time step.
    void eval_step();
    /// Evaluate at end of a timestep for tracing, when using eval_step().
    /// Application must call after all eval() and before time changes.
    void eval_end_step() {}
    /// Simulation complete, run final blocks.  Application must call on completion.
    void final();
    /// Are there scheduled events to handle?
    bool eventsPending();
    /// Returns time at next time slot. Aborts if !eventsPending()
    uint64_t nextTimeSlot();
    /// Trace signals in the model; called by application code
    void trace(VerilatedTraceBaseC* tfp, int levels, int options = 0) { contextp()->trace(tfp, levels, options); }
    /// Retrieve name of this model instance (as passed to constructor).
    const char* name() const;

    // Abstract methods from VerilatedModel
    const char* hierName() const override final;
    const char* modelName() const override final;
    unsigned threads() const override final;
    /// Prepare for cloning the model at the process level (e.g. fork in Linux)
    /// Release necessary resources. Called before cloning.
    void prepareClone() const;
    /// Re-init after cloning the model at the process level (e.g. fork in Linux)
    /// Re-allocate necessary resources. Called after cloning.
    void atClone() const;
  private:
    // Internal functions - trace registration
    void traceBaseModel(VerilatedTraceBaseC* tfp, int levels, int options);
};

#endif  // guard
