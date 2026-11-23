//
//  MKBGAboutModel.h
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/6/2.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#import "MKLoRaAboutPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKBGAboutModel : NSObject <MKLoRaAboutPageProtocol>

@property (nonatomic, copy) NSString *appName;

@property (nonatomic, copy) NSString *appVersionLabel;

@property (nonatomic, copy) NSString *firmwareLabel;

@property (nonatomic, strong, nullable) UIImage *aboutIcon;

@property (nonatomic, strong, nullable) UIImage *bottomIcon;

@end

NS_ASSUME_NONNULL_END
