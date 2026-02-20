This repo containts three version:

1 - with m_axi_gmem linked to HBM[0] \\
2 - with m_axi_gmem0, m_axi_gmem1, m_axi_gmem2, m_axi_gmem3, m_axi_gmemQ linked to HBM[0] \\
3 - with m_axi_0 and m_axi_1 linked to HBM[0] and HBM[1] respectively. \\

To create the xo, put bfs_transaltor.v, bfs.v and panda_libtech.v under a folder src. 
Like this structure:  \\
version_3/ \\
├── src/ \\
│   ├── bfs.v \\
│   ├── bfs_translator.v \\
│   └── panda_libtech.v \\
│script_to_xo.tcl \\

And run vivado -mode batch -source script_to_xo.tcl. After this, you can run the script xo_to_xclbin on the terminal to create the .xclbin(binary executable). \\

Some importanys flags: \\

-t hw_emu --> just to have hardware emultaion  \\
-t hw --> to have the implemnentation, still a .xclbin file will be created.  \\

To debug: 
-g --> debug waveform. You have just the s_axi, m_axi signals 
-s --> to have the schematics of the kernel. 

For all the signals you have to create two files: a xrt.ini(Xilinux RunTime) and a .tcl file. Look at folder debug_all for more information. 

For each version in diff folder, you can find a .diff file and the original version created by bambu. You may also find a little files with some comments.

