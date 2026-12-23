# Copyright (c) 2026 honhan0904
# SPDX-License-Identifier: GPL-3.0-or-later

# Debloat list for Galaxy Tab S8+ 5G (gts8p)
# - Add entries inside the specific partition containing that file (<PARTITION>_DEBLOAT+="")
# - DO NOT add the partition name or a leading slash at the start of any entry.

SYSTEM_DEBLOAT+="
system/app/WifiRROverlayAppLls
"
PRODUCT_DEBLOAT+="
overlay/SoftapOverlayQC
"
