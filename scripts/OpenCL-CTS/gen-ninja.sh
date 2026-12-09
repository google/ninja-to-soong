#!/usr/bin/env bash
# Copyright 2026 ninja-to-soong authors
# SPDX-License-Identifier: Apache-2.0

set -xe

[ $# -eq 5 ]

SRC_PATH="$1"
BUILD_PATH="$2"
NDK_PATH="$3"
SPIRV_HEADERS_PATH="$4"
SPIRV_TOOLS_PATH="$5"

SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"

PATH="${SCRIPT_DIR}:${PATH}" \
bash "${SCRIPT_DIR}/../cmake_configure.sh" \
    "${SRC_PATH}" \
    "${BUILD_PATH}" \
    "${NDK_PATH}" \
    -DSPIRV_INCLUDE_DIR="${SPIRV_HEADERS_PATH}" \
    -DSPIRV-Headers_SOURCE_DIR="${SPIRV_HEADERS_PATH}" \
    -DSPIRV_TOOLS_SOURCE_DIR="${SPIRV_TOOLS_PATH}" \
    -DSPIRV_TOOLS_TARGET_DIR="${SCRIPT_DIR}" \
    -DCMAKE_FIND_ROOT_PATH_MODE_PACKAGE=BOTH \
    -DCL_INCLUDE_DIR="${SRC_PATH}/../OpenCL-Headers" \
    -DCL_LIB_DIR="${SRC_PATH}" \
    -DOPENCL_LIBRARIES="-lOpenCL"
