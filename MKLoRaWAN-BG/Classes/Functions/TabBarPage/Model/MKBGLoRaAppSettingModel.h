//
//  MKBGLoRaAppSettingModel.h
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/5/21.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaApplicationPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKBGLoRaAppSettingModel : NSObject<MKLoRaApplicationPageProtocol>

@property (nonatomic, copy)NSString *timeSyncInterval;

@property (nonatomic, copy)NSString *checkInterval;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;


@property (nonatomic, assign)BOOL hideMessageType;
@property (nonatomic, copy)NSString *checkIntervalTitle;
@property (nonatomic, copy)NSString *checkIntervalPlaceholder;
@property (nonatomic, copy)NSString *checkIntervalUnit;

@end

NS_ASSUME_NONNULL_END
