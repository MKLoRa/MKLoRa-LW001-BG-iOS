//
//  MKBGNetworkService.m
//  MKLoRaWAN-BG_Example
//
//  Created by aa on 2025/3/11.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import "MKBGNetworkService.h"

#import "MKMacroDefines.h"
#import "NSString+MKAdd.h"

#import "MKUrlDefinition.h"

@interface MKBGNetworkService ()

@property (nonatomic, strong)NSURLSessionDataTask *addLoRaDeviceTask;

@end

@implementation MKBGNetworkService

+ (instancetype)share {
    static dispatch_once_t t;
    static MKBGNetworkService *service = nil;
    dispatch_once(&t, ^{
        service = [[MKBGNetworkService alloc] init];
    });
    return service;
}

- (void)addLoRaDeviceToCloud:(MKBGCreateLoRaDeviceModel *)deviceModel
                       token:(NSString *)token
                    sucBlock:(MKNetworkRequestSuccessBlock)sucBlock
                   failBlock:(MKNetworkRequestFailureBlock)failBlock {
    if (!ValidStr(token)) {
        NSError *error = [self errorWithErrorInfo:@"You should login first"
                                           domain:@"addDeviceToCloud"
                                             code:RESULT_API_PARAMS_EMPTY];
        if (failBlock) {
            failBlock(error);
        }
        return;
    }

    NSDictionary *params = [deviceModel params];
    if (ValidStr(params[@"error"])) {
        NSError *error = [self errorWithErrorInfo:params[@"error"]
                                           domain:@"addDeviceToCloud"
                                             code:RESULT_API_PARAMS_EMPTY];
        if (failBlock) {
            failBlock(error);
        }
        return;
    }

    // 创建 URL
    NSString *urlString = (deviceModel.isHome ? MKRequstUrl(@"stage-api/mqtt/lora/createLoraFromApp") : MKTestRequstUrl(@"prod-api/mqtt/lora/createLoraFromApp"));
    NSURL *url = [NSURL URLWithString:urlString];
    if (!url) {
        NSError *error = [self errorWithErrorInfo:@"Invalid URL"
                                           domain:@"addDeviceToCloud"
                                             code:RESULT_API_PARAMS_EMPTY];
        if (failBlock) {
            failBlock(error);
        }
        return;
    }

    // 创建 NSURLRequest
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
    request.HTTPMethod = @"POST";

    // 设置请求头
    [request setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    [request setValue:token forHTTPHeaderField:@"Authorization"];

    // 设置请求体
    NSMutableString *bodyString = [NSMutableString string];
    for (NSString *key in params) {
        NSString *value = [params[key] description];
        [bodyString appendFormat:@"%@=%@&", key, [value stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]]];
    }
    if (bodyString.length > 0) {
        [bodyString deleteCharactersInRange:NSMakeRange(bodyString.length - 1, 1)]; // 删除最后一个 "&"
    }
    request.HTTPBody = [bodyString dataUsingEncoding:NSUTF8StringEncoding];

    // 创建 NSURLSession
    NSURLSession *session = [NSURLSession sharedSession];

    @weakify(self);
    self.addLoRaDeviceTask = [session dataTaskWithRequest:request completionHandler:^(NSData * _Nullable data, NSURLResponse * _Nullable response, NSError * _Nullable error) {
        @strongify(self);
        if (error) {
            [self handleRequestFailed:error failBlock:failBlock];
            return;
        }

        // 解析响应数据
        NSError *jsonError;
        id responseObject = [NSJSONSerialization JSONObjectWithData:data options:kNilOptions error:&jsonError];
        if (jsonError) {
            [self handleRequestFailed:jsonError failBlock:failBlock];
            return;
        }

        [self handleRequestSuccess:responseObject sucBlock:sucBlock failBlock:failBlock];
    }];

    // 启动任务
    [self.addLoRaDeviceTask resume];
}

- (void)cancelAddLoRaDevice {
    if (self.addLoRaDeviceTask.state == NSURLSessionTaskStateRunning) { //如果要取消的请求正在运行中，才取消
        [self.addLoRaDeviceTask cancel];
    }
}

@end
