#import "RtcPlugin.h"
#if __has_include(<rtc/rtc-Swift.h>)
#import <rtc/rtc-Swift.h>
#else
// Support project import fallback if the generated compatibility header
// is not copied when this plugin is created as a library.
// https://forums.swift.org/t/swift-static-libraries-dont-copy-generated-objective-c-header/19816
#import "rtc-Swift.h"
#endif

@implementation RtcPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  [SwiftRtcPlugin registerWithRegistrar:registrar];
}
@end
