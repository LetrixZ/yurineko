"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.NotificationIcon = exports.NotificationType = exports.NOTIFICATION_SERVICE_CLIENT = void 0;
exports.NOTIFICATION_SERVICE_CLIENT = 'NOTIFICATION_SERVICE_CLIENT';
var NotificationType;
(function (NotificationType) {
    NotificationType["GENERAL_MESSAGE"] = "GENERAL_MESSAGE";
    NotificationType["TEAM_FOLLOWING_MANGA_PUBLISH"] = "TEAM_FOLLOWING_MANGA_PUBLISH";
    NotificationType["MANGA_FOLLOWING_NEW_CHAPTER"] = "MANGA_FOLLOWING_NEW_CHAPTER";
    NotificationType["TEAM_MANGA_NEW_COMMENT"] = "TEAM_MANGA_NEW_COMMENT";
    NotificationType["COMMENT_REPLY"] = "COMMENT_REPLY";
    NotificationType["COMMENT_REACTION"] = "COMMENT_REACTION";
    NotificationType["COMMENT_MENTION"] = "COMMENT_MENTION";
})(NotificationType = exports.NotificationType || (exports.NotificationType = {}));
var NotificationIcon;
(function (NotificationIcon) {
    NotificationIcon["COMMENT"] = "comment";
    NotificationIcon["REACTION_LIKE"] = "reaction-like";
    NotificationIcon["REACTION_LOVE"] = "reaction-love";
    NotificationIcon["REACTION_HAHA"] = "reaction-haha";
    NotificationIcon["REACTION_WOW"] = "reaction-wow";
    NotificationIcon["REACTION_SAD"] = "reaction-sad";
    NotificationIcon["REACTION_ANGRY"] = "reaction-angry";
    NotificationIcon["REACTION_WHAT"] = "reaction-what";
    NotificationIcon["MANGA_FOLLOWING_NEW_CHAPTER"] = "follow-new-chapter";
    NotificationIcon["TEAM_FOLLOWING_MANGA_PUBLISH"] = "follow-new-manga";
})(NotificationIcon = exports.NotificationIcon || (exports.NotificationIcon = {}));
//# sourceMappingURL=notification.definition.js.map