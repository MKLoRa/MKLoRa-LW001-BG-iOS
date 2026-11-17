//
//  MKBGVibrationDataModel.h
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKLoRaVibrationPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKBGVibrationDataModel : NSObject <MKLoRaVibrationPageProtocol>

@property (nonatomic, assign) BOOL isOn;

@property (nonatomic, copy) NSString *reportInterval;

@property (nonatomic, copy) NSString *vibrationTimeout;

@property (nonatomic, copy) NSString *vibrationThresholds;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
