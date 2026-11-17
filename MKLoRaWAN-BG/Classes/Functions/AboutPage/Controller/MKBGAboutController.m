//
//  MKBGAboutController.m
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/6/2.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKBGAboutController.h"

#import "MKMacroDefines.h"

#import "MKBGAboutModel.h"

@implementation MKBGAboutController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKBGAboutModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (UIImage *)aboutIconImage {
    return LOADICON(@"MKLoRaWAN-BG", @"MKBGAboutController", @"bg_aboutIcon.png");
}

- (UIImage *)bottomIconImage {
    return LOADICON(@"MKLoRaWAN-BG", @"MKBGAboutController", @"bg_aboutBottomIcon.png");
}

@end
