import { CreateNotificationDto } from './notification.definition';
export declare class NotificationService {
    private readonly client;
    sendNotification(payload: CreateNotificationDto): Promise<any>;
}
