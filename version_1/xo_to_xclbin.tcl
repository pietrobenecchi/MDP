v++ -t hw_emu \
  --platform xilinx_u55c_gen3x16_xdma_3_202210_1 \
  --link /home/pietrobenecchi/xo/panda.xo \
  -o /home/pietrobenecchi/xo/panda.xclbin

Da modificare path to:
1 - panda.xo 
2 - panda.xclbin

Per fare harware implemetation:

v++ -t hw

Se vuoi waveform, schematic dei segnali esterni a kernel:

mettere -g 

Se vuoi anche segnali interni kernel serve xrt.ini fatto così
/TODO
