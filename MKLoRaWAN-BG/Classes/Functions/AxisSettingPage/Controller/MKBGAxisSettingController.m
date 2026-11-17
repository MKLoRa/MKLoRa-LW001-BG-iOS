//
//  MKBGAxisSettingController.m
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKBGAxisSettingController.h"

#import "MKBGAxisSettingDataModel.h"

@implementation MKBGAxisSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKBGAxisSettingDataModel alloc] init];
    }
    return self;
}

@end
