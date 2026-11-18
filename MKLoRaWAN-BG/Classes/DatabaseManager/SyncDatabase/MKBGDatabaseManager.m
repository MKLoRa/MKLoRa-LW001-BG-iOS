//
//  MKBGDatabaseManager.m
//

#import "MKBGDatabaseManager.h"

@implementation MKBGDatabaseManager

+ (NSString *)databaseName {
    return @"LoRaWANBGDB";
}

+ (NSString *)tableName {
    return @"LoRaWANBGTable";
}

@end
