//
//  MKBGManDownController.m
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKBGManDownController.h"

#import "MKBGManDownDataModel.h"

@implementation MKBGManDownController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKBGManDownDataModel alloc] init];
    }
    return self;
}

@end
