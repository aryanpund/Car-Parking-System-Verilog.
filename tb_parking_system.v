`timescale 1ns / 1ps
`include "parking_system.v"

module tb_parking_system;

  reg clk;
  reg reset_n;
  reg sensor_entrance;
  reg sensor_exit;
  reg [1:0] password_1;
  reg [1:0] password_2;

  wire GREEN_LED;
  wire RED_LED;
  wire [6:0] HEX_1;
  wire [6:0] HEX_2;

  parking_system uut (
    .clk(clk), 
    .reset_n(reset_n), 
    .sensor_entrance(sensor_entrance), 
    .sensor_exit(sensor_exit), 
    .password_1(password_1), 
    .password_2(password_2), 
    .GREEN_LED(GREEN_LED), 
    .RED_LED(RED_LED), 
    .HEX_1(HEX_1), 
    .HEX_2(HEX_2)
  );

  initial begin
    clk = 0;
    forever #10 clk = ~clk; // 50 MHz clock
  end

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_parking_system);
  end

  initial begin
    // Initialize inputs
    reset_n = 0;
    sensor_entrance = 0;
    sensor_exit = 0;
    password_1 = 0;
    password_2 = 0;

    #100 reset_n = 1;  // Deassert reset

    #20 sensor_entrance = 1; // Car enters
    #1000 sensor_entrance = 0;

    password_1 = 2'b01;  // correct password part 1
    password_2 = 2'b10;  // correct password part 2

    #2000 sensor_exit = 1; // Car exits
    #500 sensor_exit = 0;

    #5000 $finish; // End simulation
  end
endmodule
