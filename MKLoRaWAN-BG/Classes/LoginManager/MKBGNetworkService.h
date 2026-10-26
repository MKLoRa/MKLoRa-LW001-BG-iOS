//
//  MKBGNetworkService.h
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2025/3/11.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import "MKBaseService.h"
#import "MKBGCreateLoRaDeviceModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKBGNetworkService : MKBaseService

/// 创建LoRa设备
/// - Parameters:
///   - deviceModel: deviceModel
///   - token:  登录的token
///   - sucBlock: 成功回调
///   - failBlock: 失败回调
- (void)addLoRaDeviceToCloud:(MKBGCreateLoRaDeviceModel *)deviceModel
                       token:(NSString *)token
                    sucBlock:(MKNetworkRequestSuccessBlock)sucBlock
                   failBlock:(MKNetworkRequestFailureBlock)failBlock;

/// 取消创建LoRa设备接口
- (void)cancelAddLoRaDevice;

@end

NS_ASSUME_NONNULL_END
