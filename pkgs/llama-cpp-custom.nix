{ llama-cpp }:
llama-cpp.override {
  rocmSupport = true;
  rocmGpuTargets = [ "gfx1101" ]; # RX 7800 XT
  #blasSupport = true; # OpenBLAS for CPU-offloaded layers (off by default with ROCm)
}
