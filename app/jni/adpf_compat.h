// SPDX-License-Identifier: GPL-3.0-or-later

#pragma once

#include <stdbool.h>
#include <stddef.h>

#ifdef __ANDROID__
#include <strings.h>
#include <sys/system_properties.h>
#endif

static inline bool idroid_adpf_blocked(void) {
#ifdef __ANDROID__
  // The MT6897 power HAL can overrun its kernel thread-ID buffer on a session update.
  // Skip session creation in both clients. Some POCO builds identify as duchamp.
  const char* const properties[] = {
    "ro.board.platform", "ro.soc.model", "ro.mediatek.platform",
    "ro.product.device", "ro.product.vendor.device",
  };
  for (size_t i = 0; i < sizeof(properties) / sizeof(properties[0]); ++i) {
    char value[PROP_VALUE_MAX];
    if (__system_property_get(properties[i], value) > 0 &&
        (strcasecmp(value, "mt6897") == 0 || strcasecmp(value, "duchamp") == 0))
      return true;
  }
#endif
  return false;
}
