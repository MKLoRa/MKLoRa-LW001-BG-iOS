//
//  MKBGDeviceInfoModel.m
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKBGDeviceInfoModel.h"

#import "MKMacroDefines.h"

#import "MKBGInterface.h"

#import "MKLoRaUpdateController.h"
#import "MKLoRaDebuggerController.h"

#import "MKBGUpdateModel.h"
#import "MKBGDebuggerModel.h"
#import "MKBGBatteryConsumptionController.h"
#import "MKBGSelftestController.h"

@interface MKBGDeviceInfoModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKBGDeviceInfoModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readBatteryPower]) {
            [self operationFailedBlockWithMsg:@"Read battery power error" block:failedBlock];
            return ;
        }
        if (![self readMacAddress]) {
            [self operationFailedBlockWithMsg:@"Read mac address error" block:failedBlock];
            return ;
        }
        if (![self readDeviceModel]) {
            [self operationFailedBlockWithMsg:@"Read device model error" block:failedBlock];
            return ;
        }
        if (![self readSoftware]) {
            [self operationFailedBlockWithMsg:@"Read software error" block:failedBlock];
            return ;
        }
        if (![self readHardware]) {
            [self operationFailedBlockWithMsg:@"Read hardware error" block:failedBlock];
            return ;
        }
        if (![self readFirmware]) {
            [self operationFailedBlockWithMsg:@"Read firmware error" block:failedBlock];
            return ;
        }
        if (![self readManu]) {
            [self operationFailedBlockWithMsg:@"Read manu error" block:failedBlock];
            return ;
        }
        moko_dispatch_main_safe(^{
            sucBlock();
        });
    });
}

#pragma mark - MKLoRaDeviceInfoPageProtocol

- (BOOL)deviceInfoPageShouldHandleFirmwareTap {
    MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
    vc.protocol = [[MKBGUpdateModel alloc] init];
    [self.deviceInfoController.navigationController pushViewController:vc animated:YES];
    return YES;
}

- (void)deviceInfoPageDidSelectBatteryConsumption {
    MKBGBatteryConsumptionController *vc = [[MKBGBatteryConsumptionController alloc] init];
    [self.deviceInfoController.navigationController pushViewController:vc animated:YES];
}

- (void)deviceInfoPageDidSelectDebuggerWithMacAddress:(NSString *)macAddress {
    MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
    MKBGDebuggerModel *debuggerModel = [[MKBGDebuggerModel alloc] init];
    debuggerModel.macAddress = macAddress;
    vc.protocol = debuggerModel;
    [self.deviceInfoController.navigationController pushViewController:vc animated:YES];
}

- (void)deviceInfoPageDidTripleTap {
    MKBGSelftestController *vc = [[MKBGSelftestController alloc] init];
    [self.deviceInfoController.navigationController pushViewController:vc animated:YES];
}

- (BOOL)deviceInfoPageShouldObserveDFUNotification {
    return YES;
}

- (nullable NSString *)deviceInfoPageStartDfuNotificationName {
    return @"mk_bg_startDfuProcessNotification";
}

#pragma mark - interface

- (BOOL)readBatteryPower {
    __block BOOL success = NO;
    [MKBGInterface bg_readBatteryLevelWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.voltage = [NSString stringWithFormat:@"%ld",(long)[returnData[@"result"][@"batteryLevel"] integerValue]];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readMacAddress {
    __block BOOL success = NO;
    [MKBGInterface bg_readMacAddressWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.macAddress = returnData[@"result"][@"macAddress"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readDeviceModel {
    __block BOOL success = NO;
    [MKBGInterface bg_readDeviceModelWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.productMode = returnData[@"result"][@"modeID"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readSoftware {
    __block BOOL success = NO;
    [MKBGInterface bg_readSoftwareWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.software = returnData[@"result"][@"software"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFirmware {
    __block BOOL success = NO;
    [MKBGInterface bg_readFirmwareWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.firmware = returnData[@"result"][@"firmware"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readHardware {
    __block BOOL success = NO;
    [MKBGInterface bg_readHardwareWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.hardware = returnData[@"result"][@"hardware"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readManu {
    __block BOOL success = NO;
    [MKBGInterface bg_readManufacturerWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.manu = returnData[@"result"][@"manufacturer"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"deviceInformation"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    });
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("deviceInfoParamsQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
