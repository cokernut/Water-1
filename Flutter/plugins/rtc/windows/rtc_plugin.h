#ifndef FLUTTER_PLUGIN_RTC_PLUGIN_H_
#define FLUTTER_PLUGIN_RTC_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>

#include <memory>

namespace rtc {

class RtcPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  RtcPlugin();

  virtual ~RtcPlugin();

  // Disallow copy and assign.
  RtcPlugin(const RtcPlugin&) = delete;
  RtcPlugin& operator=(const RtcPlugin&) = delete;

 private:
  // Called when a method is called on this plugin's channel from Dart.
  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue> &method_call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
};

}  // namespace rtc

#endif  // FLUTTER_PLUGIN_RTC_PLUGIN_H_
