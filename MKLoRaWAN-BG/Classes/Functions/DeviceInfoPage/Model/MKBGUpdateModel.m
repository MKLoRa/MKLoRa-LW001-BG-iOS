#import "MKBGUpdateModel.h"

#import "MKBGCentralManager.h"

@implementation MKBGUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKBGCentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_bg_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKBGCentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKBGCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_bg_centralDeallocNotification" object:nil];
}

@end
