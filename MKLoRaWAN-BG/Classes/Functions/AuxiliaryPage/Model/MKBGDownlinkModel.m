#import "MKBGDownlinkModel.h"

#import "MKBGInterface.h"
#import "MKBGInterface+MKBGConfig.h"

@implementation MKBGDownlinkModel

- (NSArray<NSString *> *)strategyDataList {
    return @[@"WIFI",@"BLE",@"GPS",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE",@"WIFI+BLE+GPS"];
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKBGInterface bg_readDownlinkForPositioningStrategyWithSucBlock:^(id  _Nonnull returnData) {
        self.positioningStrategy = [self getPositioningStrategy:[returnData[@"result"][@"strategy"] integerValue]];
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKBGInterface bg_configDownlinkForPositioningStrategy:self.positioningStrategy sucBlock:^{
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

- (NSInteger)getPositioningStrategy:(NSInteger)deviceValue {
    if (deviceValue == 1) {
        return 0;
    }
    if (deviceValue == 2) {
        return 1;
    }
    if (deviceValue == 3) {
        return 5;
    }
    if (deviceValue == 4) {
        return 2;
    }
    if (deviceValue == 5) {
        return 3;
    }
    if (deviceValue == 6) {
        return 4;
    }
    if (deviceValue == 7) {
        return 6;
    }
    return 0;
}

@end
