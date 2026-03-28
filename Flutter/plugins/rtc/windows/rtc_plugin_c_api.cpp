#include "include/rtc/rtc_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "rtc_plugin.h"

void RtcPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  rtc::RtcPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
