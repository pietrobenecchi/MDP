# MDP

TIMING 

Version 2 

Hw emulation:

=== Timing breakdown (ms) ===

Parse input:        68.5416 \
Init XRT:           21818.3 \
BO alloc:           124.51   \
H2D write:          1.85389 \
H2D sync:           133.515 \
Kernel (wait):      321048 \
D2H sync:           41.4254 \
D2H read:           0.072604 \
Write output:       0.210913 \
TOTAL end-to-end:   343236 

============================

Hw:
=== Timing breakdown (ms) ===

Parse input:        27.8885 \
Init XRT:           198.928 \
BO alloc:           1.67879 \
H2D write:          0.192104 \
H2D sync:           0.381412 \
Kernel (wait):      246.276 \
D2H sync:           0.097265 \
D2H read:           0.013666 \
Write output:       2.12421 \
TOTAL end-to-end:   477.612 

============================

Version 1
Hw emulation:

=== Timing breakdown (ms) ===

Parse input:        43.927 \
Init XRT:           21472.9 \
BO alloc:           125.01 \
H2D write:          1.68708 \
H2D sync:           131.314 \
Kernel (wait):      283045 \
D2H sync:           43.1978 \
D2H read:           0.115451  \
Write output:       0.382424 \ 
TOTAL end-to-end:   304863 

============================

Hardware:

=== Timing breakdown (ms) ===

Parse input:        26.4705 \
Init XRT:           167.879 \
BO alloc:           1.59286 \
H2D write:          0.252889 \
H2D sync:           0.38543 \
Kernel (wait):      246.895 \
D2H sync:           0.072798 \
D2H read:           0.013656 \
Write output:       2.20446 \
TOTAL end-to-end:   445.808 \

============================
