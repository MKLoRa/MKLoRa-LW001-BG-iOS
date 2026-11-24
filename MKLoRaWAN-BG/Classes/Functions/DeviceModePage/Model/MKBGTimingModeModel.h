//
//  MKBGTimingModeModel.h
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKBGSDKNormalDefines.h"
#import "MKLoRaTimingModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKBGTimingModeTimePointModel : MKLoRaTimingModeTimePointModel<mk_bg_timingModeReportingTimePointProtocol>

@end

@interface MKBGTimingModeModel : NSObject<MKLoRaTimingModePageProtocol>

/*
 0:Wifi
 1:BLE
 2:GPS
 3:GPS+Wifi
 4:GPS+BLE
 5:BLE+Wifi
 6:GPS+BLE+Wifi
 */
@property (nonatomic, assign)NSInteger strategy;

@property (nonatomic, strong)NSArray <MKLoRaTimingModeTimePointModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKLoRaTimingModeTimePointModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;



@property (nonatomic, assign)NSInteger maxPointList;

@property (nonatomic, copy)NSArray<NSString *> *strategyDataList;

@end

NS_ASSUME_NONNULL_END
