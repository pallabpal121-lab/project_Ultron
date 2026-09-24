// =============================================================================
// Mixed-Signal Real-Number Model (RNM / SV-AMS): 256-Sensor AFE & ADC Subsystem
// File: mixed_signal/verilog_ams/models/thesis_256_rnm.sv
// Target: Synopsys VCS & Cadence Incisive (Fast Discrete-Event AMS Simulation)
// =============================================================================

`timescale 1ns/1ps

module thesis_256_rnm (
    input  wire         clk,
    input  wire         rst_n,
    input  real         p_env_kpa,    // Physical pressure in kPa
    input  real         t_env_c,      // Physical temperature in °C
    input  wire [255:0] sensor_sel,   // 256-bit hot-bit channel select from asic_256
    output wire [127:0] digital_data, // 16 lanes x 8 bits = 128 bits into asic_256
    output reg  [11:0]  adc_code_p0,  // Monitor pressure ADC code
    output reg  [11:0]  adc_code_t0   // Monitor temp ADC code
);

    // Multi-physics parameters
    localparam real VDD = 1.80;
    localparam real R0_P = 5000.0;
    localparam real S0_P = 0.00012;
    localparam real TCS_P = -0.0021;

    // Internal analog real voltages
    real p_sens_volt [127:0];
    real t_sens_volt [127:0];
    real afe_out_volt [15:0];
    reg  [11:0] adc_raw [15:0];

    // Pack top 8 bits of each 12-bit ADC into 128-bit digital_data bus
    genvar b;
    generate
        for (b = 0; b < 16; b = b + 1) begin : gen_data_out
            assign digital_data[b*8 +: 8] = adc_raw[b][11:4];
        end
    endgenerate

    // -------------------------------------------------------------------------
    // 1. Continuous Multi-Physics Sensor Matrix Modeling
    // -------------------------------------------------------------------------
    integer i;
    always @(*) begin
        // 128 Pressure Sensors (Piezoresistive Wheatstone Bridge)
        for (i = 0; i < 128; i = i + 1) begin
            real delta_t, f_tcs, dr_rel, v_bridge_diff;
            delta_t = t_env_c - 25.0;
            f_tcs   = 1.0 + TCS_P * delta_t;
            dr_rel  = (S0_P * (p_env_kpa + 0.5 * (i % 16))) * f_tcs;
            v_bridge_diff = VDD * dr_rel;
            // Conditioned sensor output: 0.10V baseline + 12x bridge gain
            p_sens_volt[i] = 0.10 + 12.0 * v_bridge_diff;
            if (p_sens_volt[i] < 0.0) p_sens_volt[i] = 0.0;
            if (p_sens_volt[i] > VDD) p_sens_volt[i] = VDD;
        end

        // 128 Temperature Sensors (PTAT BJT Core)
        for (i = 0; i < 128; i = i + 1) begin
            real t_k, v_ptat_raw;
            t_k = t_env_c + 273.15;
            // Delta-Vbe = (k/q)*ln(8)*T_K ~ 0.000179 * T_K
            v_ptat_raw = 8.617333e-5 * 2.07944 * t_k;
            // Amplified PTAT sensor output
            t_sens_volt[i] = 0.035 + 3.8 * (v_ptat_raw - 0.0418) + 0.001 * (i % 16);
            if (t_sens_volt[i] < 0.0) t_sens_volt[i] = 0.0;
            if (t_sens_volt[i] > VDD) t_sens_volt[i] = VDD;
        end
    end

    // -------------------------------------------------------------------------
    // 2. Reconfigurable 16:1 Multiplexing & AFE Amplification
    // -------------------------------------------------------------------------
    integer lane, ch;
    always @(*) begin
        // Lanes 0 to 7: Pressure channels (2.0x Gain)
        for (lane = 0; lane < 8; lane = lane + 1) begin
            real mux_selected;
            mux_selected = 0.10; // Default baseline
            for (ch = 0; ch < 16; ch = ch + 1) begin
                if (sensor_sel[lane*16 + ch]) begin
                    mux_selected = p_sens_volt[lane*16 + ch];
                end
            end
            // AFE Gain = 2.0x, clamped to VDD rail
            afe_out_volt[lane] = 2.0 * mux_selected;
            if (afe_out_volt[lane] > 1.75) afe_out_volt[lane] = 1.75;
            if (afe_out_volt[lane] < 0.05) afe_out_volt[lane] = 0.05;
        end

        // Lanes 8 to 15: Temperature channels (1.0x Gain Buffer)
        for (lane = 8; lane < 16; lane = lane + 1) begin
            real mux_selected_t;
            mux_selected_t = 0.05; // Default baseline
            for (ch = 0; ch < 16; ch = ch + 1) begin
                if (sensor_sel[lane*16 + ch]) begin
                    mux_selected_t = t_sens_volt[(lane-8)*16 + ch];
                end
            end
            // AFE Gain = 1.0x Buffer
            afe_out_volt[lane] = 1.0 * mux_selected_t;
            if (afe_out_volt[lane] > 1.75) afe_out_volt[lane] = 1.75;
            if (afe_out_volt[lane] < 0.05) afe_out_volt[lane] = 0.05;
        end
    end

    // -------------------------------------------------------------------------
    // 3. 16 Synchronous 12-Bit SAR ADCs
    // -------------------------------------------------------------------------
    integer k;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (k = 0; k < 16; k = k + 1) begin
                adc_raw[k] <= 12'd0;
            end
            adc_code_p0 <= 12'd0;
            adc_code_t0 <= 12'd0;
        end else begin
            for (k = 0; k < 16; k = k + 1) begin
                real norm;
                integer code;
                norm = afe_out_volt[k] / VDD;
                if (norm < 0.0) norm = 0.0;
                if (norm > 1.0) norm = 1.0;
                code = $rtoi(norm * 4096.0);
                if (code > 4095) code = 4095;
                if (code < 0)    code = 0;
                adc_raw[k] <= code[11:0];
            end
            adc_code_p0 <= adc_raw[0];
            adc_code_t0 <= adc_raw[8];
        end
    end

endmodule
