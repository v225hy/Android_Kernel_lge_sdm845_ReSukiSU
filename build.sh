export PATH=$HOME/android_prebuilts_gcc_linux-x86_aarch64_aarch64-linux-android-4.9/bin:$PATH
export PATH=$HOME/android_prebuilts_gcc_linux-x86_arm_arm-linux-androideabi-4.9/bin:$PATH
export CROSS_COMPILE_ARM32=arm-linux-androideabi-
export PATH=$HOME/android-ndk-r23b/toolchains/llvm/prebuilt/linux-x86_64/bin:$PATH


make O=out ARCH=arm64 lineageos_judyln_defconfig
make O=out ARCH=arm64 CC=clang CROSS_COMPILE=aarch64-linux-android- CROSS_COMPILE_ARM32=arm-linux-androideabi- CLANG_TRIPLE=aarch64-linux-gnu- -j$(nproc)
