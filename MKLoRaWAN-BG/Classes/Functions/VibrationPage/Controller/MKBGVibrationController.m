//
//  MKBGVibrationController.m
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKBGVibrationController.h"

#import "MKBGVibrationDataModel.h"

@implementation MKBGVibrationController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKBGVibrationDataModel alloc] init];
    }
    return self;
}

@end
