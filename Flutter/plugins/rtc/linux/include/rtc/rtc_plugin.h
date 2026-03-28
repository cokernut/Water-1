#ifndef FLUTTER_PLUGIN_RTC_PLUGIN_H_
#define FLUTTER_PLUGIN_RTC_PLUGIN_H_

#include <flutter_linux/flutter_linux.h>

G_BEGIN_DECLS

#ifdef FLUTTER_PLUGIN_IMPL
#define FLUTTER_PLUGIN_EXPORT __attribute__((visibility("default")))
#else
#define FLUTTER_PLUGIN_EXPORT
#endif

typedef struct _RtcPlugin RtcPlugin;
typedef struct {
  GObjectClass parent_class;
} RtcPluginClass;

FLUTTER_PLUGIN_EXPORT GType rtc_plugin_get_type();

FLUTTER_PLUGIN_EXPORT void rtc_plugin_register_with_registrar(
    FlPluginRegistrar* registrar);

G_END_DECLS

#endif  // FLUTTER_PLUGIN_RTC_PLUGIN_H_
