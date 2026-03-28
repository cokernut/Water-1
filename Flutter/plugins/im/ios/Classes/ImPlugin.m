#import "ImPlugin.h"
#if __has_include(<im/im-Swift.h>)
#import <im/im-Swift.h>
#else
// Support project import fallback if the generated compatibility header
// is not copied when this plugin is created as a library.
// https://forums.swift.org/t/swift-static-libraries-dont-copy-generated-objective-c-header/19816
#import "im-Swift.h"
#endif

@implementation ImPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  [SwiftImPlugin registerWithRegistrar:registrar];
}
@end
