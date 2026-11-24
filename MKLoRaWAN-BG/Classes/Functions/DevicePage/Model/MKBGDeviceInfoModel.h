//
//  MKBGDeviceInfoModel.h
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKLoRaDeviceInfoPageProtocol.h"

@class UIViewController;

NS_ASSUME_NONNULL_BEGIN

@interface MKBGDeviceInfoModel : NSObject<MKLoRaDeviceInfoPageProtocol>

/// 当前展示设备信息的控制器（weak 持有），用于跳转子页面
@property (nonatomic, weak)UIViewController *deviceInfoController;

/**
 软件版本
 */
@property (nonatomic, copy)NSString *software;

/**
 固件版本
 */
@property (nonatomic, copy)NSString *firmware;

/**
 硬件版本
 */
@property (nonatomic, copy)NSString *hardware;

/**
 电池电压，单位mV
 */
@property (nonatomic, copy)NSString *voltage;

/**
 mac地址
 */
@property (nonatomic, copy)NSString *macAddress;

/**
 产品型号
 */
@property (nonatomic, copy)NSString *productMode;

/**
 厂商信息
 */
@property (nonatomic, copy)NSString *manu;

/// 开始读取设备信息
- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
