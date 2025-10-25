SHELL := /bin/bash

EMSCRIPTEN_VERSION := 4.0.10
LIBPCRE_VERSION := 10.39

.PHONY: install
install: create-folder lib-emsdk lib-pcre

.PHONY: create-folder
create-folder:
	@echo "Creating necessary folders"
	mkdir -p ./libs/

.PHONY: lib-emsdk
lib-emsdk:
	@echo "Downloading and rebuilding Emscripten SDK"
	cd ./libs/ \
		&& rm -f ./emsdk-${EMSCRIPTEN_VERSION}.zip \
		&& rm -rf ./emsdk-${EMSCRIPTEN_VERSION}/ \
		&& wget https://github.com/emscripten-core/emsdk/archive/${EMSCRIPTEN_VERSION}.zip --output-document=emsdk-${EMSCRIPTEN_VERSION}.zip \
		&& unzip ./emsdk-${EMSCRIPTEN_VERSION}.zip \
		&& cd ./emsdk-${EMSCRIPTEN_VERSION}/ \
		&& ./emsdk install ${EMSCRIPTEN_VERSION} \
		&& ./emsdk activate ${EMSCRIPTEN_VERSION}

.PHONY: lib-pcre
lib-pcre:
	@echo "Downloading and building PCRE library"
	source ./libs/emsdk-${EMSCRIPTEN_VERSION}/emsdk_env.sh \
		&& export PKG_CONFIG_PATH=$(pkg-config --variable pc_path pkg-config):$(realpath ./libs/emsdk-${EMSCRIPTEN_VERSION}/upstream/emscripten/cache/sysroot/lib/pkgconfig) \
		&& cd ./libs/ \
		&& rm -f ./pcre2-${LIBPCRE_VERSION}.zip \
		&& rm -rf ./pcre2-${LIBPCRE_VERSION}/ \
		&& wget https://github.com/PhilipHazel/pcre2/releases/download/pcre2-${LIBPCRE_VERSION}/pcre2-${LIBPCRE_VERSION}.zip \
		&& unzip ./pcre2-${LIBPCRE_VERSION}.zip \
		&& cd ./pcre2-${LIBPCRE_VERSION}/ \
		&& emconfigure ./configure --enable-utf --enable-unicode-properties \
		&& mkdir ./build/ \
		&& cd ./build/ \
		&& emcmake cmake .. \
		&& emmake make \
		&& emmake make install
