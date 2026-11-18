//
//  MKBGDeviceInfoController.m
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKBGDeviceInfoController.h"

#import "MKBGDeviceInfoModel.h"

#import "MKLoRaUpdateController.h"
#import "MKBGUpdateModel.h"
#import "MKBGSelftestController.h"
#import "MKLoRaDebuggerController.h"
#import "MKBGDebuggerModel.h"
#import "MKBGBatteryConsumptionController.h"

@interface MKBGDeviceInfoController ()<UITableViewDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKBGDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKBGDeviceInfoModel alloc] init];
    }
    return self;
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1 && indexPath.row == 0) {
        //DFU
        MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
        MKBGUpdateModel *updateModel = [[MKBGUpdateModel alloc] init];
        vc.protocol = updateModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 5 && indexPath.row == 0) {
        //Battery Consumption Information
        MKBGBatteryConsumptionController *vc = [[MKBGBatteryConsumptionController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 6 && indexPath.row == 0) {
        //Debugger Mode
        MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
        MKBGDebuggerModel *debuggerModel = [[MKBGDebuggerModel alloc] init];
        debuggerModel.macAddress = self.protocol.macAddress;
        vc.protocol = debuggerModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - event method
- (void)handleTripleTap {
    MKBGSelftestController *vc = [[MKBGSelftestController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
