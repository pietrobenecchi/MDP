// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2025.07 - Revision 23d1e7e2d41a5e7bfa481d69b0cdebe2e88eac1e-dev/private - Date 2025-12-12T10:37:43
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


