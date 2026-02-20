// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2025.07 - Revision 23d1e7e2d41a5e7bfa481d69b0cdebe2e88eac1e-dev/private - Date 2026-01-27T12:10:05
// Bambu executed with: /data1/home/curzel/panda-private/bin/bambu --configuration-name=1co_2cs -DTHREAD_NUMBER=2 --context_switch=2 --channels-number=1 --channels-type=MEM_ACC_11 -I/data1/home/curzel/private-PandA-bambu/examples/MachSuite/MachSuite/common --generate-tb=/data1/home/curzel/private-PandA-bambu/examples/MachSuite/MachSuite/common/harness.cpp --generate-tb=/data1/home/curzel/private-PandA-bambu/examples/MachSuite/MachSuite/common/support.cpp -m32 -fno-tree-vectorize --generate-interface=INFER --hls-div=NR --simulate --memory-allocation-policy=NO_BRAM --tb-queue-size=4 --top-fname=bfs --generate-tb=/data1/home/curzel/private-PandA-bambu/examples/MachSuite/MachSuite/bfs_parallel/queue/local_support.cpp --benchmark-name=bfs_queue_parallel --tb-arg=/data1/home/curzel/private-PandA-bambu/examples/MachSuite/MachSuite/bfs_parallel/queue/input.data --tb-arg=/data1/home/curzel/private-PandA-bambu/examples/MachSuite/MachSuite/bfs_parallel/queue/check.data -v4 --compiler=I386_CLANG13 --no-clean /data1/home/curzel/private-PandA-bambu/examples/MachSuite/MachSuite/bfs_parallel/queue/bfs.cpp 
// 
// Send any bug to: panda-info@polimi.it
// ************************************************************************
// The following text holds for all the components tagged with PANDA_LGPLv3.
// They are all part of the PandA/Bambu IP LIBRARY.
// This library is free software; you can redistribute it and/or
// modify it under the terms of the GNU Lesser General Public
// License as published by the Free Software Foundation; either
// version 3 of the License, or (at your option) any later version.
// 
// This library is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
// Lesser General Public License for more details.
// 
// You should have received a copy of the GNU Lesser General Public
// License along with the PandA framework; see the files COPYING.LIBv3
// If not, see <http://www.gnu.org/licenses/>.
// ************************************************************************


`ifndef _SIM_HAVE_CLOG2
`ifdef __ICARUS__
  `define _SIM_HAVE_CLOG2
`endif
`ifdef VERILATOR
  `define _SIM_HAVE_CLOG2
`endif
`ifdef MODEL_TECH
  `define _SIM_HAVE_CLOG2
`endif
`ifdef VCS
  `define _SIM_HAVE_CLOG2
`endif
`ifdef NCVERILOG
  `define _SIM_HAVE_CLOG2
`endif
`ifdef XILINX_SIMULATOR
  `define _SIM_HAVE_CLOG2
`endif
`ifdef XILINX_ISIM
  `define _SIM_HAVE_CLOG2
`endif
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _register_SE_DEFINED
`define _register_SE_DEFINED
`timescale 1ns / 1ps
module register_SE(clock,
  reset,
  in1,
  wenable,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input clock;
  input reset;
  input [BITSIZE_in1-1:0] in1;
  input wenable;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  
  reg [BITSIZE_out1-1:0] reg_out1 =0;
  assign out1 = reg_out1;
  always @(posedge clock)
    if (wenable)
      reg_out1 <= in1;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2020-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _ui_extract_bit_expr_FU_DEFINED
`define _ui_extract_bit_expr_FU_DEFINED
`timescale 1ns / 1ps
module ui_extract_bit_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output out1;
  assign out1 = (in1 >> in2)&1;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2016-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _lut_expr_FU_DEFINED
`define _lut_expr_FU_DEFINED
`timescale 1ns / 1ps
module lut_expr_FU(in1,
  in2,
  in3,
  in4,
  in5,
  in6,
  in7,
  in8,
  in9,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input in2;
  input in3;
  input in4;
  input in5;
  input in6;
  input in7;
  input in8;
  input in9;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  reg[7:0] cleaned_in0;
  wire [7:0] in0;
  wire[BITSIZE_in1-1:0] shifted_s;
  assign in0 = {in9, in8, in7, in6, in5, in4, in3, in2};
  generate
    genvar i0;
    for (i0=0; i0<8; i0=i0+1)
    begin : L0
          always @(*)
          begin
             if (in0[i0] == 1'b1)
                cleaned_in0[i0] = 1'b1;
             else
                cleaned_in0[i0] = 1'b0;
          end
    end
  endgenerate
  assign shifted_s = in1 >> cleaned_in0;
  assign out1[0] = shifted_s[0];
  generate
     if(BITSIZE_out1 > 1)
       assign out1[BITSIZE_out1-1:1] = 0;
  endgenerate

endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _UUdata_converter_FU_DEFINED
`define _UUdata_converter_FU_DEFINED
`timescale 1ns / 1ps
module UUdata_converter_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  generate
  if (BITSIZE_out1 <= BITSIZE_in1)
  begin
    assign out1 = in1[BITSIZE_out1-1:0];
  end
  else
  begin
    assign out1 = {{(BITSIZE_out1-BITSIZE_in1){1'b0}},in1};
  end
  endgenerate
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _read_cond_FU_DEFINED
`define _read_cond_FU_DEFINED
`timescale 1ns / 1ps
module read_cond_FU(in1,
  out1);
  parameter BITSIZE_in1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output out1;
  assign out1 = in1 != {BITSIZE_in1{1'b0}};
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _MEMORY_CTRL_DEFINED
`define _MEMORY_CTRL_DEFINED
`timescale 1ns / 1ps
module MEMORY_CTRL(clock,
  start_port,
  reset,
  in1,
  in2,
  in3,
  in4,
  sel_LOAD,
  sel_STORE,
  done_port,
  out1,
  Min_oe_ram,
  Mout_oe_ram,
  Min_we_ram,
  Mout_we_ram,
  Min_addr_ram,
  Mout_addr_ram,
  M_Rdata_ram,
  Min_Wdata_ram,
  Mout_Wdata_ram,
  Min_data_ram_size,
  Mout_data_ram_size,
  M_DataRdy,
  Mout_back_pressure);
  parameter USE_BACK_PRESSURE=0,
    BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_in3=1,
    BITSIZE_out1=1,
    BITSIZE_Min_addr_ram=1,
    BITSIZE_Mout_addr_ram=1,
    BITSIZE_M_Rdata_ram=8,
    BITSIZE_Min_Wdata_ram=8,
    BITSIZE_Mout_Wdata_ram=8,
    BITSIZE_Min_data_ram_size=1,
    BITSIZE_Mout_data_ram_size=1;
  // IN
  input clock;
  input start_port;
  input reset;
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  input [BITSIZE_in3-1:0] in3;
  input in4;
  input sel_LOAD;
  input sel_STORE;
  input Min_oe_ram;
  input Min_we_ram;
  input [BITSIZE_Min_addr_ram-1:0] Min_addr_ram;
  input [BITSIZE_M_Rdata_ram-1:0] M_Rdata_ram;
  input [BITSIZE_Min_Wdata_ram-1:0] Min_Wdata_ram;
  input [BITSIZE_Min_data_ram_size-1:0] Min_data_ram_size;
  input M_DataRdy;
  input Mout_back_pressure;
  // OUT
  output done_port;
  output [BITSIZE_out1-1:0] out1;
  output Mout_oe_ram;
  output Mout_we_ram;
  output [BITSIZE_Mout_addr_ram-1:0] Mout_addr_ram;
  output [BITSIZE_Mout_Wdata_ram-1:0] Mout_Wdata_ram;
  output [BITSIZE_Mout_data_ram_size-1:0] Mout_data_ram_size;
  
  wire [BITSIZE_in2-1:0] tmp_addr;
  wire int_sel_LOAD;
  wire int_sel_STORE;
  
  generate 
    if(USE_BACK_PRESSURE == 1)
    begin
      reg int_sel_LOAD_old;
      reg int_sel_STORE_old;
      wire int_sel_LOAD_old_next;
      wire int_sel_STORE_old_next;
  
      assign int_sel_LOAD_old_next = Mout_back_pressure && (sel_LOAD || int_sel_LOAD_old);
      assign int_sel_STORE_old_next = Mout_back_pressure && (sel_STORE || int_sel_STORE_old);
      always @(posedge clock)
      if(reset == 1'b0)
      begin
        int_sel_LOAD_old <= 0;
        int_sel_STORE_old <= 0;
      end
      else
      begin
        int_sel_LOAD_old <= int_sel_LOAD_old_next;
        int_sel_STORE_old <= int_sel_STORE_old_next;
      end
      assign int_sel_LOAD = (in4 && sel_LOAD) || int_sel_LOAD_old;
      assign int_sel_STORE = (in4 && sel_STORE) || int_sel_STORE_old;
    end
    else
    begin
      assign int_sel_LOAD = in4 && sel_LOAD;
      assign int_sel_STORE = in4 && sel_STORE;
    end
  endgenerate
  
  assign tmp_addr = in2;
  assign Mout_addr_ram = (int_sel_LOAD || int_sel_STORE) ? tmp_addr : Min_addr_ram;
  assign Mout_oe_ram = int_sel_LOAD ? 1'b1 : Min_oe_ram;
  assign Mout_we_ram = int_sel_STORE ? 1'b1 : Min_we_ram;
  assign out1 = M_Rdata_ram[BITSIZE_out1-1:0];
  assign Mout_Wdata_ram = int_sel_STORE ? in1 : Min_Wdata_ram;
  assign Mout_data_ram_size = int_sel_STORE || int_sel_LOAD ? in3[BITSIZE_in3-1:0] : Min_data_ram_size;
  assign done_port = (M_DataRdy && in4) || (!in4 && (sel_STORE || sel_LOAD));
  // Add assertion here
  // psl default clock = (posedge clock);
  // psl ERROR_Min_we_ram_Min_oe_ram: assert never {Min_we_ram && Min_oe_ram};
  // psl ERROR_LOAD_Min_oe_ram: assert never {int_sel_LOAD && Min_oe_ram};
  // psl ERROR_STORE_Min_we_ram: assert never {int_sel_STORE && Min_we_ram};
  // psl ERROR_STORE_LOAD: assert never {int_sel_STORE && int_sel_LOAD};
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _ui_bit_and_expr_FU_DEFINED
`define _ui_bit_and_expr_FU_DEFINED
`timescale 1ns / 1ps
module ui_bit_and_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 & in2;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2016-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _ui_bit_ior_concat_expr_FU_DEFINED
`define _ui_bit_ior_concat_expr_FU_DEFINED
`timescale 1ns / 1ps
module ui_bit_ior_concat_expr_FU(in1,
  in2,
  in3,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_in3=1,
    BITSIZE_out1=1,
    OFFSET_PARAMETER=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  input [BITSIZE_in3-1:0] in3;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  localparam nbit_out = BITSIZE_out1 > OFFSET_PARAMETER ? BITSIZE_out1 : 1+OFFSET_PARAMETER;
  wire [nbit_out-1:0] tmp_in1;
  wire [OFFSET_PARAMETER-1:0] tmp_in2;
  generate
    if(BITSIZE_in1 >= nbit_out)
      assign tmp_in1=in1[nbit_out-1:0];
    else
      assign tmp_in1={{(nbit_out-BITSIZE_in1){1'b0}},in1};
  endgenerate
  generate
    if(BITSIZE_in2 >= OFFSET_PARAMETER)
      assign tmp_in2=in2[OFFSET_PARAMETER-1:0];
    else
      assign tmp_in2={{(OFFSET_PARAMETER-BITSIZE_in2){1'b0}},in2};
  endgenerate
  assign out1 = {tmp_in1[nbit_out-1:OFFSET_PARAMETER] , tmp_in2};
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _ui_cond_expr_FU_DEFINED
`define _ui_cond_expr_FU_DEFINED
`timescale 1ns / 1ps
module ui_cond_expr_FU(in1,
  in2,
  in3,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_in3=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  input [BITSIZE_in3-1:0] in3;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 != 0 ? in2 : in3;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _ui_eq_expr_FU_DEFINED
`define _ui_eq_expr_FU_DEFINED
`timescale 1ns / 1ps
module ui_eq_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 == in2;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _ui_lshift_expr_FU_DEFINED
`define _ui_lshift_expr_FU_DEFINED
`timescale 1ns / 1ps
module ui_lshift_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PRECISION=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  `ifndef _SIM_HAVE_CLOG2
    function integer log2;
       input integer value;
       integer temp_value;
      begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
      end
    endfunction
  `endif
  `ifdef _SIM_HAVE_CLOG2
    localparam arg2_bitsize = $clog2(PRECISION);
  `else
    localparam arg2_bitsize = log2(PRECISION);
  `endif
  generate
    if(BITSIZE_in2 > arg2_bitsize)
      assign out1 = in1 << in2[arg2_bitsize-1:0];
    else
      assign out1 = in1 << in2;
  endgenerate
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _ui_lt_expr_FU_DEFINED
`define _ui_lt_expr_FU_DEFINED
`timescale 1ns / 1ps
module ui_lt_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 < in2;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _ui_plus_expr_FU_DEFINED
`define _ui_plus_expr_FU_DEFINED
`timescale 1ns / 1ps
module ui_plus_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 + in2;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _ui_pointer_plus_expr_FU_DEFINED
`define _ui_pointer_plus_expr_FU_DEFINED
`timescale 1ns / 1ps
module ui_pointer_plus_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    LSB_PARAMETER=-1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  wire [BITSIZE_out1-1:0] in1_tmp;
  wire [BITSIZE_out1-1:0] in2_tmp;
  assign in1_tmp = in1;
  assign in2_tmp = in2;generate if (BITSIZE_out1 > LSB_PARAMETER) assign out1[BITSIZE_out1-1:LSB_PARAMETER] = (in1_tmp[BITSIZE_out1-1:LSB_PARAMETER] + in2_tmp[BITSIZE_out1-1:LSB_PARAMETER]); else assign out1 = 0; endgenerate
  generate if (LSB_PARAMETER != 0 && BITSIZE_out1 > LSB_PARAMETER) assign out1[LSB_PARAMETER-1:0] = 0; endgenerate
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _ui_rshift_expr_FU_DEFINED
`define _ui_rshift_expr_FU_DEFINED
`timescale 1ns / 1ps
module ui_rshift_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PRECISION=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  `ifndef _SIM_HAVE_CLOG2
    function integer log2;
       input integer value;
       integer temp_value;
      begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
      end
    endfunction
  `endif
  `ifdef _SIM_HAVE_CLOG2
    localparam arg2_bitsize = $clog2(PRECISION);
  `else
    localparam arg2_bitsize = log2(PRECISION);
  `endif
  generate
    if(BITSIZE_in2 > arg2_bitsize)
      assign out1 = in1 >> (in2[arg2_bitsize-1:0]);
    else
      assign out1 = in1 >> in2;
  endgenerate

endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2024-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _MUX2_GATE_DEFINED
`define _MUX2_GATE_DEFINED
`timescale 1ns / 1ps
module MUX2_GATE(sel,
  in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input sel;
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  
  reg [BITSIZE_out1-1:0] out1;
  always @(*)
  begin
    if (sel == 1'b0)
    begin
      out1 = in2;
    end
    else
    begin
      out1 = in1;
    end
  end

endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2004-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _register_AR_DEFINED
`define _register_AR_DEFINED
`timescale 1ns / 1ps
module register_AR(clock,
  reset,
  in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input clock;
  input reset;
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  
  reg [BITSIZE_out1-1:0] reg_out1 =0;
  assign out1 = reg_out1;
  always @(posedge clock or negedge reset)
    if (reset == 1'b0)
      reg_out1 <= {BITSIZE_out1{1'b0}};
    else
      reg_out1 <= in1;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2020-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _swap_node3_DEFINED
`define _swap_node3_DEFINED
`timescale 1ns / 1ps
(* keep_hierarchy = "yes" *) module swap_node3(clock,
  i,
  i_inside,
  i_outside,
  sel,
  t_0,
  t_1);
  parameter BITSIZE_i=1,
    BITSIZE_i_inside=1,
    BITSIZE_i_outside=1,
    BITSIZE_t_0=1,
    BITSIZE_t_1=1,
    BITSIZE_ADDR=4,
    BITSIZE_DATA=32,
    REGISTERED=1;
  // IN
  input clock;
  input [BITSIZE_i-1:0] i;
  input [BITSIZE_i_inside-1:0] i_inside;
  input [BITSIZE_i_outside-1:0] i_outside;
  input [1:0] sel;
  // OUT
  output [BITSIZE_t_0-1:0] t_0;
  output [BITSIZE_t_1-1:0] t_1;
  
  reg [BITSIZE_ADDR+BITSIZE_DATA-1:0] t_1_reg;
  reg [BITSIZE_ADDR+BITSIZE_DATA-1:0] t_0_reg;
  reg [BITSIZE_ADDR+BITSIZE_DATA-1:0] t_1_reg_t;
  reg [BITSIZE_ADDR+BITSIZE_DATA-1:0] t_0_reg_t;
  
  assign t_1 = t_1_reg_t;
  assign t_0 = t_0_reg_t;
  
  always @(*)
  begin
    case(sel)
      2'b00:
      begin
        t_1_reg = i_inside;
        t_0_reg = i_outside;
      end
      2'b01:
      begin
        t_1_reg = i_outside;
        t_0_reg = i_inside;
      end
      2'b10:
      begin
        t_1_reg = i;
        t_0_reg = i_inside;
      end
      2'b11:
      begin
        t_1_reg = i_inside;
        t_0_reg = i;
      end
    endcase
  end
  
  generate
    if(REGISTERED==1)
    begin
      always @(posedge clock)
      begin
        t_1_reg_t <= t_1_reg;
        t_0_reg_t <= t_0_reg;
      end
    end
    else
    begin
      always @(*)
      begin
        t_1_reg_t = t_1_reg;
        t_0_reg_t  = t_0_reg;
      end
    end
  endgenerate
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2020-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _io_node6_DEFINED
`define _io_node6_DEFINED
`timescale 1ns / 1ps
(* keep_hierarchy = "yes" *) module io_node6(clock,
  reset,
  i,
  i_valid,
  i_bp,
  i_inside,
  i_inside_valid,
  i_outside,
  i_outside_valid,
  o,
  o_valid,
  o_bp,
  o_0,
  o_0_valid,
  o_1,
  o_1_valid);
  parameter BITSIZE_i=1,
    BITSIZE_i_inside=1,
    BITSIZE_i_outside=1,
    BITSIZE_o=1,
    BITSIZE_o_0=1,
    BITSIZE_o_1=1,
    BITSIZE_ADDR=4,
    BITSIZE_DATA=32,
    LEVEL=0,
    REGISTERED=1,
    ADDRESS=0;
  // IN
  input clock;
  input reset;
  input [BITSIZE_i-1:0] i;
  input i_valid;
  input [BITSIZE_i_inside-1:0] i_inside;
  input i_inside_valid;
  input [BITSIZE_i_outside-1:0] i_outside;
  input i_outside_valid;
  input o_bp;
  // OUT
  output i_bp;
  output [BITSIZE_o-1:0] o;
  output o_valid;
  output [BITSIZE_o_0-1:0] o_0;
  output o_0_valid;
  output [BITSIZE_o_1-1:0] o_1;
  output o_1_valid;
  
  parameter CTRL_BIT = ADDRESS[LEVEL];  
  wire i_addrbit;
  wire inside_addrbit;
  wire outside_addrbit;
  wire [BITSIZE_ADDR-1:0] addr_i;
  wire [BITSIZE_ADDR-1:0] addr_inside;
  wire [BITSIZE_ADDR-1:0] addr_outside;
  wire is_addr_i;
  wire is_addr_inside;
  wire is_addr_outside;
  wire [BITSIZE_ADDR+BITSIZE_DATA-1:0] t_1;
  reg t_1_valid_reg;
  wire [BITSIZE_ADDR+BITSIZE_DATA-1:0] t_0;
  reg t_0_valid_reg;
  wire go_inside_1;
  wire go_inside_0;
  wire go_outside_1;
  wire go_outside_0;
  wire go_i_1;
  wire go_i_0;
  reg o_0_valid_reg;
  wire to_0_valid_reg;
  reg o_1_valid_reg;
  wire to_1_valid_reg;
  reg o_valid_reg;
  reg t_valid_reg;
  reg [1:0] sel;
  
  
  assign i_addrbit = i[BITSIZE_DATA+LEVEL];
  assign inside_addrbit = i_inside[BITSIZE_DATA+LEVEL];
  assign outside_addrbit = i_outside[BITSIZE_DATA+LEVEL];
  assign addr_i = i[BITSIZE_ADDR+BITSIZE_DATA-1:BITSIZE_DATA];
  assign addr_inside = i_inside[BITSIZE_ADDR+BITSIZE_DATA-1:BITSIZE_DATA];
  assign addr_outside = i_outside[BITSIZE_ADDR+BITSIZE_DATA-1:BITSIZE_DATA];
  assign is_addr_inside = addr_inside == ADDRESS;  
  assign is_addr_outside = addr_outside == ADDRESS;  
  assign is_addr_i = addr_i == ADDRESS;
  
  
  assign go_inside_1 = inside_addrbit && i_inside_valid;
  assign go_inside_0 = (!inside_addrbit) && i_inside_valid;
  
  assign go_outside_1 = (outside_addrbit || go_inside_0) && i_outside_valid && !go_inside_1;
  assign go_outside_0 = ((!outside_addrbit) || go_inside_1)  && i_outside_valid && !go_inside_0;
  
  assign go_i_1 = (i_addrbit || go_inside_0) && i_valid && !go_outside_1 && !go_outside_0;
  assign go_i_0 = (!i_addrbit || go_inside_1) && i_valid && !go_outside_0 && !go_outside_1;
  
  always @(*)
  begin
  if(go_inside_1 && i_outside_valid)
    sel = 2'b00;
  else if(go_inside_0 && i_outside_valid)
    sel = 2'b01;
  else if(!i_inside_valid && outside_addrbit && i_outside_valid)
    sel = 2'b01;
  else if(!i_inside_valid && !outside_addrbit && i_outside_valid)
    sel = 2'b00;
  else if(go_inside_1 && !i_outside_valid)
    sel = 2'b11;
  else if(go_inside_0 && !i_outside_valid)
    sel = 2'b10;
  else if(i_addrbit)
    sel = 2'b10;
  else
    sel = 2'b11;
  end
  
  swap_node3 #(.BITSIZE_i(BITSIZE_ADDR+BITSIZE_DATA), .BITSIZE_i_inside(BITSIZE_ADDR+BITSIZE_DATA), .BITSIZE_i_outside(BITSIZE_ADDR+BITSIZE_DATA),
             .BITSIZE_t_0(BITSIZE_ADDR+BITSIZE_DATA), .BITSIZE_t_1(BITSIZE_ADDR+BITSIZE_DATA),  
             .BITSIZE_ADDR(BITSIZE_ADDR), .BITSIZE_DATA(BITSIZE_DATA), .REGISTERED(REGISTERED)) swap_node_inst (.clock(clock), .i(i), .i_inside(i_inside), .i_outside(i_outside), .sel(sel), .t_0(t_0), .t_1(t_1));
  
  // t_1_valid
  always @(*)
  begin
    if(go_inside_1)
    begin
      t_1_valid_reg = 1'b1;
    end
    else if(go_outside_1)
    begin
      t_1_valid_reg = 1'b1;
    end
    else if(go_i_1)
    begin
      t_1_valid_reg = 1'b1;
    end
    else
    begin
      t_1_valid_reg = 1'b0;
    end
  end 
  // o_0_valid
  always @(*)
  begin
    if(go_inside_0)
    begin
      t_0_valid_reg = 1'b1;
    end
    else if(go_outside_0)
    begin
      t_0_valid_reg = 1'b1;
    end
    else if(go_i_0)
    begin
      t_0_valid_reg = 1'b1;
    end
    else
    begin
      t_0_valid_reg = 1'b0;
    end
  end
  
  generate
    if(CTRL_BIT==1)
    begin
      always @(*)
      begin
        if(go_inside_1)
          t_valid_reg = is_addr_inside;
        else if(go_outside_1)
          t_valid_reg = is_addr_outside;
        else if(go_i_1)
          t_valid_reg = is_addr_i;
        else
          t_valid_reg = 1'b0;
      end
    end
    else
    begin
      always @(*)
      begin
        if(go_inside_0)
          t_valid_reg = is_addr_inside;
        else if(go_outside_0)
          t_valid_reg = is_addr_outside;
        else if(go_i_0)
          t_valid_reg = is_addr_i;
        else
          t_valid_reg = 1'b0;
      end
    end
  endgenerate
  
  generate
    if(CTRL_BIT==1)
    begin
      assign to_0_valid_reg = t_0_valid_reg;
      assign to_1_valid_reg = t_1_valid_reg && (!t_valid_reg || o_bp);
    end
    else
    begin
      assign to_0_valid_reg = t_0_valid_reg && (!t_valid_reg || o_bp);
      assign to_1_valid_reg = t_1_valid_reg;
    end
  endgenerate
  
  generate
    if(REGISTERED==1)
    begin
      always @(posedge clock)
      begin
        if(reset == 1'b0)
        begin
          o_1_valid_reg <= 0;
          o_0_valid_reg <= 0;
          o_valid_reg <= 0;
        end
        else
        begin
          o_1_valid_reg <= to_1_valid_reg;
          o_0_valid_reg <= to_0_valid_reg;
          o_valid_reg <= t_valid_reg && !o_bp;
        end
      end
    end
    else
    begin
      always @(*)
      begin
        o_1_valid_reg = to_1_valid_reg;
        o_0_valid_reg = to_0_valid_reg;
        o_valid_reg = t_valid_reg && !o_bp; 
      end
    end
  endgenerate
  
  assign o_1 = t_1;
  assign o_1_valid = o_1_valid_reg;
  assign o_0 = t_0;
  assign o_0_valid = o_0_valid_reg;
  assign i_bp = i_valid && (go_outside_1 || go_outside_0);
  assign o_valid = o_valid_reg;
  generate
    if(CTRL_BIT==1)
    begin
      assign o = t_1;
    end
    else
    begin
      assign o = t_0;
    end
  endgenerate
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2020-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _middle_node_DEFINED
`define _middle_node_DEFINED
`timescale 1ns / 1ps
(* keep_hierarchy = "yes" *) module middle_node(clock,
  i_inside,
  i_inside_valid,
  i_outside,
  i_outside_valid,
  o_0,
  o_0_valid,
  o_1,
  o_1_valid);
  parameter BITSIZE_i_inside=1,
    BITSIZE_i_outside=1,
    BITSIZE_o_0=1,
    BITSIZE_o_1=1,
    BITSIZE_ADDR=4,
    BITSIZE_DATA=32,
    LEVEL=0,
    REGISTERED=1;
  // IN
  input clock;
  input [BITSIZE_i_inside-1:0] i_inside;
  input i_inside_valid;
  input [BITSIZE_i_outside-1:0] i_outside;
  input i_outside_valid;
  // OUT
  output [BITSIZE_o_0-1:0] o_0;
  output o_0_valid;
  output [BITSIZE_o_1-1:0] o_1;
  output o_1_valid;
  
  reg [BITSIZE_ADDR+BITSIZE_DATA-1:0] o_0_reg;
  reg o_0_valid_reg;
  reg [BITSIZE_ADDR+BITSIZE_DATA-1:0] o_1_reg;
  reg o_1_valid_reg;          
  reg [BITSIZE_o_0-1:0] o_0;
  reg o_0_valid;
  reg [BITSIZE_o_1-1:0] o_1;
  reg o_1_valid;
  wire i_inside_addrbit;
  wire i_outside_addrbit;
  
  assign i_inside_addrbit = i_inside[BITSIZE_DATA+LEVEL];
  assign i_outside_addrbit = i_outside[BITSIZE_DATA+LEVEL];
  // o_1
  always @(*)
  begin
    if(i_inside_addrbit && i_inside_valid)
    begin
      o_1_reg = i_inside;
    end
    else
    begin
      o_1_reg = i_outside;
    end
  end
  // o_1_valid
  always @(*)
  begin
    if(i_inside_addrbit && i_inside_valid)
    begin
      o_1_valid_reg = 1'b1;
    end
    else if((i_outside_addrbit || (!i_inside_addrbit && i_inside_valid)) && i_outside_valid)
    begin
      o_1_valid_reg = 1'b1;
    end
    else
    begin
      o_1_valid_reg = 1'b0;
    end
  end
  // o_0
  always @(*)
  begin
    if(!i_inside_addrbit && i_inside_valid)
    begin
      o_0_reg = i_inside;
    end
    else
    begin
      o_0_reg = i_outside;
    end
  end
  // o_0_valid
  always @(*)
  begin
    if(!i_inside_addrbit && i_inside_valid)
    begin
      o_0_valid_reg = 1'b1;
    end
    else if((!i_outside_addrbit && i_outside_valid) || (i_outside_addrbit && i_outside_valid && i_inside_addrbit && i_inside_valid))
    begin
      o_0_valid_reg = 1'b1;
    end
    else
    begin
      o_0_valid_reg = 1'b0;
    end
  end
  generate
    if(REGISTERED==1)
    begin
      always @(posedge clock)
      begin
        o_1 <= o_1_reg;
        o_1_valid <= o_1_valid_reg;
        o_0 <= o_0_reg;
        o_0_valid <= o_0_valid_reg;
      end
    end
    else
      begin
      always @(*)
      begin
        o_1 = o_1_reg;
        o_1_valid = o_1_valid_reg;
        o_0 = o_0_reg;
        o_0_valid = o_0_valid_reg;
      end
    end
  endgenerate
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2020-2025 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _minimal_noc_DEFINED
`define _minimal_noc_DEFINED
`timescale 1ns / 1ps
module minimal_noc(clock,
  reset,
  i,
  i_valid,
  i_bp,
  o,
  o_valid,
  o_bp);
  parameter BITSIZE_i=1, PORTSIZE_i=1,
    BITSIZE_i_valid=1, PORTSIZE_i_valid=1,
    BITSIZE_i_bp=1, PORTSIZE_i_bp=1,
    BITSIZE_o=1, PORTSIZE_o=1,
    BITSIZE_o_valid=1, PORTSIZE_o_valid=1,
    BITSIZE_o_bp=1, PORTSIZE_o_bp=1,
    REGISTERED=1,
    N_NODES_COL=8,
    N_NODES=24,
    BITSIZE_DATA=64,
    BITSIZE_ADDR=$clog2(N_NODES_COL),
    BITSIZE_ADDR_EXT=(N_NODES/N_NODES_COL > 0 ? $clog2(N_NODES/N_NODES_COL) : 0);
  // IN
  input clock;
  input reset;
  input [(PORTSIZE_i*BITSIZE_i)+(-1):0] i;
  input [(PORTSIZE_i_valid*BITSIZE_i_valid)+(-1):0] i_valid;
  input [(PORTSIZE_o_bp*BITSIZE_o_bp)+(-1):0] o_bp;
  // OUT
  output [(PORTSIZE_i_bp*BITSIZE_i_bp)+(-1):0] i_bp;
  output [(PORTSIZE_o*BITSIZE_o)+(-1):0] o;
  output [(PORTSIZE_o_valid*BITSIZE_o_valid)+(-1):0] o_valid;
  
  parameter nlevel = $clog2(N_NODES_COL);
  function integer FLIP_BIT;
  input integer level;
  input integer address;
  begin
    FLIP_BIT = address ^ (1 << level);
  end
  endfunction
  wire [BITSIZE_ADDR_EXT+BITSIZE_ADDR+BITSIZE_DATA-1:0] i_inside [0:N_NODES_COL-1][0:nlevel-1];
  wire inside_valid [0:N_NODES_COL-1][0:nlevel-1];
  wire [BITSIZE_ADDR_EXT+BITSIZE_ADDR+BITSIZE_DATA-1:0] outside [0:N_NODES_COL-1][0:nlevel-1];
  wire outside_valid [0:N_NODES_COL-1][0:nlevel-1];
  
  generate
  genvar column;
  for (column = 0; column < N_NODES_COL; column = column + 1) 
  begin : column_inst
    genvar level;
    for (level = 1; level < nlevel; level = level + 1) 
    begin : lev
      if(column+level*N_NODES_COL < N_NODES)
      begin
        if(column[nlevel-level-1])
        begin : io_node_n_1
          io_node6 #(.BITSIZE_i(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_i_inside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                      .BITSIZE_i_outside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                      .BITSIZE_o_0(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o_1(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA),
                      .BITSIZE_ADDR(BITSIZE_ADDR_EXT+BITSIZE_ADDR), .BITSIZE_DATA(BITSIZE_DATA), 
                      .LEVEL(nlevel-level-1), .REGISTERED(1), .ADDRESS(column+level*N_NODES_COL)) 
            io_node6_inst_1 (.clock(clock), .reset(reset), .i(i[(column+level*N_NODES_COL)*BITSIZE_i+:BITSIZE_i]), .i_valid(i_valid[column+level*N_NODES_COL]), .i_bp(i_bp[column+level*N_NODES_COL]), 
              .i_inside(i_inside[column][level-1]), .i_inside_valid(inside_valid[column][level-1]), .i_outside(outside[column][level-1]), .i_outside_valid(outside_valid[column][level-1]), 
              .o(o[(column+level*N_NODES_COL)*BITSIZE_o+:BITSIZE_o]), .o_valid(o_valid[column+level*N_NODES_COL]), 
              .o_0(outside[FLIP_BIT(nlevel-1-level,column)][level]), .o_0_valid(outside_valid[FLIP_BIT(nlevel-1-level,column)][level]), .o_bp(o_bp[column+level*N_NODES_COL]), .o_1(i_inside[column][level]), .o_1_valid(inside_valid[column][level]));
        end
        else
        begin : io_node_n_0
          io_node6 #(.BITSIZE_i(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_i_inside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                      .BITSIZE_i_outside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                      .BITSIZE_o_0(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o_1(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA),
                      .BITSIZE_ADDR(BITSIZE_ADDR_EXT+BITSIZE_ADDR), .BITSIZE_DATA(BITSIZE_DATA), 
                      .LEVEL(nlevel-level-1), .REGISTERED(1), .ADDRESS(column+level*N_NODES_COL)) 
            io_node6_inst_0 (.clock(clock), .reset(reset), .i(i[(column+level*N_NODES_COL)*BITSIZE_i+:BITSIZE_i]), .i_valid(i_valid[column+level*N_NODES_COL]), .i_bp(i_bp[column+level*N_NODES_COL]), 
              .i_inside(i_inside[column][level-1]), .i_inside_valid(inside_valid[column][level-1]), .i_outside(outside[column][level-1]), .i_outside_valid(outside_valid[column][level-1]), 
              .o(o[(column+level*N_NODES_COL)*BITSIZE_o+:BITSIZE_o]), .o_valid(o_valid[column+level*N_NODES_COL]), 
              .o_0(i_inside[column][level]), .o_0_valid(inside_valid[column][level]), .o_bp(o_bp[column+level*N_NODES_COL]), .o_1(outside[FLIP_BIT(nlevel-1-level,column)][level]), .o_1_valid(outside_valid[FLIP_BIT(nlevel-1-level,column)][level]));
        end
      end
      else
      begin
        if(column[nlevel-level-1])
        begin : mid_1
          middle_node #(.BITSIZE_i_inside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_i_outside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                        .BITSIZE_o_0(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o_1(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA),
                        .BITSIZE_ADDR(BITSIZE_ADDR_EXT+BITSIZE_ADDR), .BITSIZE_DATA(BITSIZE_DATA), 
                        .LEVEL(nlevel-level-1), .REGISTERED(REGISTERED)) 
            middle_node_inst_1 (.clock(clock),
              .i_inside(i_inside[column][level-1]), .i_inside_valid(inside_valid[column][level-1]), .i_outside(outside[column][level-1]), .i_outside_valid(outside_valid[column][level-1]), 
              .o_0(outside[FLIP_BIT(nlevel-1-level,column)][level]), .o_0_valid(outside_valid[FLIP_BIT(nlevel-1-level,column)][level]), .o_1(i_inside[column][level]), .o_1_valid(inside_valid[column][level]));
        end
      else
        begin : mid_0
          middle_node #(.BITSIZE_i_inside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_i_outside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                      .BITSIZE_o_0(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o_1(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA),
                      .BITSIZE_ADDR(BITSIZE_ADDR_EXT+BITSIZE_ADDR), .BITSIZE_DATA(BITSIZE_DATA), 
                      .LEVEL(nlevel-level-1), .REGISTERED(REGISTERED)) 
            middle_node_inst_0 (.clock(clock),
              .i_inside(i_inside[column][level-1]), .i_inside_valid(inside_valid[column][level-1]), .i_outside(outside[column][level-1]), .i_outside_valid(outside_valid[column][level-1]), 
              .o_0(i_inside[column][level]), .o_0_valid(inside_valid[column][level]), .o_1(outside[FLIP_BIT(nlevel-1-level,column)][level] ), .o_1_valid(outside_valid[FLIP_BIT(nlevel-1-level,column)][level]));
        end
      end
    end
    if(column < N_NODES)
    begin
      if(column[nlevel-1])
      begin : io_node_1
        io_node6 #(.BITSIZE_i(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_i_inside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                    .BITSIZE_i_outside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                    .BITSIZE_o_0(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o_1(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA),
                    .BITSIZE_ADDR(BITSIZE_ADDR_EXT+BITSIZE_ADDR), .BITSIZE_DATA(BITSIZE_DATA), 
                    .LEVEL(nlevel-1), .REGISTERED(1), .ADDRESS(column)) 
          io_node6_inst_1 (.clock(clock), .reset(reset), .i(i[column*BITSIZE_i+:BITSIZE_i]), .i_valid(i_valid[column]), .i_bp(i_bp[column]), 
            .i_inside(i_inside[column][nlevel-1]), .i_inside_valid(inside_valid[column][nlevel-1]), .i_outside(outside[column][nlevel-1]), .i_outside_valid(outside_valid[column][nlevel-1]), 
            .o(o[column*BITSIZE_o+:BITSIZE_o]), .o_valid(o_valid[column]), .o_bp(o_bp[column]), .o_0(outside[FLIP_BIT(nlevel-1,column)][0]), .o_0_valid(outside_valid[FLIP_BIT(nlevel-1,column)][0]), .o_1(i_inside[column][0]), .o_1_valid(inside_valid[column][0]));
      end
      else
      begin : io_node_0
        io_node6 #(.BITSIZE_i(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_i_inside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                        .BITSIZE_i_outside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                        .BITSIZE_o_0(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o_1(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA),
                        .BITSIZE_ADDR(BITSIZE_ADDR_EXT+BITSIZE_ADDR), .BITSIZE_DATA(BITSIZE_DATA), 
                        .LEVEL(nlevel-1), .REGISTERED(1), .ADDRESS(column)) 
          io_node6_inst_0 (.clock(clock), .reset(reset), .i(i[column*BITSIZE_i+:BITSIZE_i]), .i_valid(i_valid[column]), .i_bp(i_bp[column]), 
            .i_inside(i_inside[column][nlevel-1]), .i_inside_valid(inside_valid[column][nlevel-1]), .i_outside(outside[column][nlevel-1]), .i_outside_valid(outside_valid[column][nlevel-1]), 
            .o(o[column*BITSIZE_o+:BITSIZE_o]), .o_valid(o_valid[column]), .o_bp(o_bp[column]), .o_0(i_inside[column][0]), .o_0_valid(inside_valid[column][0]), .o_1(outside[FLIP_BIT(nlevel-1,column)][0]), .o_1_valid(outside_valid[FLIP_BIT(nlevel-1,column)][0]));
      end
    end
    else
    begin
      if(column[nlevel-1])
      begin : mid_1
        middle_node #(.BITSIZE_i_inside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_i_outside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                      .BITSIZE_o_0(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o_1(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA),
                      .BITSIZE_ADDR(BITSIZE_ADDR_EXT+BITSIZE_ADDR), .BITSIZE_DATA(BITSIZE_DATA), 
                      .LEVEL(nlevel-1), .REGISTERED(REGISTERED)) 
          middle_node_inst_1 (.clock(clock), 
            .i_inside(i_inside[column][nlevel-1]), .i_inside_valid(inside_valid[column][nlevel-1]), .i_outside(outside[column][nlevel-1]), .i_outside_valid(outside_valid[column][nlevel-1]), 
            .o_0(outside[FLIP_BIT(nlevel-1,column)][0]), .o_0_valid(outside_valid[FLIP_BIT(nlevel-1,column)][0]), .o_1(i_inside[column][0]), .o_1_valid(inside_valid[column][0]));
      end      
      else
      begin : mid_0
        middle_node #(.BITSIZE_i_inside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_i_outside(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), 
                    .BITSIZE_o_0(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA), .BITSIZE_o_1(BITSIZE_ADDR+BITSIZE_ADDR_EXT+BITSIZE_DATA),
                    .BITSIZE_ADDR(BITSIZE_ADDR_EXT+BITSIZE_ADDR), .BITSIZE_DATA(BITSIZE_DATA), 
                    .LEVEL(nlevel-1), .REGISTERED(REGISTERED)) 
          middle_node_inst_0 (.clock(clock), 
            .i_inside(i_inside[column][nlevel-1]), .i_inside_valid(inside_valid[column][nlevel-1]), .i_outside(outside[column][nlevel-1]), .i_outside_valid(outside_valid[column][nlevel-1]), 
            .o_0(i_inside[column][0]), .o_0_valid(inside_valid[column][0]), .o_1(outside[FLIP_BIT(nlevel-1,column)][0] ), .o_1_valid(outside_valid[FLIP_BIT(nlevel-1,column)][0]));
      end
    end
  end
  endgenerate
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2020-2025 Politecnico di Milano
// Author(s): Giovanni Gozzi <giovanni.gozzi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _noc_banked_memory_memory_interface_DEFINED
`define _noc_banked_memory_memory_interface_DEFINED
`timescale 1ns / 1ps
module noc_banked_memory_memory_interface(clock,
  reset,
  M_DataRdy,
  M_Rdata_ram,
  M_tag,
  noc_to_memory_o,
  noc_to_memory_o_valid,
  noc_to_memory_o_bp,
  Mout_oe_ram_out,
  Mout_we_ram_out,
  Mout_addr_ram_out,
  Mout_Wdata_ram_out,
  Mout_data_ram_size_out,
  Mout_tag_out,
  noc_from_memory_i,
  noc_from_memory_i_valid,
  Mout_back_pressure_out);
  parameter BITSIZE_M_Rdata_ram=1,
    BITSIZE_Mout_tag_out=1,
    BITSIZE_noc_to_memory_o=1,
    BITSIZE_M_tag=1,
    BITSIZE_Mout_addr_ram_out=1,
    BITSIZE_Mout_Wdata_ram_out=1,
    BITSIZE_Mout_data_ram_size_out=1,
    BITSIZE_noc_from_memory_i=1,
    NODE_ID_SIZE=0;
  // IN
  input clock;
  input reset;
  input M_DataRdy;
  input [BITSIZE_M_Rdata_ram-1:0] M_Rdata_ram;
  input [BITSIZE_M_tag-1:0] M_tag;
  input [BITSIZE_noc_to_memory_o-1:0] noc_to_memory_o;
  input noc_to_memory_o_valid;
  input Mout_back_pressure_out;
  // OUT
  output noc_to_memory_o_bp;
  output Mout_oe_ram_out;
  output Mout_we_ram_out;
  output [BITSIZE_Mout_addr_ram_out-1:0] Mout_addr_ram_out;
  output [BITSIZE_Mout_Wdata_ram_out-1:0] Mout_Wdata_ram_out;
  output [BITSIZE_Mout_data_ram_size_out-1:0] Mout_data_ram_size_out;
  output [BITSIZE_Mout_tag_out-1:0] Mout_tag_out;
  output [BITSIZE_noc_from_memory_i-1:0] noc_from_memory_i;
  output noc_from_memory_i_valid;
  
  reg Mout_oe_ram_out_reg;
  reg Mout_oe_ram_out_reg_next;
  reg Mout_we_ram_out_reg;
  reg Mout_we_ram_out_reg_next;
  reg [BITSIZE_Mout_addr_ram_out - 1 :0] Mout_addr_ram_out_reg;
  reg [BITSIZE_Mout_addr_ram_out - 1 :0] Mout_addr_ram_out_reg_next;
  reg [BITSIZE_Mout_Wdata_ram_out - 1 :0] Mout_Wdata_ram_out_reg;
  reg [BITSIZE_Mout_Wdata_ram_out - 1 :0] Mout_Wdata_ram_out_reg_next;
  reg [BITSIZE_Mout_data_ram_size_out - 1 :0] Mout_data_ram_size_out_reg;
  reg [BITSIZE_Mout_data_ram_size_out - 1 :0] Mout_data_ram_size_out_reg_next;
  reg [BITSIZE_Mout_tag_out - 1 :0] Mout_tag_out_reg;
  reg [BITSIZE_Mout_tag_out - 1 :0] Mout_tag_out_reg_next;
  reg Mout_back_pressure_out_reg;
  reg noc_to_memory_o_valid_reg;
  wire noc_to_memory_o_valid_next;
  wire use_reg;
  
  assign use_reg = Mout_back_pressure_out_reg || noc_to_memory_o_valid_reg;
  assign noc_to_memory_o_valid_next = noc_to_memory_o_valid && ((Mout_back_pressure_out_reg && !Mout_back_pressure_out) || noc_to_memory_o_valid_reg); 
  
  always @(posedge clock)
  begin
    if(reset == 1'b0)
    begin
      Mout_oe_ram_out_reg <= 0;
      Mout_we_ram_out_reg <= 0;
      Mout_addr_ram_out_reg <= 0;
      Mout_Wdata_ram_out_reg <= 0;
      Mout_data_ram_size_out_reg <= 0;
      Mout_tag_out_reg <= 0;
      Mout_back_pressure_out_reg <= 0;
      noc_to_memory_o_valid_reg <= 0;
    end
    else
    begin
      Mout_oe_ram_out_reg <= Mout_oe_ram_out_reg_next;
      Mout_we_ram_out_reg <= Mout_we_ram_out_reg_next;
      Mout_addr_ram_out_reg <= Mout_addr_ram_out_reg_next;
      Mout_Wdata_ram_out_reg <= Mout_Wdata_ram_out_reg_next;
      Mout_data_ram_size_out_reg <= Mout_data_ram_size_out_reg_next;
      Mout_tag_out_reg <= Mout_tag_out_reg_next;
      Mout_back_pressure_out_reg <= Mout_back_pressure_out;
      noc_to_memory_o_valid_reg <= noc_to_memory_o_valid_next;
    end
  end
  
  always @(*) 
  begin
    if(Mout_back_pressure_out && noc_to_memory_o_valid)
    begin
      Mout_oe_ram_out_reg_next = noc_to_memory_o[BITSIZE_Mout_addr_ram_out+BITSIZE_Mout_Wdata_ram_out+BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out] == 1 ? 0 : 1;
      Mout_we_ram_out_reg_next = noc_to_memory_o[BITSIZE_Mout_addr_ram_out+BITSIZE_Mout_Wdata_ram_out+BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out] == 0 ? 0 : 1;
      Mout_addr_ram_out_reg_next = noc_to_memory_o[BITSIZE_Mout_addr_ram_out+BITSIZE_Mout_Wdata_ram_out+BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out-1:BITSIZE_Mout_Wdata_ram_out+BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out];
      Mout_Wdata_ram_out_reg_next = noc_to_memory_o[BITSIZE_Mout_Wdata_ram_out+BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out-1:BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out];
      Mout_data_ram_size_out_reg_next = noc_to_memory_o[BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out-1:BITSIZE_Mout_tag_out];  
      Mout_tag_out_reg_next = noc_to_memory_o[BITSIZE_Mout_tag_out-1:0];
    end
    else if(Mout_back_pressure_out)
    begin
      Mout_oe_ram_out_reg_next = Mout_oe_ram_out_reg;
      Mout_we_ram_out_reg_next = Mout_we_ram_out_reg;
      Mout_addr_ram_out_reg_next = Mout_addr_ram_out_reg;
      Mout_Wdata_ram_out_reg_next = Mout_Wdata_ram_out_reg;
      Mout_data_ram_size_out_reg_next = Mout_data_ram_size_out_reg;
      Mout_tag_out_reg_next = Mout_tag_out_reg;
    end
    else
    begin
      Mout_oe_ram_out_reg_next = 0;
      Mout_we_ram_out_reg_next = 0;
      Mout_addr_ram_out_reg_next = 0;
      Mout_Wdata_ram_out_reg_next = 0;
      Mout_data_ram_size_out_reg_next = 0;
      Mout_tag_out_reg_next = 0;
    end
  end
  
  assign Mout_oe_ram_out = use_reg ? Mout_oe_ram_out_reg : (noc_to_memory_o_valid ? (noc_to_memory_o[BITSIZE_Mout_addr_ram_out+BITSIZE_Mout_Wdata_ram_out+BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out] == 1 ? 0 : 1) : 0);
  assign Mout_we_ram_out = use_reg ? Mout_we_ram_out_reg : (noc_to_memory_o_valid ? (noc_to_memory_o[BITSIZE_Mout_addr_ram_out+BITSIZE_Mout_Wdata_ram_out+BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out] == 0 ? 0 : 1) : 0);
  assign Mout_addr_ram_out = use_reg ? Mout_addr_ram_out_reg : (noc_to_memory_o_valid ? noc_to_memory_o[BITSIZE_Mout_addr_ram_out+BITSIZE_Mout_Wdata_ram_out+BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out-1:BITSIZE_Mout_Wdata_ram_out+BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out] : 0);
  assign Mout_Wdata_ram_out = use_reg ? Mout_Wdata_ram_out_reg : (noc_to_memory_o_valid ? noc_to_memory_o[BITSIZE_Mout_Wdata_ram_out+BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out-1:BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out] : 0);
  assign Mout_data_ram_size_out = use_reg ? Mout_data_ram_size_out_reg : (noc_to_memory_o_valid ? noc_to_memory_o[BITSIZE_Mout_data_ram_size_out+BITSIZE_Mout_tag_out-1:BITSIZE_Mout_tag_out] : 0);
  assign Mout_tag_out = use_reg ? Mout_tag_out_reg : (noc_to_memory_o_valid ? noc_to_memory_o[BITSIZE_Mout_tag_out-1:0] : 0);
  assign noc_from_memory_i = M_DataRdy ? {M_tag[NODE_ID_SIZE-1:0],M_Rdata_ram,M_tag[BITSIZE_M_tag-1 : NODE_ID_SIZE]} : 0;
  assign noc_from_memory_i_valid = M_DataRdy ? 1'b1 : 0;
  assign noc_to_memory_o_bp = Mout_back_pressure_out;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2020-2025 Politecnico di Milano
// Author(s): Giovanni Gozzi <giovanni.gozzi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _noc_banked_memory_accelerator_interface_DEFINED
`define _noc_banked_memory_accelerator_interface_DEFINED
`timescale 1ns / 1ps
module noc_banked_memory_accelerator_interface(node_id_dest,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size,
  Mout_tag,
  noc_from_memory_o,
  noc_from_memory_o_valid,
  M_DataRdy_out,
  M_Rdata_ram_out,
  M_tag_out,
  noc_to_memory_i,
  noc_to_memory_i_valid);
  parameter BITSIZE_node_id_dest=1,
    BITSIZE_Mout_addr_ram=1,
    BITSIZE_Mout_Wdata_ram=1,
    BITSIZE_Mout_data_ram_size=1,
    BITSIZE_Mout_tag=1,
    BITSIZE_noc_from_memory_o=1,
    BITSIZE_M_Rdata_ram_out=1,
    BITSIZE_M_tag_out=1,
    BITSIZE_noc_to_memory_i=1,
    NODE_ID_SIZE=0,
    NODE_ID=0,
    BASE_ADDR=0;
  // IN
  input [BITSIZE_node_id_dest-1:0] node_id_dest;
  input Mout_oe_ram;
  input Mout_we_ram;
  input [BITSIZE_Mout_addr_ram-1:0] Mout_addr_ram;
  input [BITSIZE_Mout_Wdata_ram-1:0] Mout_Wdata_ram;
  input [BITSIZE_Mout_data_ram_size-1:0] Mout_data_ram_size;
  input [BITSIZE_Mout_tag-1:0] Mout_tag;
  input [BITSIZE_noc_from_memory_o-1:0] noc_from_memory_o;
  input noc_from_memory_o_valid;
  // OUT
  output M_DataRdy_out;
  output [BITSIZE_M_Rdata_ram_out-1:0] M_Rdata_ram_out;
  output [BITSIZE_M_tag_out-1:0] M_tag_out;
  output [BITSIZE_noc_to_memory_i-1:0] noc_to_memory_i;
  output noc_to_memory_i_valid;
  
  localparam [NODE_ID_SIZE-1:0] NODE_ID_local= NODE_ID;  
  
  assign noc_to_memory_i = Mout_oe_ram ? {node_id_dest,1'b0,Mout_addr_ram,Mout_Wdata_ram,Mout_data_ram_size,Mout_tag,NODE_ID_local} : {node_id_dest,1'b1,Mout_addr_ram,Mout_Wdata_ram,Mout_data_ram_size,Mout_tag,NODE_ID_local};
  assign noc_to_memory_i_valid = (Mout_oe_ram || Mout_we_ram) && Mout_addr_ram >= BASE_ADDR;   
  
  assign M_DataRdy_out = noc_from_memory_o_valid == 1;
  assign M_Rdata_ram_out = (noc_from_memory_o_valid == 1) ? noc_from_memory_o[BITSIZE_M_Rdata_ram_out+BITSIZE_M_tag_out-1:BITSIZE_M_tag_out] : 0;
  assign M_tag_out = (noc_from_memory_o_valid == 1) ? noc_from_memory_o[BITSIZE_M_tag_out-1:0] : 0;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2020-2025 Politecnico di Milano
// Author(s): Giovanni Gozzi <giovanni.gozzi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _Noc_banked_memory_connection_interface_DEFINED
`define _Noc_banked_memory_connection_interface_DEFINED
`timescale 1ns / 1ps
module Noc_banked_memory_connection_interface(clock,
  reset,
  Mout_oe_ram,
  Mout_we_ram,
  node_id_dest,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size,
  Mout_tag,
  Mout_back_pressure,
  M_DataRdy_out,
  M_Rdata_ram_out,
  M_tag_out,
  Mout_oe_ram_out,
  Mout_we_ram_out,
  Mout_addr_ram_out,
  Mout_Wdata_ram_out,
  Mout_data_ram_size_out,
  Mout_tag_out,
  Mout_back_pressure_out,
  M_DataRdy,
  M_Rdata_ram,
  M_tag,
  M_back_pressure);
  parameter BITSIZE_node_id_dest=1, PORTSIZE_node_id_dest=1,
    BITSIZE_Mout_oe_ram=1, PORTSIZE_Mout_oe_ram=1,
    BITSIZE_Mout_we_ram=1, PORTSIZE_Mout_we_ram=1,
    BITSIZE_Mout_addr_ram=1, PORTSIZE_Mout_addr_ram=1,
    BITSIZE_Mout_Wdata_ram=1, PORTSIZE_Mout_Wdata_ram=1,
    BITSIZE_Mout_data_ram_size=1, PORTSIZE_Mout_data_ram_size=1,
    BITSIZE_Mout_tag=1, PORTSIZE_Mout_tag=1,
    BITSIZE_M_DataRdy=1, PORTSIZE_M_DataRdy=1,
    BITSIZE_M_Rdata_ram=1, PORTSIZE_M_Rdata_ram=1,
    BITSIZE_M_tag=1, PORTSIZE_M_tag=1,
    BITSIZE_Mout_oe_ram_out=1, PORTSIZE_Mout_oe_ram_out=1,
    BITSIZE_Mout_we_ram_out=1, PORTSIZE_Mout_we_ram_out=1,
    BITSIZE_Mout_addr_ram_out=1, PORTSIZE_Mout_addr_ram_out=1,
    BITSIZE_Mout_Wdata_ram_out=1, PORTSIZE_Mout_Wdata_ram_out=1,
    BITSIZE_Mout_data_ram_size_out=1, PORTSIZE_Mout_data_ram_size_out=1,
    BITSIZE_Mout_tag_out=1, PORTSIZE_Mout_tag_out=1,
    BITSIZE_M_DataRdy_out=1, PORTSIZE_M_DataRdy_out=1,
    BITSIZE_M_Rdata_ram_out=1, PORTSIZE_M_Rdata_ram_out=1,
    BITSIZE_M_tag_out=1, PORTSIZE_M_tag_out=1,
    NODE_ID_SIZE=0,
    DATA_SIZE_NOC_TO=0,
    DATA_SIZE_NOC_FROM=0,
    ADDRESS_SIZE_NOC=0,
    ADDRESS_EXT_SIZE_NOC=0,
    NOC_NODES=0,
    NOC_COLUMNS=0,
    REGISTERED=0,
    BASE_ADDR=0,
    BITSIZE_Mout_back_pressure=1, PORTSIZE_Mout_back_pressure=1,
    BITSIZE_M_back_pressure=1, PORTSIZE_M_back_pressure=1,
    BITSIZE_Mout_back_pressure_out=1, PORTSIZE_Mout_back_pressure_out=1;
  // IN
  input clock;
  input reset;
  input [PORTSIZE_Mout_oe_ram-1:0] Mout_oe_ram;
  input [PORTSIZE_Mout_we_ram-1:0] Mout_we_ram;
  input [(PORTSIZE_node_id_dest*BITSIZE_node_id_dest)+(-1):0] node_id_dest;
  input [(PORTSIZE_Mout_addr_ram*BITSIZE_Mout_addr_ram)+(-1):0] Mout_addr_ram;
  input [(PORTSIZE_Mout_Wdata_ram*BITSIZE_Mout_Wdata_ram)+(-1):0] Mout_Wdata_ram;
  input [(PORTSIZE_Mout_data_ram_size*BITSIZE_Mout_data_ram_size)+(-1):0] Mout_data_ram_size;
  input [(PORTSIZE_Mout_tag*BITSIZE_Mout_tag)+(-1):0] Mout_tag;
  input [PORTSIZE_Mout_back_pressure_out-1:0] Mout_back_pressure_out;
  input [PORTSIZE_M_DataRdy-1:0] M_DataRdy;
  input [(PORTSIZE_M_Rdata_ram*BITSIZE_M_Rdata_ram)+(-1):0] M_Rdata_ram;
  input [(PORTSIZE_M_tag*BITSIZE_M_tag)+(-1):0] M_tag;
  // OUT
  output [PORTSIZE_Mout_back_pressure-1:0] Mout_back_pressure;
  output [PORTSIZE_M_DataRdy_out-1:0] M_DataRdy_out;
  output [(PORTSIZE_M_Rdata_ram_out*BITSIZE_M_Rdata_ram_out)+(-1):0] M_Rdata_ram_out;
  output [(PORTSIZE_M_tag_out*BITSIZE_M_tag_out)+(-1):0] M_tag_out;
  output [PORTSIZE_Mout_oe_ram_out-1:0] Mout_oe_ram_out;
  output [PORTSIZE_Mout_we_ram_out-1:0] Mout_we_ram_out;
  output [(PORTSIZE_Mout_addr_ram_out*BITSIZE_Mout_addr_ram_out)+(-1):0] Mout_addr_ram_out;
  output [(PORTSIZE_Mout_Wdata_ram_out*BITSIZE_Mout_Wdata_ram_out)+(-1):0] Mout_Wdata_ram_out;
  output [(PORTSIZE_Mout_data_ram_size_out*BITSIZE_Mout_data_ram_size_out)+(-1):0] Mout_data_ram_size_out;
  output [(PORTSIZE_Mout_tag_out*BITSIZE_Mout_tag_out)+(-1):0] Mout_tag_out;
  output [PORTSIZE_M_back_pressure-1:0] M_back_pressure;
  
  wire [((DATA_SIZE_NOC_TO + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC) * NOC_NODES) - 1 :0] noc_to_memory_i;
  wire [((DATA_SIZE_NOC_FROM + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC) * NOC_NODES) - 1 :0] noc_from_memory_i;
  wire [NOC_NODES - 1 :0] noc_to_memory_i_bp;
  wire [NOC_NODES - 1 :0] noc_to_memory_i_valid;
  wire [NOC_NODES - 1 :0] noc_from_memory_i_valid;
  wire [NOC_NODES - 1 :0] noc_to_memory_o_bp;
  wire [((DATA_SIZE_NOC_TO + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC) * NOC_NODES) - 1 :0] noc_to_memory_o;
  wire [((DATA_SIZE_NOC_FROM + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC) * NOC_NODES) - 1 :0] noc_from_memory_o;
  wire [NOC_NODES - 1 :0] noc_to_memory_o_valid;
  wire [NOC_NODES - 1 :0] noc_from_memory_o_valid;
  
  minimal_noc #(.BITSIZE_i(DATA_SIZE_NOC_TO + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC), 
  .PORTSIZE_i(NOC_NODES),
  .BITSIZE_i_valid(1),
  .PORTSIZE_i_valid(NOC_NODES),
  .BITSIZE_i_bp(1),
  .PORTSIZE_i_bp(NOC_NODES),
  .BITSIZE_o(DATA_SIZE_NOC_TO + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC),
  .PORTSIZE_o(NOC_NODES),
  .BITSIZE_o_valid(1),
  .PORTSIZE_o_valid(NOC_NODES),
  .BITSIZE_o_bp(1),
  .PORTSIZE_o_bp(NOC_NODES),
  .REGISTERED(REGISTERED),
  .N_NODES_COL(NOC_COLUMNS),
  .N_NODES(NOC_NODES),
  .BITSIZE_DATA(DATA_SIZE_NOC_TO),
  .BITSIZE_ADDR(ADDRESS_SIZE_NOC),
  .BITSIZE_ADDR_EXT(ADDRESS_EXT_SIZE_NOC)) noc_to_memory (.clock(clock),
  .reset(reset),
  .i(noc_to_memory_i),
  .i_valid(noc_to_memory_i_valid),
  .i_bp(noc_to_memory_i_bp),
  .o(noc_to_memory_o),
  .o_valid(noc_to_memory_o_valid),
  .o_bp(noc_to_memory_o_bp));
  minimal_noc #(.BITSIZE_i(DATA_SIZE_NOC_FROM + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC),
  .PORTSIZE_i(NOC_NODES),
  .BITSIZE_i_valid(1),
  .PORTSIZE_i_valid(NOC_NODES),
  .BITSIZE_i_bp(1),
  .PORTSIZE_i_bp(NOC_NODES),
  .BITSIZE_o(DATA_SIZE_NOC_FROM + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC),
  .PORTSIZE_o(NOC_NODES),
  .BITSIZE_o_valid(1),
  .PORTSIZE_o_valid(NOC_NODES),
  .BITSIZE_o_bp(1),
  .PORTSIZE_o_bp(NOC_NODES),
  .REGISTERED(REGISTERED),
  .N_NODES_COL(NOC_COLUMNS),
  .N_NODES(NOC_NODES),
  .BITSIZE_DATA(DATA_SIZE_NOC_FROM),
  .BITSIZE_ADDR(ADDRESS_SIZE_NOC),
  .BITSIZE_ADDR_EXT(ADDRESS_EXT_SIZE_NOC)) noc_from_memory (.clock(clock),
  .reset(reset),
  .i(noc_from_memory_i),
  .i_valid(noc_from_memory_i_valid),
  .i_bp(M_back_pressure),
  .o(noc_from_memory_o),
  .o_valid(noc_from_memory_o_valid),
  .o_bp({NOC_NODES{1'b0}}));
  
  generate
    genvar i;
    for (i = 0; i < NOC_NODES; i = i + 1) 
    begin : ni
      noc_banked_memory_accelerator_interface #(.NODE_ID(i),
      .NODE_ID_SIZE(NODE_ID_SIZE),
      .BASE_ADDR(BASE_ADDR),
      .BITSIZE_node_id_dest(BITSIZE_node_id_dest),
      .BITSIZE_Mout_addr_ram(BITSIZE_Mout_addr_ram),
      .BITSIZE_Mout_Wdata_ram(BITSIZE_Mout_Wdata_ram),
      .BITSIZE_Mout_data_ram_size(BITSIZE_Mout_data_ram_size),
      .BITSIZE_Mout_tag(BITSIZE_Mout_tag),
      .BITSIZE_noc_to_memory_i(DATA_SIZE_NOC_TO + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC),
      .BITSIZE_noc_from_memory_o(DATA_SIZE_NOC_FROM),
      .BITSIZE_M_Rdata_ram_out(BITSIZE_M_Rdata_ram_out),
      .BITSIZE_M_tag_out(BITSIZE_M_tag_out)) noc_interface_accelerator (.Mout_oe_ram(Mout_oe_ram[i]),
      .Mout_we_ram(Mout_we_ram[i]),
      .node_id_dest(node_id_dest[i*BITSIZE_node_id_dest+:BITSIZE_node_id_dest]),
      .Mout_addr_ram(Mout_addr_ram[i*BITSIZE_Mout_addr_ram+:BITSIZE_Mout_addr_ram]),
      .Mout_Wdata_ram(Mout_Wdata_ram[i*BITSIZE_Mout_Wdata_ram+:BITSIZE_Mout_Wdata_ram]),
      .Mout_data_ram_size(Mout_data_ram_size[i*BITSIZE_Mout_data_ram_size+:BITSIZE_Mout_data_ram_size]),
      .Mout_tag(Mout_tag[i*BITSIZE_Mout_tag+:BITSIZE_Mout_tag]),
      .M_DataRdy_out(M_DataRdy_out[i]),
      .M_Rdata_ram_out(M_Rdata_ram_out[i*BITSIZE_M_Rdata_ram_out+:BITSIZE_M_Rdata_ram_out]),
      .M_tag_out(M_tag_out[i*BITSIZE_M_tag_out+:BITSIZE_M_tag_out]),
      .noc_to_memory_i(noc_to_memory_i[i*(DATA_SIZE_NOC_TO + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC) +: DATA_SIZE_NOC_TO + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC]),
      .noc_to_memory_i_valid(noc_to_memory_i_valid[i]),
      .noc_from_memory_o(noc_from_memory_o[i*(DATA_SIZE_NOC_FROM + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC) +: DATA_SIZE_NOC_FROM]),
      .noc_from_memory_o_valid(noc_from_memory_o_valid[i]));
      noc_banked_memory_memory_interface #(.NODE_ID_SIZE(NODE_ID_SIZE),
      .BITSIZE_noc_to_memory_o(DATA_SIZE_NOC_TO + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC),
      .BITSIZE_noc_from_memory_i(DATA_SIZE_NOC_FROM + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC),
      .BITSIZE_M_Rdata_ram(BITSIZE_M_Rdata_ram),
      .BITSIZE_M_tag(BITSIZE_M_tag),
      .BITSIZE_Mout_addr_ram_out(BITSIZE_Mout_addr_ram_out),
      .BITSIZE_Mout_Wdata_ram_out(BITSIZE_Mout_Wdata_ram_out),
      .BITSIZE_Mout_data_ram_size_out(BITSIZE_Mout_data_ram_size_out),
      .BITSIZE_Mout_tag_out(BITSIZE_Mout_tag_out)) noc_interface_memory (.clock(clock),
      .reset(reset),
      .M_DataRdy(M_DataRdy[i]),
      .M_Rdata_ram(M_Rdata_ram[i*BITSIZE_M_Rdata_ram+:BITSIZE_M_Rdata_ram]),
      .M_tag(M_tag[i*BITSIZE_M_tag+:BITSIZE_M_tag]),
      .Mout_oe_ram_out(Mout_oe_ram_out[i]),
      .Mout_we_ram_out(Mout_we_ram_out[i]),
      .Mout_addr_ram_out(Mout_addr_ram_out[i*BITSIZE_Mout_addr_ram_out+:BITSIZE_Mout_addr_ram_out]),
      .Mout_Wdata_ram_out(Mout_Wdata_ram_out[i*BITSIZE_Mout_Wdata_ram_out+:BITSIZE_Mout_Wdata_ram_out]),
      .Mout_data_ram_size_out(Mout_data_ram_size_out[i*BITSIZE_Mout_data_ram_size_out+:BITSIZE_Mout_data_ram_size_out]),
      .Mout_tag_out(Mout_tag_out[i*BITSIZE_Mout_tag_out+:BITSIZE_Mout_tag_out]),
      .noc_to_memory_o(noc_to_memory_o[i*(DATA_SIZE_NOC_TO + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC)+: DATA_SIZE_NOC_TO + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC]),
      .noc_to_memory_o_valid(noc_to_memory_o_valid[i]),
      .noc_to_memory_o_bp(noc_to_memory_o_bp[i]),
      .Mout_back_pressure_out(Mout_back_pressure_out[i]),
      .noc_from_memory_i(noc_from_memory_i[i*(DATA_SIZE_NOC_FROM + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC)+: DATA_SIZE_NOC_FROM + ADDRESS_SIZE_NOC + ADDRESS_EXT_SIZE_NOC]),
      .noc_from_memory_i_valid(noc_from_memory_i_valid[i]));
    end
  endgenerate
  
  assign Mout_back_pressure = noc_to_memory_i_bp;
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2015-2025 Politecnico di Milano
// Author(s): Giovanni Gozzi <giovanni.gozzi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _noc_mapping_unit_DEFINED
`define _noc_mapping_unit_DEFINED
`timescale 1ns / 1ps
module noc_mapping_unit(selector,
  in1,
  out1);
  parameter SELECTOR_START=0,
    SELECTOR_END=0,
    BITSIZE_selector=1,
    BITSIZE_in1=1, PORTSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_selector-1:0] selector;
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  
  wire [BITSIZE_in1-1:0] inputarray [0:PORTSIZE_in1-1];
  genvar i;
  generate
  for (i=0; i < PORTSIZE_in1; i=i+1)
    begin : MUX_pack_block
        assign inputarray[i] = in1[i*BITSIZE_in1 +: BITSIZE_in1];
    end
  endgenerate
  
  generate 
    if(SELECTOR_START == SELECTOR_END)
    begin
      assign out1 = inputarray[selector[SELECTOR_START]];
    end
    else
    begin
      assign out1 = inputarray[selector[SELECTOR_START - 1: SELECTOR_END]];
    end
  endgenerate
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2015-2025 Politecnico di Milano
// Author(s): Giovanni Gozzi <giovanni.gozzi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _noc_addr_adapter_DEFINED
`define _noc_addr_adapter_DEFINED
`timescale 1ns / 1ps
module noc_addr_adapter(in1,
  out1);
  parameter BUNDLE_START=0,
    BUNDLE_END=0,
    BANK_START=0,
    BANK_END=0,
    BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  
  generate 
    if(BUNDLE_START == BUNDLE_END)
    begin
      assign out1 = {in1[BITSIZE_in1-1:BANK_START],in1[BANK_END-1:0]};
    end
    else
    begin
      assign out1 = {in1[BITSIZE_in1-1:BUNDLE_START],in1[BUNDLE_END-1:BANK_START],in1[BANK_END-1:0]};
    end
  endgenerate
endmodule
`endif

// This component is part of the PANDA/BAMBU IP LIBRARY
// Copyright (C) 2023-2025 Politecnico di Milano
// Author(s): Giovanni Gozzi <giovanni.gozzi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _MinimalAXI4Adapter_DEFINED
`define _MinimalAXI4Adapter_DEFINED
`timescale 1ns / 1ps
module MinimalAXI4Adapter(clock,
  reset,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size,
  Mout_tag,
  Mout_back_pressure,
  M_DataRdy,
  M_Rdata_ram,
  M_back_pressure,
  M_tag,
  m_axi_arid,
  m_axi_araddr,
  m_axi_arlen,
  m_axi_arsize,
  m_axi_arburst,
  m_axi_arlock,
  m_axi_arcache,
  m_axi_arprot,
  m_axi_arqos,
  m_axi_arregion,
  m_axi_aruser,
  m_axi_arvalid,
  m_axi_arready,
  m_axi_rid,
  m_axi_rdata,
  m_axi_rresp,
  m_axi_rlast,
  m_axi_rvalid,
  m_axi_rready,
  m_axi_awid,
  m_axi_awaddr,
  m_axi_awlen,
  m_axi_awsize,
  m_axi_awburst,
  m_axi_awlock,
  m_axi_awcache,
  m_axi_awprot,
  m_axi_awqos,
  m_axi_awregion,
  m_axi_awuser,
  m_axi_awvalid,
  m_axi_awready,
  m_axi_wdata,
  m_axi_wstrb,
  m_axi_wlast,
  m_axi_wvalid,
  m_axi_wready,
  m_axi_wuser,
  m_axi_bid,
  m_axi_bresp,
  m_axi_bvalid,
  m_axi_bready);
  parameter BURST_TYPE=0,
    BITSIZE_Mout_addr_ram=1,
    BITSIZE_Mout_Wdata_ram=1,
    BITSIZE_Mout_data_ram_size=1,
    BITSIZE_Mout_tag=1,
    BITSIZE_M_Rdata_ram=1,
    BITSIZE_M_tag=1,
    BITSIZE_m_axi_arid=1,
    BITSIZE_m_axi_araddr=1,
    BITSIZE_m_axi_arlen=1,
    BITSIZE_m_axi_arsize=3,
    BITSIZE_m_axi_arburst=2,
    BITSIZE_m_axi_arcache=4,
    BITSIZE_m_axi_arprot=3,
    BITSIZE_m_axi_arqos=4,
    BITSIZE_m_axi_arregion=4,
    BITSIZE_m_axi_aruser=1,
    BITSIZE_m_axi_rid=1,
    BITSIZE_m_axi_rdata=1,
    BITSIZE_m_axi_rresp=2,
    BITSIZE_m_axi_awid=1,
    BITSIZE_m_axi_awaddr=1,
    BITSIZE_m_axi_awlen=1,
    BITSIZE_m_axi_awsize=3,
    BITSIZE_m_axi_awburst=2,
    BITSIZE_m_axi_awcache=4,
    BITSIZE_m_axi_awprot=3,
    BITSIZE_m_axi_awqos=4,
    BITSIZE_m_axi_awregion=4,
    BITSIZE_m_axi_awuser=1,
    BITSIZE_m_axi_wdata=1,
    BITSIZE_m_axi_wstrb=1,
    BITSIZE_m_axi_wuser=1,
    BITSIZE_m_axi_bid=1,
    BITSIZE_m_axi_bresp=2;
  // IN
  input clock;
  input reset;
  input Mout_oe_ram;
  input Mout_we_ram;
  input [BITSIZE_Mout_addr_ram-1:0] Mout_addr_ram;
  input [BITSIZE_Mout_Wdata_ram-1:0] Mout_Wdata_ram;
  input [BITSIZE_Mout_data_ram_size-1:0] Mout_data_ram_size;
  input [BITSIZE_Mout_tag-1:0] Mout_tag;
  input M_back_pressure;
  input m_axi_arready;
  input [BITSIZE_m_axi_rid-1:0] m_axi_rid;
  input [BITSIZE_m_axi_rdata-1:0] m_axi_rdata;
  input [BITSIZE_m_axi_rresp-1:0] m_axi_rresp;
  input m_axi_rlast;
  input m_axi_rvalid;
  input m_axi_awready;
  input m_axi_wready;
  input [BITSIZE_m_axi_bid-1:0] m_axi_bid;
  input [BITSIZE_m_axi_bresp-1:0] m_axi_bresp;
  input m_axi_bvalid;
  // OUT
  output Mout_back_pressure;
  output M_DataRdy;
  output [BITSIZE_M_Rdata_ram-1:0] M_Rdata_ram;
  output [BITSIZE_M_tag-1:0] M_tag;
  output [BITSIZE_m_axi_arid-1:0] m_axi_arid;
  output [BITSIZE_m_axi_araddr-1:0] m_axi_araddr;
  output [BITSIZE_m_axi_arlen-1:0] m_axi_arlen;
  output [BITSIZE_m_axi_arsize-1:0] m_axi_arsize;
  output [BITSIZE_m_axi_arburst-1:0] m_axi_arburst;
  output m_axi_arlock;
  output [BITSIZE_m_axi_arcache-1:0] m_axi_arcache;
  output [BITSIZE_m_axi_arprot-1:0] m_axi_arprot;
  output [BITSIZE_m_axi_arqos-1:0] m_axi_arqos;
  output [BITSIZE_m_axi_arregion-1:0] m_axi_arregion;
  output [BITSIZE_m_axi_aruser-1:0] m_axi_aruser;
  output m_axi_arvalid;
  output m_axi_rready;
  output [BITSIZE_m_axi_awid-1:0] m_axi_awid;
  output [BITSIZE_m_axi_awaddr-1:0] m_axi_awaddr;
  output [BITSIZE_m_axi_awlen-1:0] m_axi_awlen;
  output [BITSIZE_m_axi_awsize-1:0] m_axi_awsize;
  output [BITSIZE_m_axi_awburst-1:0] m_axi_awburst;
  output m_axi_awlock;
  output [BITSIZE_m_axi_awcache-1:0] m_axi_awcache;
  output [BITSIZE_m_axi_awprot-1:0] m_axi_awprot;
  output [BITSIZE_m_axi_awqos-1:0] m_axi_awqos;
  output [BITSIZE_m_axi_awregion-1:0] m_axi_awregion;
  output [BITSIZE_m_axi_awuser-1:0] m_axi_awuser;
  output m_axi_awvalid;
  output [BITSIZE_m_axi_wdata-1:0] m_axi_wdata;
  output [BITSIZE_m_axi_wstrb-1:0] m_axi_wstrb;
  output m_axi_wlast;
  output m_axi_wvalid;
  output [BITSIZE_m_axi_wuser-1:0] m_axi_wuser;
  output m_axi_bready;
  
  assign m_axi_arlen = 0;
  assign m_axi_arburst = BURST_TYPE;
  assign m_axi_arlock = 0;
  assign m_axi_arcache = 0;
  assign m_axi_arprot = 0;
  assign m_axi_arqos = 0;
  assign m_axi_awlen = 0;
  assign m_axi_awburst = BURST_TYPE;
  assign m_axi_awlock = 0;
  assign m_axi_awcache = 0;
  assign m_axi_awprot = 0;
  assign m_axi_awqos = 0;
  assign m_axi_wlast = 1;
  
  `ifndef _SIM_HAVE_CLOG2
    `define CLOG2(x) \
      (x <= 2) ? 1 : \
      (x <= 4) ? 2 : \
      (x <= 8) ? 3 : \
      (x <= 16) ? 4 : \
      (x <= 32) ? 5 : \
      (x <= 64) ? 6 : \
      (x <= 128) ? 7 : \
      -1
  `endif
  
  wire [2:0] size_next;
  
  generate
    `ifdef _SIM_HAVE_CLOG2
      assign size_next = $clog2(Mout_data_ram_size >> 3);
    `else
      assign size_next = `CLOG2(Mout_data_ram_size >> 3);
    `endif
  endgenerate
  
  reg Mout_back_pressure_reg;
  reg double_answer_first;
  wire double_answer_first_next;
  reg double_answer_second;
  wire double_answer_second_next;
  
  reg m_axi_awvalid_reg, m_axi_awvalid_next;
  reg m_axi_wvalid_reg, m_axi_wvalid_next;
  reg m_axi_arvalid_reg, m_axi_arvalid_next;
  
  always @(*)
  begin
    Mout_back_pressure_reg = 0;
    if(m_axi_awvalid_reg && !m_axi_awready)
    begin
      Mout_back_pressure_reg = 1;
    end
    else if(m_axi_wvalid_reg && !m_axi_wready)
    begin
      Mout_back_pressure_reg = 1;
    end
    else if(m_axi_arvalid_reg && !m_axi_arready)
    begin
      Mout_back_pressure_reg = 1;
    end
  end
  
  assign Mout_back_pressure = Mout_back_pressure_reg;
  
  reg M_back_pressure_old;
  reg [BITSIZE_M_tag-1:0] m_axi_bid_reg;
  wire [BITSIZE_M_tag-1:0] m_axi_bid_reg_next;
  reg [BITSIZE_M_tag-1:0] m_axi_rid_reg;
  wire [BITSIZE_M_tag-1:0] m_axi_rid_reg_next;
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      M_back_pressure_old <= 0;
    end
    else
    begin
      M_back_pressure_old <= M_back_pressure;
    end
  end
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      m_axi_bid_reg <= 0;
      m_axi_rid_reg <= 0;
    end
    else
    begin
      m_axi_bid_reg <= m_axi_bid_reg_next;
      m_axi_rid_reg <= m_axi_rid_reg_next;
    end
  end
  
  assign m_axi_bid_reg_next = (m_axi_bvalid && m_axi_bready) ? m_axi_bid : m_axi_bid_reg;
  assign m_axi_rid_reg_next = (m_axi_rvalid && m_axi_rready) ? m_axi_rid : m_axi_rid_reg;
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      m_axi_awvalid_reg <= 0;
      m_axi_wvalid_reg <= 0;
    end
    else 
    begin
      m_axi_awvalid_reg <= m_axi_awvalid_next;
      m_axi_wvalid_reg <= m_axi_wvalid_next;
    end 
  end
  
  always @(*)
  begin
    m_axi_awvalid_next = m_axi_awvalid_reg;
    m_axi_wvalid_next = m_axi_wvalid_reg;
    if(Mout_we_ram && !Mout_back_pressure_reg)
    begin
      m_axi_awvalid_next = 1;
      m_axi_wvalid_next = 1;
    end
    else
    begin
      if(m_axi_awready)
      begin
        m_axi_awvalid_next = 0;  
      end
      if(m_axi_wready)
      begin
        m_axi_wvalid_next = 0;  
      end
    end
  end
  
  assign m_axi_wvalid = m_axi_wvalid_reg;
  assign m_axi_awvalid = m_axi_awvalid_reg;
  
  reg [BITSIZE_Mout_Wdata_ram-1:0] m_axi_wdata_reg, m_axi_wdata_next;
  reg [BITSIZE_m_axi_wstrb-1:0] m_axi_wstrb_reg, m_axi_wstrb_next;
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      m_axi_wdata_reg <= 0;
      m_axi_wstrb_reg <= 0;
    end
    else
    begin
      m_axi_wdata_reg <= m_axi_wdata_next;
      m_axi_wstrb_reg <= m_axi_wstrb_next;
    end
  end
  
  always @(*)
  begin
    m_axi_wdata_next = m_axi_wdata_reg;
    m_axi_wstrb_next = m_axi_wstrb_reg;
    if(Mout_we_ram && (!m_axi_wvalid_reg || m_axi_wready))
    begin
      m_axi_wdata_next = Mout_Wdata_ram;
      m_axi_wstrb_next = ((1 << (Mout_data_ram_size >> 3)) - 1);
    end
  end
  
  assign m_axi_wdata = m_axi_wdata_reg; 
  assign m_axi_wstrb = m_axi_wstrb_reg;
  
  reg [BITSIZE_m_axi_awaddr-1:0] m_axi_awaddr_reg, m_axi_awaddr_next;
  reg [BITSIZE_m_axi_awsize-1:0] m_axi_awsize_reg, m_axi_awsize_next;
  reg [BITSIZE_m_axi_awid-1:0] m_axi_awid_reg, m_axi_awid_next;
  
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      m_axi_awaddr_reg <= 0;
      m_axi_awid_reg <= 0;
      m_axi_awsize_reg <= 0;
    end
    else
    begin
      m_axi_awaddr_reg <= m_axi_awaddr_next;
      m_axi_awid_reg <= m_axi_awid_next;
      m_axi_awsize_reg <= m_axi_awsize_next;
    end
  end
  
  always @(*)
  begin
    if(Mout_we_ram && (!m_axi_awvalid_reg || m_axi_awready))
    begin
      m_axi_awaddr_next = Mout_addr_ram;
      m_axi_awid_next = Mout_tag;
      m_axi_awsize_next = size_next;
    end
    else
    begin
      m_axi_awaddr_next = m_axi_awaddr_reg;
      m_axi_awid_next = m_axi_awid_reg;
      m_axi_awsize_next = m_axi_awsize_reg;
    end
  end
  
  assign m_axi_awaddr = m_axi_awaddr_reg;
  assign m_axi_awid = m_axi_awid_reg;
  assign m_axi_awsize = m_axi_awsize_reg;
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      m_axi_arvalid_reg <= 0;
    end
    else 
    begin
      m_axi_arvalid_reg <= m_axi_arvalid_next;
    end 
  end
  
  always @(*)
  begin
    m_axi_arvalid_next = m_axi_arvalid_reg;
    if(Mout_oe_ram && !Mout_back_pressure_reg)
    begin
      m_axi_arvalid_next = 1;
    end
    else if(m_axi_arready)
    begin
      m_axi_arvalid_next = 0;  
    end
  end
  
  assign m_axi_arvalid = m_axi_arvalid_reg;
  
  reg [BITSIZE_m_axi_araddr-1:0] m_axi_araddr_reg, m_axi_araddr_next;
  reg [BITSIZE_m_axi_arsize-1:0] m_axi_arsize_reg, m_axi_arsize_next;
  reg [BITSIZE_m_axi_awid-1:0] m_axi_arid_reg, m_axi_arid_next;
  
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      m_axi_araddr_reg <= 0;
      m_axi_arid_reg <= 0;
      m_axi_arsize_reg <= 0;
    end
    else
    begin
      m_axi_araddr_reg <= m_axi_araddr_next;
      m_axi_arid_reg <= m_axi_arid_next;
      m_axi_arsize_reg <= m_axi_arsize_next;
    end
  end
  
  always @(*)
  begin
    m_axi_araddr_next = m_axi_araddr_reg;
    m_axi_arid_next = m_axi_arid_reg;
    m_axi_arsize_next = m_axi_arsize_reg;
    if(Mout_oe_ram && (!m_axi_arvalid_reg || m_axi_arready))
    begin
      m_axi_araddr_next = Mout_addr_ram;
      m_axi_arid_next = Mout_tag;
      m_axi_arsize_next = size_next;
    end
  end
  
  assign m_axi_araddr = m_axi_araddr_reg;
  assign m_axi_arid = m_axi_arid_reg;
  assign m_axi_arsize = m_axi_arsize_reg;
  
  reg M_DataRdy_reg;
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      M_DataRdy_reg <= 0;
    end
    else
    begin
      M_DataRdy_reg <= M_back_pressure || double_answer_first_next || double_answer_second_next;
    end
  end
  
  assign M_DataRdy = (m_axi_bvalid && m_axi_bready) || (m_axi_rvalid && m_axi_rready) || M_DataRdy_reg;
  
  reg [BITSIZE_M_Rdata_ram-1:0] M_Rdata_ram_reg;
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      M_Rdata_ram_reg <= 0;
    end
    else 
    begin
      M_Rdata_ram_reg <= M_Rdata_ram;
    end
  end
  
  
  assign M_Rdata_ram = m_axi_rvalid & m_axi_rready ? m_axi_rdata : M_Rdata_ram_reg;
  
  reg m_axi_bready_reg;
  reg m_axi_rready_reg;
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      m_axi_rready_reg <= 0;
      m_axi_bready_reg <= 0;
    end
    else if(M_back_pressure)
    begin
      m_axi_rready_reg <= 0;
      m_axi_bready_reg <= 0;
    end
    else if(double_answer_first_next || double_answer_second_next)
    begin
      m_axi_bready_reg <= 0;
      m_axi_rready_reg <= 0;
    end
    else
    begin
      m_axi_rready_reg <= 1;
      m_axi_bready_reg <= 1;
    end
  end
  
  assign m_axi_bready = m_axi_bready_reg;
  assign m_axi_rready = m_axi_rready_reg;
  
  reg [BITSIZE_M_tag-1:0] M_tag_reg, M_tag_next;
  
  always @(posedge clock )
  begin
    if(reset == 1'b0)
    begin
      M_tag_reg <= 0;
      double_answer_first <= 0;
      double_answer_second <= 0;
    end
    else
    begin
      M_tag_reg <= M_tag_next;
      double_answer_first <= double_answer_first_next; 
      double_answer_second <= double_answer_second_next;   
    end
  end
  
  assign double_answer_first_next = (M_back_pressure && (m_axi_rready && m_axi_rvalid && m_axi_bready && m_axi_bvalid)) || (M_back_pressure && double_answer_first);
  assign double_answer_second_next = (m_axi_rready && m_axi_rvalid && m_axi_bready && m_axi_bvalid) || (!double_answer_first_next && double_answer_first) || (M_back_pressure && double_answer_second);
  
  always @(*)
  begin
    if(M_back_pressure_old)
    begin
      M_tag_next = M_tag_reg;
    end
    else if(double_answer_first)
    begin
      M_tag_next = m_axi_rid_reg;
    end
    else if(double_answer_second)
    begin
      M_tag_next = m_axi_bid_reg;
    end
    else if(m_axi_rvalid && m_axi_rready)
    begin
      M_tag_next = m_axi_rid;
    end
    else if(m_axi_bvalid && m_axi_bready)
    begin
      M_tag_next = m_axi_bid;
    end
    else
    begin
      M_tag_next = 0;
    end
  end
  
  assign M_tag = M_tag_next;
  
  // synthesis translate_off
  always @(posedge clock)
  begin
    if(m_axi_bresp != 0 || m_axi_rresp !=0)
    begin
      $display("ERROR: Sim: Abort incorret AXI answer from slave ");
      $finish;
    end
  end
  // synthesis translate_on
endmodule
`endif


