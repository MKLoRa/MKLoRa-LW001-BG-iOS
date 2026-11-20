//
//  MKBGLoRaPageModel.m
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/5/20.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKBGLoRaPageModel.h"

#import "MKMacroDefines.h"

#import "MKBGInterface.h"

#import "MKLoRaApplicationController.h"
#import "MKLoRaFullSettingController.h"
#import "MKBGLoRaAppSettingModel.h"
#import "MKBGLoRaSettingModel.h"

@interface MKBGLoRaPageModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKBGLoRaPageModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readModem]) {
            [self operationFailedBlockWithMsg:@"Read Modem Error" block:failedBlock];
            return;
        }
        if (![self readRegion]) {
            [self operationFailedBlockWithMsg:@"Read Region Error" block:failedBlock];
            return;
        }
        if (![self readClassType]) {
            [self operationFailedBlockWithMsg:@"Read Class Type Error" block:failedBlock];
            return;
        }
        if (![self readNetworkStatus]) {
            [self operationFailedBlockWithMsg:@"Read Network Status Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (BOOL)readModem {
    __block BOOL success = NO;
    [MKBGInterface bg_readLorawanModemWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.modem = ([returnData[@"result"][@"modem"] integerValue] == 1) ? @"ABP" : @"OTAA";
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readRegion {
    __block BOOL success = NO;
    [MKBGInterface bg_readLorawanRegionWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSDictionary *regionDic = [self RegionDic];
        self.region = regionDic[returnData[@"result"][@"region"]];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readClassType {
    self.classType = @"ClassA";
    return YES;
}

- (BOOL)readNetworkStatus {
    __block BOOL success = NO;
    [MKBGInterface bg_readLorawanNetworkStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSInteger type = [returnData[@"result"][@"status"] integerValue];
        if (type == 0) {
            self.networkStatus = @"Connecting";
        }else {
            self.networkStatus = @"Connected";
        }
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - MKLoRaPageProtocol

- (void)pushToLoRaSettingPageFromController:(UIViewController *)controller {
    MKLoRaFullSettingController *vc = [[MKLoRaFullSettingController alloc] initWithProtocol:[[MKBGLoRaSettingModel alloc] init]];
    [controller.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPageFromController:(UIViewController *)controller {
    MKLoRaApplicationController *vc = [[MKLoRaApplicationController alloc] init];
    vc.protocol = [[MKBGLoRaAppSettingModel alloc] init];
    [controller.navigationController pushViewController:vc animated:YES];
}

- (BOOL)loraPageHandleLeftButtonTapFromController:(UIViewController *)controller {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_bg_popToRootViewControllerNotification" object:nil];
    return YES;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"loraParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}
- (NSDictionary *)RegionDic {
    return @{
        @"0":@"AS923",
        @"1":@"AU915",
        @"2":@"CN470",
        @"3":@"CN779",
        @"4":@"EU433",
        @"5":@"EU868",
        @"6":@"KR920",
        @"7":@"IN865",
        @"8":@"US915",
        @"9":@"RU864"
    };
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
        _readQueue = dispatch_queue_create("LoRaQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
