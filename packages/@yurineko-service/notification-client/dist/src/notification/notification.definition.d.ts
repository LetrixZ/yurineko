export interface ConfigNotificationModuleOptions {
    urls: string[];
    queue: string;
}
export declare const NOTIFICATION_SERVICE_CLIENT = "NOTIFICATION_SERVICE_CLIENT";
export declare enum NotificationType {
    GENERAL_MESSAGE = "GENERAL_MESSAGE",
    TEAM_FOLLOWING_MANGA_PUBLISH = "TEAM_FOLLOWING_MANGA_PUBLISH",
    MANGA_FOLLOWING_NEW_CHAPTER = "MANGA_FOLLOWING_NEW_CHAPTER",
    TEAM_MANGA_NEW_COMMENT = "TEAM_MANGA_NEW_COMMENT",
    COMMENT_REPLY = "COMMENT_REPLY",
    COMMENT_REACTION = "COMMENT_REACTION",
    COMMENT_MENTION = "COMMENT_MENTION"
}
export declare enum NotificationIcon {
    COMMENT = "comment",
    REACTION_LIKE = "reaction-like",
    REACTION_LOVE = "reaction-love",
    REACTION_HAHA = "reaction-haha",
    REACTION_WOW = "reaction-wow",
    REACTION_SAD = "reaction-sad",
    REACTION_ANGRY = "reaction-angry",
    REACTION_WHAT = "reaction-what",
    MANGA_FOLLOWING_NEW_CHAPTER = "follow-new-chapter",
    TEAM_FOLLOWING_MANGA_PUBLISH = "follow-new-manga"
}
export interface CreateNotificationDto {
    receiptentId: number[];
    mTitle: string;
    mBody: string;
    mType: NotificationType;
    mUrl: string;
    mIcon: NotificationIcon;
    mImage: string;
    mObjectId?: number;
    mSenderId?: number;
}
