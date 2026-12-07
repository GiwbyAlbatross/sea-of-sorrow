brew install bison pkg-config molten-vk gnutls sdl2 libusb gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-libav sane-backends libgphoto2 ffmpeg

./configure \
   --prefix=/path/to/your/install/folder \
   --build=x86_64-apple-darwin \
   --enable-archs=i386,x86_64 \
   --without-x \
   --without-wayland

make -j$(sysctl -n hw.ncpu)

# Verify the status of the binary
xattr -l /path/to/binary
# Whitelist the binary
xattr -dr com.apple.quarantine /path/to/binary

# Install wine in the directory configured with the option `--prefix`
make install
