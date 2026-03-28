//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <im/im_plugin.h>

void fl_register_plugins(FlPluginRegistry* registry) {
  g_autoptr(FlPluginRegistrar) im_registrar =
      fl_plugin_registry_get_registrar_for_plugin(registry, "ImPlugin");
  im_plugin_register_with_registrar(im_registrar);
}
