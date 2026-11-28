set pagination off
set confirm off
set print frame-arguments none
set print elements 1
set substitute-path /job /home/kushal/Documents/Codex/2026-11-08/i
tbreak candidate_block
run 1 640 480
bt 4
printf "pattern=%d src_stride=%ld dst_stride=%ld\n", pattern, src_stride, dst_stride
x/8i $pc
finish
tbreak ff_sws_bayer_gray_block_avx2
continue
bt 4
quit
