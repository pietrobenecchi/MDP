# MDP

versione 1:

RTL to xo.
Compilare con il file .tcl le tre risorse .v

xo to xclbin

v++ -t hw_emu -g -s \
  --platform xilinx_u55c_gen3x16_xdma_3_202210_1 \
  --link /home/pietrobenecchi/xo/panda.xo \
  -o /home/pietrobenecchi/xo/panda.xclbin

Host application:

