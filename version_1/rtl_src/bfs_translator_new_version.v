`timescale 1ns / 1ps
module bfs_translator#
  (
    parameter C_S_AXI_CONTROL_DATA_WIDTH = 32,
    parameter C_S_AXI_CONTROL_ADDR_WIDTH = 8,
    parameter C_WSTRB_WIDTH = 4
  )
  (
    // Inputs
    input wire ap_clk,                        // clock
    input wire ap_rst_n,                      // reset (active low)
    input ap_ready,                           // needed to process ap_start
    input ap_done,                            // needed for AP_CTRL

    // write address channel
    input wire s_axi_control_AWVALID,         // write address valid
    input wire [C_S_AXI_CONTROL_ADDR_WIDTH-1:0] s_axi_control_AWADDR, // write address
    // write data channel
    input wire s_axi_control_WVALID,          // write data valid
    input wire [C_S_AXI_CONTROL_DATA_WIDTH-1:0] s_axi_control_WDATA,  // write data
    input wire [C_S_AXI_CONTROL_DATA_WIDTH/8-1:0] s_axi_control_WSTRB, // write strobes
    // write responde channel
    input wire s_axi_control_BREADY,          // write response ready

    // read address channel
    input wire s_axi_control_ARVALID,         // read address valid
    input wire [C_S_AXI_CONTROL_ADDR_WIDTH-1:0] s_axi_control_ARADDR, // read address
    input wire s_axi_control_RREADY,          // read response ready


    // Outputs
    // write address channel
    output wire s_axi_control_AWREADY,         // write address ready
    // write data channel
    output wire s_axi_control_WREADY,          // write data ready
    // write response channel
    output wire [1:0] s_axi_control_BRESP,     // write response
    output wire s_axi_control_BVALID,          // write response valid
    // read data channel
    output wire s_axi_control_ARREADY,         // read address ready
    output wire [C_S_AXI_CONTROL_DATA_WIDTH-1:0] s_axi_control_RDATA, // read data
    output wire [1:0] s_axi_control_RRESP,     // read response
    output wire s_axi_control_RVALID,          // read valid
    
    // OUTPUTS FOR BAMBU MODULE
    output wire [31:0] nodes,
    output wire [31:0] edges,
    output wire [31:0] starting_node,
    output wire [31:0] level,
    output wire [31:0] level_counts,
    output wire [31:0] queue1, 
    output wire [31:0] queue2,
    output wire ap_start
    );

localparam
  // addresses corresponding to data regs
  ADDR_NODES = 8'h10,
  ADDR_EDGES = 8'h18,
  ADDR_STARTING_NODE = 8'h20,
  ADDR_LEVEL = 8'h28,
  ADDR_LEVEL_COUNTS = 8'h30,
  ADDR_QUEUE1        = 8'h38,  
  ADDR_QUEUE2        = 8'h40,  
  //address to read auto restart and restart registers
  ADDR_AP_CTRL = 6'h00,
  WRIDLE           = 2'd0,
  WRDATA           = 2'd1,
  WRRESP           = 2'd2,
  WRRESET          = 2'd3,
  RDIDLE           = 2'd0,
  RDDATA           = 2'd1,
  RDRESET          = 2'd2,
  ADDR_BITS                =  C_S_AXI_CONTROL_ADDR_WIDTH;
  

    //------------------------Local signal-------------------
    reg  [1:0]                    wstate = WRRESET;
    reg  [1:0]                    wnext;
    reg  [ADDR_BITS-1:0]          waddr;
    wire [C_S_AXI_CONTROL_DATA_WIDTH-1:0] wmask;
    wire                          aw_hs;
    wire                          w_hs;
    reg  [1:0]                    rstate = RDRESET;
    reg  [1:0]                    rnext;
    reg  [C_S_AXI_CONTROL_DATA_WIDTH-1:0] rdata;
    wire                          ar_hs;
    wire [ADDR_BITS-1:0]          raddr;
    // internal registers
    reg [C_S_AXI_CONTROL_DATA_WIDTH-1:0] reg_nodes ;
    reg [C_S_AXI_CONTROL_DATA_WIDTH - 1:0] reg_edges;
    reg [C_S_AXI_CONTROL_DATA_WIDTH - 1:0] reg_starting_node;
    reg [C_S_AXI_CONTROL_DATA_WIDTH - 1:0] reg_level;
    reg [C_S_AXI_CONTROL_DATA_WIDTH - 1:0] reg_level_counts;
    reg [C_S_AXI_CONTROL_DATA_WIDTH-1:0] reg_queue1;     
    reg [C_S_AXI_CONTROL_DATA_WIDTH-1:0] reg_queue2;
    
    reg        busy_flag;          // 1 while the accelerator is running
    reg        int_ap_start = 1'b0;       // bit-0 (COH)
    reg        int_auto_restart = 1'b0;   // bit-7
    reg        int_ap_ready = 1'b0;       // bit-3 (COR)
    reg int_task_ap_done = 1'b0;    // bit-1 (sticky until SW reads)
    reg auto_restart_status = 1'b0; // true *while* we are in auto-restart mode

    assign ap_start = int_ap_start;
    

    //------------------------AXI write fsm------------------
assign s_axi_control_AWREADY = (wstate == WRIDLE);
assign s_axi_control_WREADY  = (wstate == WRDATA);
assign s_axi_control_BRESP   = 2'b00;  // OKAY
assign s_axi_control_BVALID  = (wstate == WRRESP);
assign wmask   = { {8{s_axi_control_WSTRB[3]}}, {8{s_axi_control_WSTRB[2]}}, {8{s_axi_control_WSTRB[1]}}, {8{s_axi_control_WSTRB[0]}} };
assign aw_hs   = s_axi_control_AWVALID & s_axi_control_AWREADY;
assign w_hs    = s_axi_control_WVALID & s_axi_control_WREADY;
// function parameters passed as output
assign nodes = reg_nodes ;
assign edges = reg_edges;
assign starting_node = reg_starting_node;
assign level = reg_level;
assign level_counts = reg_level_counts;
assign queue1 = reg_queue1;
assign queue2 = reg_queue2;

// wstate
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        wstate <= WRRESET;
    else // assume clk always enabled 
        wstate <= wnext;
end

// wnext
always @(*) begin
    case (wstate)
        WRIDLE:
            if (s_axi_control_AWVALID)
                wnext = WRDATA;
            else
                wnext = WRIDLE;
        WRDATA:
            if (s_axi_control_WVALID)
                wnext = WRRESP;
            else
                wnext = WRDATA;
        WRRESP:
            if (s_axi_control_BREADY)
                wnext = WRIDLE;
            else
                wnext = WRRESP;
        default:
            wnext = WRIDLE;
    endcase
end

// waddr
always @(posedge ap_clk) begin
    if (aw_hs)
        waddr <= {s_axi_control_AWADDR[ADDR_BITS-1:2], {2{1'b0}}};
end

  //------------------------AXI read fsm-------------------
assign s_axi_control_ARREADY = (rstate == RDIDLE);
assign s_axi_control_RDATA   = rdata;
assign s_axi_control_RRESP   = 2'b00;  // OKAY
assign s_axi_control_RVALID  = (rstate == RDDATA);
assign ar_hs   = s_axi_control_ARVALID & s_axi_control_ARREADY;
assign raddr   = s_axi_control_ARADDR[ADDR_BITS-1:0];

// rstate
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        rstate <= RDRESET;
    else
        rstate <= rnext;
end

// rnext
always @(*) begin
    case (rstate)
        RDIDLE:
            if (s_axi_control_ARVALID)
                rnext = RDDATA;
            else
                rnext = RDIDLE;
        RDDATA:
            if (s_axi_control_RREADY & s_axi_control_RVALID)
                rnext = RDIDLE;
            else
                rnext = RDDATA;
        default:
            rnext = RDIDLE;
    endcase
end

// rdata
always @(posedge ap_clk) begin
    if (ar_hs) begin
        rdata <= 'b0;
        case (raddr)
            ADDR_AP_CTRL: begin
                rdata[0] <= int_ap_start;
                rdata[1] <= int_task_ap_done; // software visible done
                rdata[2] <= ~busy_flag; // equivalent to int_ap_idle
                rdata[3] <= int_ap_ready; 
                rdata[4] <= 0; //used to be unused reg of int_ap_continue
                rdata[7] <= int_auto_restart;
                rdata[9] <= 0; //used to be unused reg of int_interrupt
            end
            ADDR_NODES: begin
                rdata <= reg_nodes[31:0];
            end
            ADDR_EDGES: begin
                rdata <= reg_edges[31:0];
            end
            ADDR_STARTING_NODE: begin
                rdata <= reg_starting_node[31:0];
            end
            ADDR_LEVEL: begin
                rdata <= reg_level[31:0];
            end
            ADDR_LEVEL_COUNTS: begin
                rdata <= reg_level_counts[31:0];
            end
            ADDR_QUEUE1: begin 
                rdata <= reg_queue1[31:0];
            end
            ADDR_QUEUE2: begin 
                rdata <= reg_queue2[31:0];
            end
        endcase
    end
end

 //------------------------Register logic-----------------


// reg_nodes[31:0]
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        reg_nodes[31:0] <= 0;
    else if (w_hs && waddr == ADDR_NODES)
            reg_nodes[31:0] <= (s_axi_control_WDATA[31:0] & wmask) | (reg_nodes[31:0] & ~wmask);
end

// reg_edges[31:0]
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        reg_edges[31:0] <= 0;
    else if (w_hs && waddr == ADDR_EDGES)
            reg_edges[31:0] <= (s_axi_control_WDATA[31:0] & wmask) | (reg_edges[31:0] & ~wmask);
end

// reg_starting_node[31:0]
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        reg_starting_node[31:0] <= 0;
    else if (w_hs && waddr == ADDR_STARTING_NODE)
            reg_starting_node[31:0] <= (s_axi_control_WDATA[31:0] & wmask) | (reg_starting_node[31:0] & ~wmask);
end

// reg_level[31:0]
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        reg_level[31:0] <= 0;
    else if (w_hs && waddr == ADDR_LEVEL)
            reg_level[31:0] <= (s_axi_control_WDATA[31:0] & wmask) | (reg_level[31:0] & ~wmask);
end

// reg_level_counts[31:0]
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        reg_level_counts[31:0] <= 0;
    else if (w_hs && waddr == ADDR_LEVEL_COUNTS)
            reg_level_counts[31:0] <= (s_axi_control_WDATA[31:0] & wmask) | (reg_level_counts[31:0] & ~wmask);
end

// reg_queue1[31:0]
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        reg_queue1[31:0] <= 0;
    else if (w_hs && waddr == ADDR_QUEUE1)
            reg_queue1[31:0] <= (s_axi_control_WDATA[31:0] & wmask) | (reg_queue1[31:0] & ~wmask);
end

// reg_queue2[31:0]
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        reg_queue2[31:0] <= 0;
    else if (w_hs && waddr == ADDR_QUEUE2)
            reg_queue2[31:0] <= (s_axi_control_WDATA[31:0] & wmask) | (reg_queue2[31:0] & ~wmask);
end


// registers needer for AP_CTRL handshake
// those two registers are needed to have the "start_port" working fine on bambu accelerator
// int_auto_restart
// this is needed because it may 
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        int_auto_restart <= 1'b0;
    else if (w_hs && waddr == ADDR_AP_CTRL && s_axi_control_WSTRB[0])
            int_auto_restart <= s_axi_control_WDATA[7];
end

// --------------------------------------------------------
// bit-0 : ap_start  (COH - clear on hardware handshake)
//  scenarios:
//  SW writes a ‘1’    → launch a job (pulse for Bambu)
//  HW asserts ap_ready→ this FF is re-loaded with auto_restart
// --------------------------------------------------------
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        int_ap_start <= 1'b0;
    else if (w_hs && waddr == ADDR_AP_CTRL && s_axi_control_WSTRB[0] && s_axi_control_WDATA[0])
        int_ap_start <= 1'b1;                           // SW wrote “start”
    else if (ap_ready)                                  // HW accepted it
        int_ap_start <= int_auto_restart;               // keep running if AR=1
end

// int_ap_ready
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        int_ap_ready <= 1'b0;
    else begin
        if (ap_ready && !int_auto_restart)
            int_ap_ready <= 1'b1;
        else if (ar_hs && raddr == ADDR_AP_CTRL)
            int_ap_ready <= 1'b0;
    end
end



always @(posedge ap_clk) begin
    if (!ap_rst_n)
        busy_flag <= 1'b0;
    else if (w_hs && waddr == ADDR_AP_CTRL &&
             s_axi_control_WSTRB[0] && s_axi_control_WDATA[0])
        busy_flag <= 1'b1;                      // new job
    else if (ap_done && !int_auto_restart)
        busy_flag <= 1'b0;                      // final job finished
end


always @(posedge ap_clk) begin
    if (!ap_rst_n)
        auto_restart_status <= 1'b0;
    else if (int_auto_restart)
        auto_restart_status <= 1'b1;            // stay high if auto restart
    else if (!busy_flag)                        // goes low once idle
        auto_restart_status <= 1'b0;
end

//------------------------------------------------------------------
// int_task_ap_done : sticky copy of ap_done for SW (bit-1, COR/TOW)
//  Set every time a *single* iteration finishes
//  Cleared when SW reads/writes AP_CTRL or when a new write to bit-0 occurs
//------------------------------------------------------------------
always @(posedge ap_clk) begin
    if (!ap_rst_n)
        int_task_ap_done <= 1'b0;
    else if (ap_done) begin                           // rising edge from core
        // • When AR==0 → pulse once (software read/write to AP_CTRL)
        // • When AR==1 → we’ll pulse again next iteration
        int_task_ap_done <= 1'b1;
    end else if (ar_hs && raddr == ADDR_AP_CTRL ||
         (w_hs && waddr == ADDR_AP_CTRL && s_axi_control_WSTRB[0] && s_axi_control_WDATA[0]))      // SW read or SW write to ADDR_AP_CTRL – clear
        int_task_ap_done <= 1'b0;
end

endmodule
