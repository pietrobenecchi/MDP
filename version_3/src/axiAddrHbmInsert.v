`timescale 1ns / 1ps

module AxiAddrHbmInsert #(
  parameter integer HBM_SEL = 0   // 0 -> HBM0, 1 -> HBM1
)(
  input  wire [30:0] awaddr_in,
  input  wire [30:0] araddr_in,
  output wire [31:0] awaddr_out,
  output wire [31:0] araddr_out
);

  localparam integer HBM_BIT_POS = 29;

  assign awaddr_out = {awaddr_in[30:HBM_BIT_POS], HBM_SEL[0], awaddr_in[HBM_BIT_POS-1:0] };
  assign araddr_out = {araddr_in[30:HBM_BIT_POS], HBM_SEL[0], araddr_in[HBM_BIT_POS-1:0] };
endmodule


