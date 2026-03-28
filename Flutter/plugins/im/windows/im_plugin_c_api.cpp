#include "include/im/im_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "im_plugin.h"

void ImPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  im::ImPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
