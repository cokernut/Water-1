#ifndef FLUTTER_PLUGIN_IM_PLUGIN_H_
#define FLUTTER_PLUGIN_IM_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>

#include <memory>

namespace im {

class ImPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  ImPlugin();

  virtual ~ImPlugin();

  // Disallow copy and assign.
  ImPlugin(const ImPlugin&) = delete;
  ImPlugin& operator=(const ImPlugin&) = delete;

 private:
  // Called when a method is called on this plugin's channel from Dart.
  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue> &method_call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
};

}  // namespace im

#endif  // FLUTTER_PLUGIN_IM_PLUGIN_H_
