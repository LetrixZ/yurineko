import { DynamicModule } from '@nestjs/common';
import { ConfigNotificationModuleOptions } from './notification.definition';
export declare class NotificationModule {
    static register(options: ConfigNotificationModuleOptions): DynamicModule;
}
