//
//  MKBGAboutModel.m
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/6/2.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKBGAboutModel.h"

@implementation MKBGAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW001-BG PRO";
        self.firmwareLabel = @"FW Version:V2.0";
    }
    return self;
}

@end
