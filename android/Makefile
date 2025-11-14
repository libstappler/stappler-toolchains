# Copyright (c) 2023 Stappler LLC <admin@stappler.dev>
# Copyright (c) 2025 Stappler Team <admin@stappler.org>
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in
# all copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
# THE SOFTWARE.

.DEFAULT_GOAL := all

THIS_FILE := $(lastword $(MAKEFILE_LIST))
MAKE_FILE := $(realpath $(lastword $(MAKEFILE_LIST)))
MAKE_ROOT := $(dir $(MAKE_FILE))

MKDIR = mkdir -p

NDK ?= $(HOME)/Android/Ndk
NDKPATH = $(NDK)/toolchains/llvm/prebuilt/linux-x86_64/bin

ANDROID_PLATFORM_LEVEL = 24

INCLUDES := \
	idn2.h

LIBS := \
	libbz2.a \
	liblzma.a \
	libzstd.a \
	libbrotlienc.a \
	libjpeg.a \
	libpng16.a \
	libgif.a \
	libwebp.a \
	libtiff.a \
	libfreetype.a \
	libharfbuzz.a \
	libsqlite3.a \
	libmbedtls.a \
	libnghttp3.a \
	libssl.a \
	libgost.a \
	libcurl-openssl.a \
	libzip-openssl.a \
	libcurl-mbedtls.a \
	libzip-mbedtls.a \
	libiwasm-release.a \
	libiwasm-debug.a \

ifndef ARCH

ARCHS := x86 x86_64 arm64-v8a armeabi-v7a

all: $(ARCHS)

clean:
	rm -rf x86 x86_64 arm64-v8a armeabi-v7a

x86_64:
	$(MAKE) -f $(THIS_FILE) ARCH=x86_64 NDKP=x86_64-linux-android$(ANDROID_PLATFORM_LEVEL) TARGET=x86_64-linux-android

x86:
	$(MAKE) -f $(THIS_FILE) ARCH=x86 NDKP=i686-linux-android$(ANDROID_PLATFORM_LEVEL) TARGET=i686-linux-android

arm64-v8a:
	$(MAKE) -f $(THIS_FILE) ARCH=arm64-v8a NDKP=aarch64-linux-android$(ANDROID_PLATFORM_LEVEL) TARGET=aarch64-linux-android

armeabi-v7a:
	$(MAKE) -f $(THIS_FILE) ARCH=armeabi-v7a NDKP=armv7a-linux-androideabi$(ANDROID_PLATFORM_LEVEL) TARGET=armv7a-linux-androideabi

.PHONY: all x86 x86_64 arm64-v8a armeabi-v7a

else

CC := $(NDKPATH)/$(NDKP)-clang
CXX := $(NDKPATH)/$(NDKP)-clang++
AR := $(NDKPATH)/llvm-ar
OPT := -O3 -fPIC -DPIC

PREFIX := $(abspath $(MAKE_ROOT)../$(TARGET))
LIB_SRC_DIR := $(realpath $(MAKE_ROOT)../src)

FORWARD_VARS := ARCH=$(ARCH) NDK=$(NDK) NDKP=$(NDKP) NDKPATH=$(NDKPATH) TARGET=$(TARGET) \
	PREFIX=$(PREFIX) CC=$(CC) CXX=$(CXX) OPT="$(OPT)" LIB_SRC_DIR=$(LIB_SRC_DIR) MAKE_ROOT=$(MAKE_ROOT) \
	ANDROID_PLATFORM_LEVEL=$(ANDROID_PLATFORM_LEVEL)

ARCH_LIBS = $(addprefix $(PREFIX)/lib/,$(LIBS))

ARCH_INCLUDES  = $(addprefix $(PREFIX)/include/,$(INCLUDES))

all: $(ARCH_LIBS) $(ARCH_INCLUDES) $(PREFIX)/share/licenses $(PREFIX)/toolchain.mk

$(PREFIX)/lib/libbz2.a: $(MAKE_ROOT)bzip2.mk
	$(MAKE) -f $(MAKE_ROOT)bzip2.mk $(FORWARD_VARS)

$(PREFIX)/lib/liblzma.a: $(MAKE_ROOT)xz.mk
	$(MAKE) -f $(MAKE_ROOT)xz.mk $(FORWARD_VARS)

$(PREFIX)/lib/libzstd.a: $(MAKE_ROOT)zstd.mk
	$(MAKE) -f $(MAKE_ROOT)zstd.mk $(FORWARD_VARS)

$(PREFIX)/lib/libbrotlienc.a: $(MAKE_ROOT)brotli.mk
	$(MAKE) -f $(MAKE_ROOT)brotli.mk $(FORWARD_VARS)

$(PREFIX)/lib/libjpeg.a: $(MAKE_ROOT)libjpeg-turbo.mk
	$(MAKE) -f $(MAKE_ROOT)libjpeg-turbo.mk $(FORWARD_VARS)

$(PREFIX)/lib/libpng16.a: $(MAKE_ROOT)libpng.mk
	$(MAKE) -f $(MAKE_ROOT)libpng.mk $(FORWARD_VARS)

$(PREFIX)/lib/libgif.a: $(MAKE_ROOT)gif.mk
	$(MAKE) -f $(MAKE_ROOT)gif.mk $(FORWARD_VARS)

$(PREFIX)/lib/libwebp.a: $(MAKE_ROOT)libwebp.mk $(PREFIX)/lib/libpng16.a $(PREFIX)/lib/libjpeg.a $(PREFIX)/lib/libgif.a
	$(MAKE) -f $(MAKE_ROOT)libwebp.mk $(FORWARD_VARS)

$(PREFIX)/lib/libtiff.a: $(MAKE_ROOT)tiff.mk $(PREFIX)/lib/libwebp.a $(PREFIX)/lib/liblzma.a $(PREFIX)/lib/libzstd.a
	$(MAKE) -f $(MAKE_ROOT)tiff.mk $(FORWARD_VARS)

$(PREFIX)/lib/libfreetype.a: $(MAKE_ROOT)freetype.mk $(PREFIX)/lib/libbrotlienc.a $(PREFIX)/lib/libpng16.a $(PREFIX)/lib/libbz2.a
	$(MAKE) -f $(MAKE_ROOT)freetype.mk $(FORWARD_VARS)

$(PREFIX)/lib/libharfbuzz.a: $(MAKE_ROOT)harfbuzz.mk $(PREFIX)/lib/libfreetype.a
	$(MAKE) -f $(MAKE_ROOT)harfbuzz.mk $(FORWARD_VARS)

$(PREFIX)/lib/libbacktrace.a: $(MAKE_ROOT)libbacktrace.mk
	$(MAKE) -f $(MAKE_ROOT)libbacktrace.mk $(FORWARD_VARS)

$(PREFIX)/lib/libsqlite3.a: $(MAKE_ROOT)sqlite.mk
	$(MAKE) -f $(MAKE_ROOT)sqlite.mk $(FORWARD_VARS)

# Actually, use libuidna to mimic libidn2
$(PREFIX)/lib/libidn2.a: $(MAKE_ROOT)uidna.mk
	$(MAKE) -f $(MAKE_ROOT)uidna.mk $(FORWARD_VARS)

$(PREFIX)/lib/libssl.a: $(MAKE_ROOT)openssl.mk
	$(MAKE) -f $(MAKE_ROOT)openssl.mk $(FORWARD_VARS)

$(PREFIX)/lib/libmbedtls.a: $(MAKE_ROOT)mbedtls.mk
	$(MAKE) -f $(MAKE_ROOT)mbedtls.mk $(FORWARD_VARS)

$(PREFIX)/lib/libcurl-mbedtls.a: $(MAKE_ROOT)curl.mk $(PREFIX)/lib/libmbedtls.a $(PREFIX)/lib/libidn2.a
	$(MAKE) -f $(MAKE_ROOT)curl.mk $(FORWARD_VARS) VARIANT=mbedtls

$(PREFIX)/lib/libcurl-openssl.a: $(MAKE_ROOT)curl.mk $(PREFIX)/lib/libssl.a $(PREFIX)/lib/libidn2.a
	$(MAKE) -f $(MAKE_ROOT)curl.mk $(FORWARD_VARS) VARIANT=openssl

$(PREFIX)/lib/libzip-mbedtls.a: $(MAKE_ROOT)libzip.mk $(PREFIX)/lib/libmbedtls.a
	$(MAKE) -f $(MAKE_ROOT)libzip.mk $(FORWARD_VARS) VARIANT=mbedtls

$(PREFIX)/lib/libzip-openssl.a: $(MAKE_ROOT)libzip.mk $(PREFIX)/lib/libssl.a
	$(MAKE) -f $(MAKE_ROOT)libzip.mk $(FORWARD_VARS) VARIANT=openssl

$(PREFIX)/lib/libgost.a: $(MAKE_ROOT)gost.mk $(PREFIX)/lib/libssl.a
	$(MAKE) -f $(MAKE_ROOT)gost.mk $(FORWARD_VARS)

$(PREFIX)/lib/libiwasm-release.a $(PREFIX)/lib/libiwasm-debug.a: $(MAKE_ROOT)wamr.mk
	$(MAKE) -f $(MAKE_ROOT)wamr.mk $(FORWARD_VARS)

$(PREFIX)/lib/libnghttp3.a: $(MAKE_ROOT)nghttp3.mk
	$(MAKE) -f $(MAKE_ROOT)nghttp3.mk $(FORWARD_VARS)

$(PREFIX)/include/idn2.h: replacements/idn2.h
	$(MKDIR) $(PREFIX)/include
	cp -f replacements/idn2.h $@

$(PREFIX)/toolchain.mk:
	@echo 'TOOLCHAIN_SYSROOT := $$(abspath $$(dir $$(lastword $$(MAKEFILE_LIST))))' > $@
	@echo 'TOOLCHAIN_NDKPATH ?= $$(NDK)/toolchains/llvm/prebuilt/linux-x86_64/bin' >> $@
	@echo 'TOOLCHAIN_TARGET := $(TARGET)' >> $@
	@echo 'TOOLCHAIN_LIBDIR := $$(TOOLCHAIN_SYSROOT)/lib' >> $@
	@echo 'TOOLCHAIN_INCLUDEDIR := $$(TOOLCHAIN_SYSROOT)/include' >> $@
	@echo 'TOOLCHAIN_CC := $$(TOOLCHAIN_NDKPATH)/$(NDKP)-clang' >> $@
	@echo 'TOOLCHAIN_CXX := $$(TOOLCHAIN_NDKPATH)/$(NDKP)-clang++' >> $@
	@echo 'TOOLCHAIN_AR := $$(TOOLCHAIN_NDKPATH)/llvm-ar' >> $@
	@echo 'TOOLCHAIN_GENERAL_CXXFLAGS :=' >> $@
	@echo 'TOOLCHAIN_LIB_LDFLAGS :=' >> $@
	@echo 'TOOLCHAIN_EXEC_LDFLAGS :=' >> $@
	@echo '$$(info Available toolchain: $$(TOOLCHAIN_TARGET): $$(TOOLCHAIN_SYSROOT))' >> $@

$(PREFIX)/share/licenses: ../licenses
	$(MKDIR) $(PREFIX)/share
	cp -rf $< $@

.PHONY: all

endif
