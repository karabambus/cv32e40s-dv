###############################################################################
#
# Copyright 2020 OpenHW Group
# Copyright 2025 Eclipse Foundation
#
# Licensed under the Solderpad Hardware Licence, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://solderpad.org/licenses/
#
# SPDX-License-Identifier: Apache-2.0 WITH SHL-2.0
#
###############################################################################
#
# Minimal Common.mk for cv32e40s-dv standalone mode.
# Provides clone commands and ACT4 integration only.
# Full Common.mk (yaml2make, BSP build, etc.) lives in core-v-verif.
#
###############################################################################

###############################################################################
# Common variables
BANNER=*******************************************************************************************

###############################################################################
# Generate command to clone the core RTL
ifeq ($(CV_CORE_PATH),)
  ifeq ($(CV_CORE_BRANCH), master)
    TMP = git clone $(CV_CORE_REPO) $(CV_CORE_PKG)
  else
    TMP = git clone -b $(CV_CORE_BRANCH) --single-branch $(CV_CORE_REPO) $(CV_CORE_PKG)
  endif

  ifeq ($(CV_CORE_HASH), head)
    CLONE_CV_CORE_CMD = $(TMP)
  else
    CLONE_CV_CORE_CMD = $(TMP); cd $(CV_CORE_PKG); git checkout $(CV_CORE_HASH)
  endif
else
  CLONE_CV_CORE_CMD = ln -s $(CV_CORE_PATH) $(CV_CORE_PKG)
endif

###############################################################################
# Generate command to clone RISC-V Architectural Certification Tests (ACT4)
ifeq ($(ACT4_BRANCH), master)
  TMP10 = git clone $(ACT4_REPO) $(ACT4_PKG)
else
  TMP10 = git clone -b $(ACT4_BRANCH) --single-branch $(ACT4_REPO) $(ACT4_PKG)
endif

ifeq ($(ACT4_HASH), head)
  CLONE_ACT4_CMD = $(TMP10)
else
  CLONE_ACT4_CMD = $(TMP10); cd $(ACT4_PKG); git checkout $(ACT4_HASH)
endif

###############################################################################
# Clone ACT4
export ACT4_PKG  = $(CV32E40S_DV)/vendor_lib/riscv-arch-test/act4

clone_act4: $(ACT4_PKG)

$(ACT4_PKG):
	$(CLONE_ACT4_CMD)

###############################################################################
# Stub targets referenced by the upstream Makefile clean rules
.PHONY: tc-clean firmware-clean clean_bsp
tc-clean:
firmware-clean:
clean_bsp:
