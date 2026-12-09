// =========================================================================
// ASIC UVM top connected to the mixed-signal behavioral AFE/ADC model.
// =========================================================================
`timescale 1ns/1ps

module top_afe;
    import uvm_pkg::*;
    import asic_test_pkg::*;
    import asic_afe_test_pkg::*;

    localparam integer VDD_DIGITAL_MV = 1800;
    localparam integer VDDA_MV = 3300;
    localparam integer VSSA_MV = 0;

    logic clk = 1'b0;
    logic rst;
    logic sample_strobe;
    logic [4:0] sample_divider;
    logic [95:0] pressure_sensor_mv;
    logic [95:0] temperature_sensor_mv;

    asic_if vif (.clk(clk), .rst(rst));
    afe_if  afe_vif (.clk(clk), .rst(rst));

    asic dut (
        .clk          (vif.clk),
        .rst          (vif.rst),
        .cfg_wr       (vif.cfg_wr),
        .lane_sel     (vif.lane_sel),
        .f_sel        (vif.f_sel),
        .mode_wr      (vif.mode_wr),
        .mode_in      (vif.mode_in),
        .data_valid   (vif.data_valid),
        .digital_data (vif.digital_data),
        .freeze       (vif.freeze),
        .sensor_sel   (vif.sensor_sel),
        .pwm_out      (vif.pwm_out)
    );

    afe_adc_behavioral_model #(
        .VDD_DIGITAL_MV(VDD_DIGITAL_MV),
        .VDDA_MV(VDDA_MV),
        .VSSA_MV(VSSA_MV)
    ) afe_model (
        .clk                  (clk),
        .rst                  (rst),
        .mode                 (dut.mode_out_w),
        .sensor_sel           (vif.sensor_sel),
        .sample_strobe        (sample_strobe),
        .pressure_sensor_mv   (pressure_sensor_mv),
        .temperature_sensor_mv(temperature_sensor_mv),
        .data_valid           (afe_vif.afe_data_valid),
        .digital_data         (afe_vif.afe_digital_data)
    );

    always #25 clk = ~clk;

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            sample_divider <= 5'd0;
            sample_strobe <= 1'b0;
        end else if (sample_divider == 5'd19) begin
            sample_divider <= 5'd0;
            sample_strobe <= 1'b1;
        end else begin
            sample_divider <= sample_divider + 5'd1;
            sample_strobe <= 1'b0;
        end
    end

    initial begin
        rst = 1'b1;

        pressure_sensor_mv = '0;
        pressure_sensor_mv[0*12 +: 12] = 12'd400;
        pressure_sensor_mv[1*12 +: 12] = 12'd600;
        pressure_sensor_mv[2*12 +: 12] = 12'd800;
        pressure_sensor_mv[3*12 +: 12] = 12'd1000;
        pressure_sensor_mv[4*12 +: 12] = 12'd500;
        pressure_sensor_mv[5*12 +: 12] = 12'd700;
        pressure_sensor_mv[6*12 +: 12] = 12'd900;
        pressure_sensor_mv[7*12 +: 12] = 12'd1100;

        temperature_sensor_mv = '0;
        temperature_sensor_mv[0*12 +: 12] = 12'd160;
        temperature_sensor_mv[1*12 +: 12] = 12'd200;
        temperature_sensor_mv[2*12 +: 12] = 12'd250;
        temperature_sensor_mv[3*12 +: 12] = 12'd320;
        temperature_sensor_mv[4*12 +: 12] = 12'd180;
        temperature_sensor_mv[5*12 +: 12] = 12'd220;
        temperature_sensor_mv[6*12 +: 12] = 12'd280;
        temperature_sensor_mv[7*12 +: 12] = 12'd360;
    end

    initial begin
        #250;
        @(posedge clk);
        rst = 1'b0;
    end

    initial begin
        uvm_config_db#(virtual asic_if)::set(null, "*", "vif", vif);
        uvm_config_db#(virtual afe_if)::set(null, "*", "afe_vif", afe_vif);
        run_test();
    end
endmodule
