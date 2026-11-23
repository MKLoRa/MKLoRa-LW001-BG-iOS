//
//  MKBGAboutModel.m
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/6/2.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKBGAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKBGAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW001-BG PRO";
        self.appVersionLabel = @"APP Version:1.0.2";
        self.firmwareLabel = @"FW Version:V2.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-BG", @"MKBGAboutModel", @"bg_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-BG", @"MKBGAboutModel", @"bg_aboutBottomIcon.png");
}

@end
